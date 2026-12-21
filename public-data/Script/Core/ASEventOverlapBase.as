//*****************************************************************************
//	Event overlap base
//*****************************************************************************
import Core.Utils;

//** Event overlap base class */
class UASEventOverlapBase : AMIAPawn
{
	//-------------------------------------------------------------------------
	//	Component
	//-------------------------------------------------------------------------
	/** RootComponent */
	UPROPERTY(DefaultComponent, RootComponent)
	USceneComponent RootSceneComponent;

	/** CautionWidget */
	UPROPERTY(DefaultComponent, Attach = RootComponent)
	UWidgetComponent CautionWidget;

	//-------------------------------------------------------------------------
	//	variable
	//-------------------------------------------------------------------------
	/** Event number to call */
	UPROPERTY(BlueprintReadOnly, Category = "MIA")
	int EventNo = 0;

	/** Whether to show the caution */
	UPROPERTY(BlueprintReadOnly, Category = "MIA")
	bool bUseCaution = false;

	/** Caution display position */
	UPROPERTY(BlueprintReadWrite, Category = "MIA")
	float CautionOffset = 160.f;

	/** EndOverlapRe-enable collision whenEnableWhether to set it */
	UPROPERTY(BlueprintReadOnly, Category = "MIA")
	bool bAutoEnableOverlap = false;

	/** caution type */
	UPROPERTY(BlueprintReadOnly, Category = "MIA")
	EMIACautionEnum Type = EMIACautionEnum::None;

	/** trueIf so, also mark */
	UPROPERTY(BlueprintReadOnly, Category = "MIA")
	bool bMarking = false;

	/** Quest number */
	UPROPERTY(BlueprintReadOnly, Category = "MIA")
	int QuestID = 0;

	/** sub-index */
	UPROPERTY(BlueprintReadOnly, Category = "MIA")
	int SubIndex = 0;

	/** Whether to show the button guide */
	UPROPERTY(BlueprintReadOnly, Category = "MIA")
	bool bShowButton = false;

	/** Button type */
	UPROPERTY(BlueprintReadOnly, Category = "MIA")
	EButtonIconId IconId = EButtonIconId::OK;

	//-------------------------------------------------------------------------
	//	function
	//-------------------------------------------------------------------------
	/** Constructor */
	UASEventOverlapBase() {}

	/** Component initialized */
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents()
	{
		// If there is no event number, make it movable
		if(EventNo == 0) RootSceneComponent.SetMobility(EComponentMobility::Movable);

		// Collision disabled in the initial state
		SetActorEnableCollision(false);

		// Actor Tag settings
		Tags.Empty();
		Tags.Add(FName(FString::Printf(
			"EvOverlap_%s%06d",
			// Hello
			EventNo < 200000 ? "H" :
			// Deep
			EventNo < 300000 ? "D" :
			// Sub
			EventNo < 400000 ? "S" :
			// Chara
			EventNo < 500000 ? "C" :
			// Quest
			// Extra
			EventNo < 800000 ? "Q" : "E",
			EventNo
		)));
		Tags.Add(n"HideInSequence");
	}

	/** BeginPlay */
	UFUNCTION(BlueprintOverride)
	void BeginPlay()
	{
		// Bind a function to the hit collision
		auto CollisionPrimitives = GetComponentsByClass(UPrimitiveComponent::StaticClass());
		for(auto it : CollisionPrimitives)
		{
			if(Cast<UStaticMeshComponent>(it) != nullptr) continue;

			auto Primitive = Cast<UPrimitiveComponent>(it);
			Primitive.OnComponentBeginOverlap.AddUFunction(this, n"OnEventBeginOverlap");
			Primitive.OnComponentEndOverlap  .AddUFunction(this, n"OnEventEndOverlap");
		}
	}

	/** Tick */
	UFUNCTION(BlueprintOverride)
	void Tick(float DeltaTime)
	{
		auto CamMan = Gameplay::GetPlayerCameraManager(0);

		// Billboard process
		CautionWidget.SetWorldRotation(
			FRotator::MakeFromX(CamMan.GetCameraRotation().ForwardVector * -1.0f)
		);

		// Projection distance calculation
		const FVector CamLoc = CamMan.GetCameraLocation();
		const FVector WidLoc = CautionWidget.GetWorldLocation();
		const float Dist = (CamLoc - WidLoc).Size();
		FVector WidFV = (WidLoc - CamLoc);
		WidFV.Normalize();
		float Dot = CamMan.GetActorForwardVector().DotProduct(WidFV);

		// Scale calculation
		FVector Scale(1.f, 1.f, 1.f);
		const float FOV = CamMan.GetFOVAngle();
		Scale = Scale * (Dist * Dot) / (960.f / FMath::DegSin(FOV));
		CautionWidget.SetWorldScale3D(Scale);

		// ZDirection correction
		CautionWidget.SetWorldLocation(
			GetActorLocation() + FVector(0.f, 0.f, CautionOffset + 40.f * Scale.Z)
		);
	}

