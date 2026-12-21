//*****************************************************************************
//	eventActor
//*****************************************************************************
import Core.ASEventActorBase;
import Core.ASCameraSwitcher;
//*****************************************************************************
//	Global function
//*****************************************************************************
/** eventActorClass creation */
UASEventActor CreateEventActor()
{
	return Cast<UASEventActor>(NewObject(
		WorldContext, UASEventActor::StaticClass()
	));
}
//*****************************************************************************
//	class
//*****************************************************************************
/** eventActorclass */
class UASEventActor : UASEventActorBase
{
	//-------------------------------------------------------------------------
	//	variable
	//-------------------------------------------------------------------------
	/** left/right standing position(-1.f~1.f) */
	float PosX = 0.f;

	/** front/back standing position(truemeans front) */
	bool bIsFront = true;

	/** Rotation angle offset */
	float OffsetYaw = 0.f;

	/** trueIf so, a movement update process is needed */
	bool bIsMoveUpdate = false;

	/** Move destination */
	float TargetPosX = 0.f;

	/** Switcher showing self */
	UASCameraSwitcher Switcher = nullptr;

	/** Camera filming self */
	AASEventPresetCamera Camera = nullptr;

	/** Camera switch number it belongs to */
	int SwitchNo = 0;

	/** Default light color */
	FLinearColor LightColor = FLinearColor::White;

	/** Mesh movement index */
	int Index = 0;

	/** Object bind destination */
	FName ObjectBindTag;

	/** Of the dummyLookAtTarget */
	AActor DummyLookAtTarget;

	//-------------------------------------------------------------------------
	//	function
	//-------------------------------------------------------------------------
	/**
	 * Setup
	 *
	 * @param EventCtrl  Event controller
	 * @param ID		 characterID
	 * @param AssetName	 asset name
	 * @param PosX		 left/right standing position
	 * @param bIsFront	 front/back standing position
	 * @param Index		 index
	 */
	UASEventActor Setup(
		UASEventControllerBase EventCtrl,
		const int ID,
		const FString& AssetName,
		const float PosX = 0.f,
		const bool bIsFront = true,
		const int Index = 0
	) {
		return Setup(EventCtrl, ID, AssetName, false, PosX, bIsFront, Index);
	}

	/**
	 * Setup
	 *
	 * @param EventCtrl  Event controller
	 * @param ID		 characterID
	 * @param AssetName	 asset name
	 * @param bShow		 Initial display state
	 * @param PosX		 left/right standing position
	 * @param bIsFront	 front/back standing position
	 * @param Index		 index
	 */
	UASEventActor Setup(
		UASEventControllerBase EventCtrl,
		const int ID,
		const FString& AssetName,
		const bool bShow = true,
		const float PosX = 0.f,
		const bool bIsFront = true,
		const int Index = 0
	) {
		Super::Setup(ID, AssetName, bShow);

		this.EventCtrl	= EventCtrl;
		this.bIsFront	= bIsFront;
		this.PosX		= PosX;
		this.TargetPosX	= PosX;
		this.Index		= Index;

		Type = EASPleloadTypeEnum::EVENT_ACTOR;
		PlayAnimNo = 0;

		return this;
	}

	/**
	 * Object setup
	 *
	 * @param EventCtrl  Event controller
	 * @param UUID		 uniqueID
	 * @param AssetName	 asset name
	 * @param PosTag	 Object bind destination
	 * @param bShow		 Initial display state
	 */
	UASEventActor SetupObject(
		UASEventControllerBase EventCtrl,
		const int UUID,
		const FString& AssetName,
		const FName PosTag,
		const bool bShow = true
	) {
		Super::Setup(UUID, AssetName, bShow);

		this.EventCtrl	   = EventCtrl;
		this.ObjectBindTag = PosTag;

		Type = EASPleloadTypeEnum::RESEARCH_ITEM;

		return this;
	}

	/** Actorof spawn */
	void Spawn() override
	{
		Super::Spawn();

		// If the player created a character
		if(ID == 900)
		{
			// Copy outfit
			Human.CopyAppearance(GetPlayer());
			// No weapon
			Human.HoldingItemManagerComponent.ChangeHoldingItem(0);
		}

		if(UCel != nullptr)
		{
			UCel.UseCharaLight		= true;
			UCel.UseLineTraceShadow	= false;
			UCel.UseCameraFade		= false;
		}

		auto Comp = Cast<UCapsuleComponent>(Actor.RootComponent);
		if(Comp != nullptr) Comp.SetCollisionEnabled(ECollisionEnabled::NoCollision);

		if(Type == EASPleloadTypeEnum::EVENT_ACTOR)
		{
			PlayAnim(PlayAnimNo, 0.1f);
		}
		else if(Type == EASPleloadTypeEnum::RESEARCH_ITEM)
		{
			auto Target = FindTargetPoint(ObjectBindTag);
			if(Target != nullptr)
			{
				FHitResult HitResult;
				Actor.SetActorLocationAndRotation(
					Target.GetActorLocation(),
					Target.GetActorRotation(),
					false, HitResult, ETeleportType::TeleportPhysics
				);
			}
		}
		Human.SetLookAtClampForEyes(5.f, 5.f);
	}

	/**
	 * the cameraLookAt
	 *
	 * @param bReset  trueIf so, reset interpolation
	 * @param Index   LookAt Actorof index(0~)
	 */
	UASEventActorBase LookAtCamera(bool bReset = false, const int Index = 0) override
	{
		LookAtTarget = Switcher.CameraLookAtActors[Index];

		if(Human != nullptr)
		{
			Human.SetUseLookAt(true);
			Human.SetLookAtTargetActor(LookAtTarget, bReset);
		}

		return this;
	}

