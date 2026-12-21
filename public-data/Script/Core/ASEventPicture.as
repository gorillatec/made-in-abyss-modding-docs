//*****************************************************************************
//	Event picture
//*****************************************************************************
import Core.Fiber;
import Core.Utils;
import Core.ASEventControllerBase;
import Core.ASEventUtils;
//*****************************************************************************
//	class
//*****************************************************************************
/** 3DEvent picture class for space */
class UASEventBG_3D : AActor
{
	/** imageID */
	UPROPERTY(BlueprintReadOnly, Category = "MIA|Event|Picture")
	int ID = 1001;

	/** Loading flag */
	UPROPERTY( BlueprintReadWrite, Category = "MIA|Event|Picture" )
	bool bIsLoading = true;

} // class UASEventBG_3D

/** Event picture class */
class UASEventPicture : UObject
{
	//-------------------------------------------------------------------------
	//	variable
	//-------------------------------------------------------------------------
	/** Event controller */
	UASEventControllerBase EventCtrl = nullptr;

	/** asset name */
	private FString AssetNameUMG = "/Game/MadeInAbyss/UI/Event/BP_PictureActor.BP_PictureActor_C";

	/** asset name */
	private FString AssetName3D  = "/Game/MadeInAbyss/UI/Event/BP_Picture3D.BP_Picture3D_C";

	/** UMGwhether to use */
	bool bIsUMG = true;

	/** Load complete flag */
	private bool bLoaded = false;

	/** imageID */
	int ID;

	/** Event picture actor */
	AActor Actor;

	/** Event picture actor(UMG) */
	AMIAEventPictureActor ActorUMG;

	/** Event picture actor(3D) */
	UASEventBG_3D Actor3D;

	/** Distance from the camera to the event picture */
	float Length = 300.f;

	//-------------------------------------------------------------------------
	//	function
	//-------------------------------------------------------------------------
	/**
	 * Delete
	 */
	void Destroy()
	{
		if(Actor != nullptr)
		{
			Actor.DestroyActor();
			Actor = nullptr;
		}
	}

	/**
	 * Spawn event picture
	 *
	 * @param EventCtrl  Event controller
	 * @param Camera	 Camera component
	 * @param Length	 Display distance
	 * @param ID		 Event picture number
	 * @param bScreen	 falsethen3Ddraw in space
	 * @param bIsUMG	 UMGwhether to use
	 *
	 * @return  Event picture class
	 */
	UASEventPicture Spawn(
		UASEventControllerBase EventCtrl,
		const UCameraComponent Camera,
		const float Length,
		const int ID,
		const bool bScreen,
		const bool bIsUMG = true
	) {
		this.EventCtrl = EventCtrl;
		this.ID = ID;
		this.bIsUMG = bIsUMG;

		// loading
		TArray<FSoftObjectPath> requests;
		requests.Add(FSoftObjectPath(FName(bIsUMG ? AssetNameUMG : AssetName3D)));
		RequestAsyncLoad(requests, this, n"OnLoaded");

		// Wait for loading
		while(!bLoaded) pause();
		if(Actor == nullptr) return nullptr;

		auto Cl = Camera.GetWorldLocation();
		auto Fv = Camera.GetForwardVector();

		FVector  Loc = Cl + Fv * 10.f;
		FRotator Rot = FMath::FindLookAtRotation(Loc, Cl);

		if(bIsUMG)
		{
			ActorUMG = Cast<AMIAEventPictureActor>(Actor);
			ActorUMG.Id = ID;
			ActorUMG.Space = bScreen ? EWidgetSpace::Screen : EWidgetSpace::World;
		}
		else
		{
			Actor3D = Cast<UASEventBG_3D>(Actor);
			Actor3D.ID = ID;
		}

		if(!bScreen) FinishSpawningActor(Actor, FTransform(Rot, Loc));
		else FinishSpawningActor(Actor, true);

		if(bIsUMG) while(ActorUMG.bIsLoading) pause();
		else	   while(Actor3D.bIsLoading) pause();
		pause();

		// Camera match
		Loc = Cl + Fv * Length * (bScreen ? 0.5f : 1.f) ;
		Actor.SetActorLocation(Loc);
		if(!bScreen)
		{
			UCineCameraComponent CineCam = Cast<UCineCameraComponent>(Camera);
			const float Fov = CineCam.GetHorizontalFieldOfView();

			float Scale = FMath::DegTan(Fov / 2.f) * Length / 960.f;
			Actor.SetActorScale3D(FVector(Scale, Scale, Scale));
		}

		return this;
	}

	/**
	 * show
	 */
	UASEventPicture Show()
	{
		if(bIsUMG) ActorUMG.Hide(false);
		return this;
	}

	/**
	 * Display control
	 *
	 * @param bHide  trueif so, hide
	 */
	UASEventPicture Hide(const bool bHide = true)
	{
		if(bIsUMG) ActorUMG.Hide(bHide);
		return this;
	}

	/**
	 * INAnimation
	 *
	 * @param bSkipSe  truethenSEDo not play the sound
	 *
	 * @return  Event picture class
	 */
	UASEventPicture In(const bool bSkipSe = false)
	{
		if(!bIsUMG) return this;

		if(true
			// Popup
			&& ID >= 2000 && ID <= 2999
			// Not during event skip
			&& !EventCtrl.bIsSkip
			// SEPlay sound
			&& !bSkipSe
		) PlaySystemSe(11);

		ActorUMG.AnimeInOut(true, EventCtrl.bIsSkip || EventCtrl.bIsForward);
		return this;
	}

	/**
	 * OUTAnimation
	 *
	 * @return  Event picture class
	 */
	UASEventPicture Out()
	{
		if(!bIsUMG) return this;

		if(EventCtrl.bIsSkip) Hide();
		else ActorUMG.AnimeInOut(false, EventCtrl.bIsForward);

		return this;
	}

	/**
	 * Play animation
	 *
	 * @param AnimeID    Animation number
	 * @param PlaySpeed  Play speed
	 *
	 * @return  Event picture class
	 */
	UASEventPicture PlayAnim(const int AnimeID, const float PlaySpeed = 1.f)
	{
		if(!bIsUMG) return this;

		ActorUMG.PlaySpeed = PlaySpeed;
		Show();
		ActorUMG.PlayAnime(
			AnimeID,
			EventCtrl != nullptr && EventCtrl.bIsForward
		);
		return this;
	}

	/**
	 * Wait for animation playback to end(sync)
	 *
	 * @return  Event picture class
	 */
	UASEventPicture WaitAnime()
	{
		if(!bIsUMG) return this;

		while(ActorUMG.bIsBusy)
		{
			if(EventCtrl != nullptr && (false
				// During event skip
				|| EventCtrl.bIsSkip
				// Event skip check
				|| EventCtrl.CheckEventSkip()
			)) break;

			pause();
		}
		return this;
	}

	/** Completion callback */
	UFUNCTION()
	protected void OnLoaded()
	{
		// Spawn
		auto ClassName = Cast<UClass>(FindObject(bIsUMG ? AssetNameUMG : AssetName3D));
		if(ClassName == nullptr) return;

		Actor = SpawnActor(
			ClassName,
			FVector::ZeroVector,
			FRotator::ZeroRotator,
			NAME_None,
			true
		);

		bLoaded = true;
	}

}; // class UASEventPicture
