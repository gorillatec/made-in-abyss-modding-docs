//*****************************************************************************
//	Camera adjustment actor
//*****************************************************************************
import Core.ASEventPresetCamera;
import Core.Utils;
import Core.ASEventActor;
import Core.ASEventUtils;
//*****************************************************************************
//	Actor info
//*****************************************************************************
struct FDebugActorInfo
{
	/** Character to place */
	UPROPERTY(BlueprintReadWrite, Category = "Debug")
	TSubclassOf<AMIAAISupporterBase> Actor;

	/** Front row, back row */
	UPROPERTY(BlueprintReadWrite, Category = "Debug")
	bool bIsFront = true;

	/** Position */
	UPROPERTY(BlueprintReadWrite, Category = "Debug")
	float PosX = 0.f;

} // struct FDebugActorInfo
//*****************************************************************************
//	Camera adjustment actor class
//*****************************************************************************
class AASCameraTestActor : AActor
{
	//-------------------------------------------------------------------------
	//	variable
	//-------------------------------------------------------------------------
	/** Camera number */
	UPROPERTY(BlueprintReadWrite, Category = "Debug")
	int CameraNo;

	/** PosTag */
	UPROPERTY(BlueprintReadWrite, Category = "Debug")
	FName PosTag;

	/** Character to place */
	UPROPERTY(BlueprintReadWrite, Category = "Debug")
	TArray<FDebugActorInfo> DebugActors;

	/** Preset camera */
	private AASEventPresetCamera PresetCamera;

	/** eventActor */
	private TArray<UASEventActor> EventActors;

	/** Fiber for async processing */
	private UASFibers Fibers;

	/** Load complete flag */
	private bool bLoaded = true;

	//-------------------------------------------------------------------------
	//	function
	//-------------------------------------------------------------------------
	/** BeginPlay */
	UFUNCTION(BlueprintOverride)
	void BeginPlay()
	{
		Fibers = UASFibers::Create();

		// Setup of actors to stand up
		int ID = 0;
		for(auto it : DebugActors)
		{
			if(it.Actor.Get() == nullptr) continue;

			FString ShortName = it.Actor.Get().Name;
			ShortName = ShortName.RightChop(3).LeftChop(4);

			auto Actor = CreateEventActor().Setup(
				nullptr,
				ID,
				FString::Printf(
					"/Game/MadeInAbyss/Characters/%s/AI/BP_%sEV.BP_%sEV_C",
					ShortName, ShortName, ShortName
				),
				true,
				it.PosX,
				it.bIsFront
			);
			EventActors.Add(Actor);
			++ ID;
		}

		// Wait for loading of the actor to stand(sync)
		Fibers.PushBack(UASFiber::Create(this, n"WaitLoading"));

		// Find a place for the camera to show
		auto Target = FindTargetPoint(PosTag);
		// change camera position
		SetActorLocation(Target.GetActorLocation());
		SetActorRotation(Target.GetActorRotation() + FRotator(0.f, 180.f, 0.f));
	}

	/** Tick */
	UFUNCTION(BlueprintOverride)
	void Tick(float DeltaTime)
	{
		Fibers.Execute(DeltaTime);
		if(!bLoaded) return;

		// Get preset camera
		PresetCamera = GetPresetCamera(CameraNo);
		Gameplay::GetPlayerController(0).SetViewTargetWithBlend(PresetCamera, 0.f);
/*
		// update camera position
		PresetCamera.SetLocationAndRotation(
			GetActorLocation(), GetActorRotation()
		);
*/
		for(auto& Actor : EventActors)
		{
			Actor.SetPos(Actor.PosX, Actor.bIsFront);
		}
	}

	/** Actorof loading wait(sync) */
	void WaitLoading()
	{
		// for the eventActorloading
		if(EventActors.Num() >= 1)
		{
			bLoaded = false;
			TArray<FSoftObjectPath> requests;
			for(auto& it : EventActors)
			{
				requests.Add(FSoftObjectPath(FName(it.AssetName)));
			}

			RequestAsyncLoad(requests, this, n"OnLoadedActor");

			while(!bLoaded) pause();

			bool IsInitialied = false;
			while(!IsInitialied)
			{
				pause();

				IsInitialied = true;
				for(auto& it : EventActors)
				{
					if(!it.IsInitialied())
					{
						IsInitialied = false;
						break;
					}
				}
			}
		}
		else bLoaded = true;
	}

	/** Actor's load complete callback */
	UFUNCTION()
	protected void OnLoadedActor()
	{
		for(auto& it : EventActors)
		{
			it.Spawn();
		}
		bLoaded = true;
	}

	/**
	 * Get preset camera
	 *
	 * @param InCameraNo  Camera number
	 */
	AASEventPresetCamera GetPresetCamera(const int InCameraNo)
	{
		TArray<AActor> CameraActors;
		Gameplay::GetAllActorsOfClass(
			AASEventPresetCamera::StaticClass(), CameraActors
		);

		for(auto it : CameraActors)
		{
			auto Camera = Cast<AASEventPresetCamera>(it);
			if(InCameraNo == Camera.Index) return Camera;
		}
		return nullptr;
	}

}; // class AASCameraTestActor : AActor
