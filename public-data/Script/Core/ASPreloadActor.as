//*****************************************************************************
//	PreloadActor
//*****************************************************************************
import Core.ASEventActorBase;
//*****************************************************************************
//	Global function
//*****************************************************************************
/** PreloadActorClass creation */
UASPreloadActor CreatePreloadActor()
{
	return Cast<UASPreloadActor>(NewObject(
		WorldContext, UASPreloadActor::StaticClass()
	));
}
//*****************************************************************************
//	class
//*****************************************************************************
/** PreloadActorclass */
class UASPreloadActor : UASEventActorBase
{
	//-------------------------------------------------------------------------
	//	variable
	//-------------------------------------------------------------------------
	/** Supporter index(0~3) */
	int Index = 0;

	/** Standing position target point name */
	FName TargetName;

	/** Standing position */
	FVector TargetLocation;

	/** Spawn Whether to look at the player on spawn */
	bool bLookAtPlayer = false;

	/** Display flag before the event */
	bool bHideOld;

	/** HideIgnore */
	bool bSkipHide = false;

	/** Caution */
	EMIACautionEnum Caution = EMIACautionEnum::None;

	/** Whether to show the button guide */
	bool bShowButton = false;

	/** Button type */
	EButtonIconId IconId = EButtonIconId::OK;

	//-------------------------------------------------------------------------
	//	function
	//-------------------------------------------------------------------------
	/**
	 * Setup
	 *
	 * @param Type        Asset type
	 * @param AssetName   asset name
	 * @param bShow		  Initial display state
	 * @param TargetName  Standing position target point name
	 * @param bIsLookAt   trueIf so, look at the player
	 */
	UASPreloadActor Setup(
		const EASPleloadTypeEnum Type,
		const FString& AssetName,
		const bool bShow = false,
		const FName& TargetName = n"",
		const bool bIsLookAt = true
	) {
		Super::Setup(0, AssetName, bShow);

		this.Type		   = Type;
		this.TargetName	   = TargetName;
		this.bLookAtPlayer = bIsLookAt;
		this.bHideOld	   = !bShow;

		return this;
	}

	/**
	 * Actorof spawn
	 *
	 * @param isHide  trueif so, hide
	 */
	void Spawn()
	{
		auto ClassName = Cast<UClass>(FindObject(AssetName));
		if(ClassName == nullptr) return;

		FVector  Loc = FVector::ZeroVector;
		FRotator Rot = FRotator::ZeroRotator;

		// Other than the research actor
		if(Type != EASPleloadTypeEnum::RESEARCH_ITEM)
		{
			Actor = SpawnActor(ClassName, Loc, Rot, NAME_None, true);
			Human = Cast<AMIAAISupporterBase>(Actor);

			switch(Type)
			{
				case EASPleloadTypeEnum::AI_SUPPORTER :
				{
					auto Info = MIADatabase::GetMIASupporterInfo(ID);

					Human.SupporterID = ID;
					Human.Index		  = Index;
					break;
				}

				case EASPleloadTypeEnum::TALK_ACTOR :
				{
					GetTeleportTransform(TargetName, Loc, Rot);

					auto Chara = Cast<AMIAAICharacterBase>(Actor);
					if(Chara != nullptr) Chara.bSpawnSequence = true;
					break;
				}

				case EASPleloadTypeEnum::EVENT_ACTOR :
				{
					auto Comp = Cast<UCapsuleComponent>(Human.RootComponent);
					Comp.SetCollisionEnabled(ECollisionEnabled::NoCollision);
					break;
				}

				case EASPleloadTypeEnum::VOICE_PLAYBACK_ACTOR :
				{
					Vowel = Cast<UUSoundVowelComponent>(
						Actor.GetComponentByClass(UUSoundVowelComponent::StaticClass())
					);
					Vowel.UISound = false;
					break;
				}
			}

			// Teleport so capes and the like do not sway
			FHitResult HitResult;
			Actor.SetActorTransform(FTransform(Rot, Loc), false, HitResult, true);

			FinishSpawningActor(Actor, true);

			// Look at the player?
			if(bLookAtPlayer) LookAtPlayer(true);

			PlayAnim(0, 0.f);
		}
		// Research actor
		else
		{
			Actor = SpawnActor(ClassName);
			Research = Cast<AMIAEventTalkableActor>(Actor);

			GetTeleportTransform(TargetName, Loc, Rot);

			Actor.SetActorLocation(Loc);
			Actor.SetActorRotation(Rot);
		}

		TargetLocation = Actor.GetActorLocation();
		Hide(bHide);
	}

	/**
	 * Actorof display control
	 *
	 * @param bHide  trueif so, hide
	 */
	UASEventActorBase Hide(const bool bHide = true) override
	{
		Super::Hide(
			bSkipHide ? false : bHide
		);

		FHitResult HitResult;
		Actor.SetActorLocation(
			TargetLocation + FVector(0.f, 0.f, this.bHide ? 40000.f: 0.f),
			false, HitResult, true
		);

		if(Human != nullptr)
		{
			Human.ShowCaution(bHide ? EMIACautionEnum::None : Caution, bShowButton, IconId);
		}

		return this;
	}

	/**
	 * Teleport to the specified position
	 *
	 * @param TargetName  Target point name
	 */
	UASEventActorBase Teleport(const FName& TargetName) override
	{
		this.TargetName = TargetName;

		Super::Teleport(TargetName);
		TargetLocation = Actor.GetActorLocation();
		if(Human != nullptr) Human.ShowCaution(Caution, bShowButton, IconId);

		return this;
	}

	/**
	 * Look at player
	 */
	UASPreloadActor LookAtPlayer(const bool bLookAt = true)
	{
		bLookAtPlayer = bLookAt;

		LookAt(bLookAt ? Gameplay::GetPlayerPawn(0) : nullptr);

		return this;
	}

	/**
	 * Show caution
	 *
	 * @param InCaution	   caution type
	 * @param bShowButton  Whether to show the button guide
	 * @param IconId	   Button type
	 */
	void ShowCaution(
		const EMIACautionEnum InCaution,
		const bool bInShowButton = true,
		const EButtonIconId InIconId = EButtonIconId::OK
	) {
		if(Human != nullptr && Caution != InCaution)
		{
			Caution		= InCaution;
			bShowButton = bInShowButton;
			IconId		= InIconId;
			Human.ShowCaution(Caution, bShowButton, IconId);
		}
	}

	/**
	 * Whether caution is displayed
	 */
	bool IsShowCaution() const
	{
		return Caution != EMIACautionEnum::None;
	}

	/**
	 * Standing position camera target point name
	 */
	FName GetCameraName()
	{
		return FName(TargetName.ToString().Replace("Pos", "Cam") + "_C1");
	}

} ; // class UASPreloadActor