	/**
	 * UseCharaLightColor settings
	 *
	 * @param LightColor  color
	 */
	void SetLightColor(const FLinearColor LightColor)
	{
		if(UCel != nullptr)
		{
			UCel.CharaLightColor = LightColor;
		}
	}

	/**
	 * UseCharaLightColor correction
	 *
	 * @param Scale  Scale
	 */
	void SetLightScale(const float Scale)
	{
		if(UCel != nullptr)
		{
			UCel.CharaLightColor = FLinearColor(
				LightColor.R * Scale,
				LightColor.G * Scale,
				LightColor.B * Scale,
				LightColor.A
			);
		}
	}

	/**
	 * Actorof standing position settings
	 *
	 * @param PosX				left/right standing position(-1.f~1.f)
	 * @param bIsFront			front/back standing position(truemeans front)
	 * @parma bUpdateTargetPos	truethenTargetPosXUpdate
	 */
	UASEventActorBase SetPos(
		const float PosX = 0.f,
		const bool bIsFront = true,
		const bool bUpdateTargetPos = true
	) override {
		if(Type == EASPleloadTypeEnum::RESEARCH_ITEM) return this;

		const int PosIdx = bIsFront ? 0 : 2;
		const int DirIdx = (bIsFront ? 0 : 3) + (PosX <= 0.f ? 0 : 1);

		this.PosX     = PosX;
		this.bIsFront = bIsFront;

		if(bUpdateTargetPos) TargetPosX = PosX;

		if(Human != nullptr && Switcher != nullptr && Switcher.CharaPos.Num() == 4)
		{
			float Alpha = (1.f + PosX) / 2.f;

			// Standing position calculation
			FVector NewPos = Switcher.CalcLocation(PosIdx, Alpha, Human.StandingOffsetY);

			// Facing calculation
			FRotator NewRot = Switcher.CalcRotator(PosIdx, Alpha);
			NewRot.Yaw += OffsetYaw;

			FHitResult HitResult;
			Human.SetActorLocationAndRotation(
				NewPos, NewRot, false, HitResult, ETeleportType::TeleportPhysics
			);

			// UCelCharaofLightDirsettings
			if(UCel != nullptr)
			{
				UCel.CharaLightDir = Switcher.CalcLightDirection(DirIdx, Alpha);
			}
		}

		return this;
	}

	/**
	 * Actorof movement
	 *
	 * @param PosX  Standing position after move(-1.f~1.f)
	 */
	UASEventActorBase SetMove(const float Target) override
	{
		bIsMoveUpdate = true;
		TargetPosX = Target;

		return this;
	}

	/**
	 * ActorofIN/OUTwait(sync)
	 */
	void WaitInOut() override
	{
		while(bIsMoveUpdate || bIsAlphaUpdate)
		{
			if(EventCtrl != nullptr && (false
				// During event skip
				|| EventCtrl.bIsSkip
				// Event skip check
				|| EventCtrl.CheckEventSkip()
			)) break;

			pause();
		}

		if(EventCtrl != nullptr && EventCtrl.bIsSkip)
		{
			bIsMoveUpdate = bIsAlphaUpdate = false;
			if(UCel != nullptr) UCel.Alpha = TargetAlpha;
			SetPos(TargetPosX, bIsFront);
		}
	}

	/**
	 * Update process every frame
	 *
	 * @param DeltaTime  elapsed time(ms)
	 */
	void Tick(const float DeltaTime) override
	{
		// Movement update process
		if(bIsMoveUpdate)
		{
			float NewPosX = FMath::FInterpTo(
				PosX,
				TargetPosX, 
				DeltaTime,
				EventCtrl != nullptr && EventCtrl.bIsForward ? 10.f : 5.f
			);
			SetPos(NewPosX, bIsFront, false);

			if(FMath::Abs(PosX - TargetPosX) < 0.01f) bIsMoveUpdate = false;
		}
/*
// Debug LookAtshow target
		if(Human != nullptr)
		{
			System::DrawDebugString(
				Actor.GetActorLocation() + FVector(0.f, 0.f, 10.f + 4.f * Index),
				FString::Printf(
					"[%s]\n%s%s",
					Actor.GetName().ToString(),
					Human.RefAnimAI.LookAtTargetActor != nullptr
						? Human.RefAnimAI.LookAtTargetActor.GetName().ToString()
						: "----",
					Human.RefAnimAI.LookAtTargetActor != nullptr
						? "(" + (Human.RefAnimAI.LookAtTargetActor.GetActorLocation() - Actor.GetActorLocation()).Size() + ")"
						: ""
				),
				nullptr
			);
// Debug LookAtDirection display
			if(Human.RefAnimAI.LookAtTargetActor != nullptr)
			{
				auto TargetActor = Human.RefAnimAI.LookAtTargetActor;
				auto TargetHuman = Cast<AMIAAISupporterBase>(TargetActor);

				System::DrawDebugArrow(
					Human.Mesh.GetSocketLocation(n"base-Neck"),
					TargetHuman != nullptr
						? TargetHuman.Mesh.GetSocketLocation(n"LookAtTargetSocket")
						: TargetActor.GetActorLocation(),
					10.f, FLinearColor::Green
				);
			}
		}
*/
		Super::Tick(DeltaTime);
	}

}; // class UASEventActor