	/**
	 * Overlap start
	 */
	UFUNCTION(BlueprintEvent, Category = "MIA")
	void OnEventBeginOverlap(
		UPrimitiveComponent OverlappedComponent,
		AActor OtherActor,
		UPrimitiveComponent OtherComponent,
		int OtherBodyIndex,
		bool bFromSweep,
		const FHitResult&in Hit
	) {}

	/**
	 * Overlap end
	 */
	UFUNCTION(BlueprintEvent, Category = "MIA")
	void OnEventEndOverlap(
		UPrimitiveComponent OverlappedComponent,
		AActor OtherActor,
		UPrimitiveComponent OtherComponent,
		int OtherBodyIndex
	) {}

	/**
	 * show caution
	 *
	 * @param Type		   caution type
	 * @param bMarking	   trueIf so, also mark
	 * @param QuestID	   Quest number
	 * @param SubIndex	   sub-index
	 * @param bShowButton  Whether to show the button guide
	 * @param IconId	   Button type
	 */

	UFUNCTION(BlueprintEvent, BlueprintCallable, Category = "MIA")
	void ShowCaution(
		const EMIACautionEnum InType = EMIACautionEnum::None,
		const bool bInMarking = false,
		const int InQuestID = 0,
		const int InSubIndex = 0,
		const bool bInShowButton = false,
		const EButtonIconId InIconId = EButtonIconId::OK
	) {
		auto GI = UMIAGameInstance::GetGameInstance();

		Type		= InType;
		bMarking	= bInMarking;
		QuestID		= InQuestID;
		SubIndex	= InSubIndex;
		bShowButton = bInShowButton;
		IconId		= InIconId;

		if(bUseCaution)
		{
			// Marking
			if(bMarking)
			{
				if(Type != EMIACautionEnum::None)
				{
					GI.AddEventMarkingPoint(
						Type == EMIACautionEnum::Main
						  ? EMappingEventType::MET_MainEvent
						  : EMappingEventType::MET_SubEvent,
						EventNo, SubIndex,
						GI.PlayMapNo,
						GetActorLocation(),
						true,
						QuestID
					);
				}
				else GI.RemoveEventMarkingPoint(EventNo, SubIndex);
			}

			// hide caution
			if(Type == EMIACautionEnum::None)
			{
				CautionWidget.SetHiddenInGame(true);
				SetActorTickEnabled(false);
			}
			// Show caution
			else
			{
				CautionWidget.SetHiddenInGame(false);
				SetActorTickEnabled(true);
			}
		}
	}

	/**
	 * Show caution above character head
	 *
	 * @param Type		   caution type
	 * @param bShowButton  Whether to show the button guide
	 * @param IconId	   Button type
	 */
	UFUNCTION(BlueprintEvent, BlueprintCallable, Category = "MIA")
	void ShowCharaCaution(
		const EMIACautionEnum Type = EMIACautionEnum::None,
		const bool bShowButton = true,
		const EButtonIconId IconId = EButtonIconId::OK
	) {
		bUseCaution = true;
		CautionWidget.SetRelativeLocation(FVector::ZeroVector);
		ShowCaution(Type, bInShowButton: bShowButton, InIconId: IconId);
	}

	/**
	 * Setup for the tutorial
	 *
	 * @param TutorialID  TutorialID
	 */
	UFUNCTION(BlueprintEvent, BlueprintCallable, Category = "MIA")
	void SetupTutorial(const int TutorialID)
	{
		// Actor Tag settings
		EventNo = TutorialID;
		Tags.Empty();
		Tags.Add(n"EvTutorial");
		Tags.Add(FName(FString::Printf("EvTutorial_%03d", TutorialID)));

		// Collision primitive
		auto PrimitiveComp = GetComponentByClass(UShapeComponent::StaticClass());
		SetActorEnableCollision(true);

		auto BoxComp = Cast<UBoxComponent>(PrimitiveComp);
		if(BoxComp != nullptr)
		{
			BoxComp.SetRelativeLocation(FVector::ZeroVector);

			// Piton platform
			if(TutorialID == 421) BoxComp.SetBoxExtent(FVector( 50.f, 100.f, 50.f));
		}
	}

}; // class UASEventOverlapBase
