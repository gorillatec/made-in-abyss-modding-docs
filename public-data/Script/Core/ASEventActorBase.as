//*****************************************************************************
//	eventActorBase
//*****************************************************************************
import Core.Fiber;
import Core.Utils;
import Core.ASEventUtils;
import Core.ASEventControllerBase;
//*****************************************************************************
//	Enum type
//*****************************************************************************
/** PreloadActorType */
enum EASPleloadTypeEnum
{
	/** AIa supporter that has */
	AI_SUPPORTER,
	/** Actor for conversation */
	TALK_ACTOR,
	/** Research actor */
	RESEARCH_ITEM,
	/** Event actor */
	EVENT_ACTOR,
	/** Voice playbackActor */
	VOICE_PLAYBACK_ACTOR,

}; // enum EASPleloadTypeEnum

//*****************************************************************************
//	class
//*****************************************************************************
//** eventActorBase class */
class UASEventActorBase : UObject
{
	//-------------------------------------------------------------------------
	//	variable
	//-------------------------------------------------------------------------
	/** Event controller */
	UASEventControllerBase EventCtrl = nullptr;

	/** Asset type */
	EASPleloadTypeEnum Type;

	/** characterID */
	int ID;

	/** asset name */
	FString AssetName;

	/** Display state */
	bool bHide = true;

	/** Whether to hide the whistle */
	bool bHideWhistle = false;

	/** Actor */
	AActor Actor;

	/** Humanoid actor */
	AMIAAISupporterBase Human;

	/** UCelCharaComponent */
	UUCelCharaComponent UCel;

	/** Lip-sync component */
	UUSoundVowelComponent Vowel;

	/** Lip sync start delay */
	float LipSyncDelay = 0.f;

	/** Research actor */
	AMIAEventTalkableActor Research;

	/** Default mesh position */
	FVector MeshLocation;

	/** trueIf so, an alpha update process is required. */
	bool bIsAlphaUpdate = false;

	/** Alpha value */
	float TargetAlpha = 1.f;

	/** Alpha fade speed(Multiplier) */
	float AlphaFadeSpeed = 1.f;

	/** Last played animation number */
	int PlayAnimNo = -1;

	/** Whether the last played animation is a loop */
	bool bAnimLoop = false;

	/** LookAtTarget */
	AActor LookAtTarget;

	/** trueIf so, already initialized */
	private bool bInitialied = false;

	//-------------------------------------------------------------------------
	//	Common function
	//-------------------------------------------------------------------------
	/**
	 * Setup
	 *
	 * @param ID		 characterID
	 * @param AssetName	 asset name
	 * @param bShow		 Initial display state
	 */
	void Setup(
		const int ID,
		const FString& AssetName,
		const bool bShow = true
	) {
		this.ID		   = ID;
		this.AssetName = AssetName;
		this.bHide	   = !bShow;
	}

	/** Actorof spawn */
	void Spawn()
	{
		auto ClassName = Cast<UClass>(FindObject(AssetName));
		if(ClassName == nullptr) return;

		// Event actor
		if(Type == EASPleloadTypeEnum::EVENT_ACTOR)
		{
			Actor = Cast<AActor>(SpawnActor(ClassName));
			Human = Cast<AMIAAISupporterBase>(Actor);
			MeshLocation = Human.Mesh.GetRelativeLocation();
		}
		// Event object
		else if(Type == EASPleloadTypeEnum::RESEARCH_ITEM)
		{
			Actor = Cast<AActor>(SpawnActor(ClassName));
		}

		if(Human != nullptr)
		{
			UCel = Cast<UUCelCharaComponent>(
				Actor.GetComponentByClass(UUCelCharaComponent::StaticClass())
			);
			Vowel = Cast<UUSoundVowelComponent>(
				Actor.GetComponentByClass(UUSoundVowelComponent::StaticClass())
			);

			Human.bDisableFacialNotify = true;
			Human.RefAnimAI.LookAtDistance = 1000.f;
		}
		Hide(bHide);
	}

	/**
	 * Delete actor
	 */
	void Destroy()
	{
		Actor.DestroyActor();
		Actor    = nullptr;
		Human    = nullptr;
		UCel     = nullptr;
		Vowel    = nullptr;
		Research = nullptr;
	}

	/**
	 * BeginPlaywhether it has passed and is initialized
	 *
	 * @return  trueIf so, already initialized
	 */
	bool IsInitialied()
	{
		if(bInitialied) return true;
		if(true
			&& Type == EASPleloadTypeEnum::EVENT_ACTOR
			&& (Human == nullptr || Human.RefAnimInstance == nullptr)
		) return false;

		bInitialied = true;
		return true;
	}

	/**
	 * Actorof display control
	 *
	 * @param bHide  trueif so, hide
	 */
	UASEventActorBase Hide(const bool bHide = true)
	{
		this.bHide = bHide;

		Actor.SetActorHiddenInGame(bHide);

		if(bHideWhistle)
		{
			auto Whistle = Human.HoldingItemManagerComponent.CurrentWhistleItem;
			if(Whistle != nullptr) Whistle.Hide(true);
		}

		return this;
	}

	/** Actorshow */
	UASEventActorBase Show()
	{
		SetAlpha(1.f, 1.f);
		return Hide(false);
	}

	/**
	 * Whether the actor is hidden
	 *
	 * @return trueif so, hide
	 */
	bool IsHide() const { return  bHide; }

	/**
	 * Enable or disable collision
	 *
	 * @param bFlag  trueIf so, collision enabled
	 */
	UASEventActorBase EnableCollision(const bool bFlag)
	{
		Actor.SetActorEnableCollision(bFlag);

		return this;
	}

	/**
	 * Teleport to the specified position
	 *
	 * @param TargetName  Target point name
	 */
	UASEventActorBase Teleport(const FName& TargetName)
	{
		FVector  Loc = FVector::ZeroVector;
		FRotator Rot = FRotator::ZeroRotator;
		GetTeleportTransform(TargetName, Loc, Rot);

		FHitResult HitResult;
		Actor.SetActorTransform(FTransform(Rot, Loc), false, HitResult, true);

		return this;
	}

	/**
	 * Play animation
	 *
	 * @param AnimNo     Animation number
	 * @param BlendTime  Blend time(seconds)
	 * @param bLoop      trueThen loop play
	 */
	UASEventActorBase PlayAnim(
		const int   AnimNo,
		const float BlendTime = 0.5f,
		const bool  bLoop = true
	) {
		if(Human != nullptr && AnimNo >= 0)
		{
			PlayAnimNo = AnimNo;
			bAnimLoop  = bLoop;

			// During event skip
			if(!bLoop && EventCtrl != nullptr && EventCtrl.bIsSkip) return this;

			Human.PlayAnim(AnimNo, BlendTime, bLoop);
		}

		return this;
	}

	/**
	 * Stop one-shot animation
	 *
	 * @param BlendTime  Blend time(seconds)
	 * @param bForce     trueif so, do not keep the animation number
	*/
	UASEventActorBase StopAnim(const float BlendTime = 0.25f, const bool bForce = false)
	{
		if(Human != nullptr)
		{
			Human.RefAnimAI.StopSlotAnimation(BlendTime, n"OneShot");

			if(!bForce)
			{
				PlayAnimNo = -1;
				bAnimLoop  = false;
			}
		}

		return this;
	}

	/** Wait for animation playback to end(sync) */
	UASEventActorBase WaitAnime()
	{
		if(Human != nullptr)
		{
			while(true)
			{
				if(!Human.RefAnimInstance.IsPlayingSlotAnimation(
					Human.EventPresetAnim[PlayAnimNo], n"OneShot"
				)) break;

				if(EventCtrl != nullptr && (false
					// During event skip
					|| EventCtrl.bIsSkip
					// Event skip check
					|| EventCtrl.CheckEventSkip()
				)) break;

				pause();
			}

			if(EventCtrl != nullptr && EventCtrl.bIsSkip) StopAnim(0.f);
		}

		return this;
	}

	/**
	 * Facial settings
	 *
	 * @param PresetName  Facial preset name
	 */
	UASEventActorBase Facial(const FString PresetName)
	{
		if(Human != nullptr)
		{
			Human.FacialManagerComponent.PlayPreset(
				ULibUtilities::StringToGameplayTag("Facial." + PresetName)
			);
		}

		return this;
	}

	/**
	 * Voice playback
	 *
	 * @param VoiceId  Voice number
	 * @param Volume   Volume(0.f~1.f)
	 *
	 * @return  Voice handle(-1Means error)
	 */
	void PlayVoice(const int VoiceId, const float Volume = 1.f)
	{
		if(Vowel != nullptr && VoiceId > 0)
		{
			Vowel.SetEnableVowelMorph(LipSyncDelay <= 0.f ? true : false);
			Vowel.PlayVowel(VoiceId, true);
		}
		else
		{
			Vowel.SetEnableVowelMorph(false);
			Vowel.PlayVowel(-VoiceId, false);
		}
	}

	/** Stop voice */
	void StopVoice()
	{
		LipSyncDelay = 0.f;
		Vowel.SetEnableVowelMorph(false);
		Vowel.StopVowel();
	}

	/**
	 * Whether voice is playing
	 *
	 * @return  trueIf so, playing
	 */
	bool IsPlayingVoice()
	{
//		PrintLog("PlayerType: " + Vowel.GetVowelPlayerType());
//		PrintLog("Handle    : " + Vowel.GetVowelHandle());
		return Vowel.GetVowelHandle() != -1;
	}

	/**
	 * Actorof alpha value settings
	 *
	 * @param Src       Original alpha value
	 * @param Target    Alpha value after change
	 * @param bIsBlock  trueIf so, block until the alpha value is updated.
	 */
	UASEventActorBase SetAlpha(
		const float Src,
		const float Target,
		const bool bIsBlock = false
	) {
		if(UCel != nullptr) UCel.Alpha = Src;
		return SetAlpha(Target, bIsBlock);
	}

	/**
	 * Actorof alpha value settings
	 *
	 * @param Target    Alpha value after change
	 * @param bIsBlock  trueIf so, block until the alpha value is updated.
	 */
	UASEventActorBase SetAlpha(const float Target, const bool bIsBlock = false)
	{
		if(UCel != nullptr) bIsAlphaUpdate = true;
		TargetAlpha = Target;

		if(bIsBlock) WaitInOut();

		return this;
	}

	/**
	 * ActorofIN/OUTwait(sync)
	 */
	void WaitInOut()
	{
		while(bIsAlphaUpdate)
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
			bIsAlphaUpdate = false;
			if(UCel != nullptr) UCel.Alpha = TargetAlpha;
		}
	}

	/**
	 * LookAtSet the target
	 *
	 * @param Target  LookAtTarget
	 * @param bReset  trueIf so, reset interpolation
	 */
	UASEventActorBase LookAt(const UASEventActorBase Target, const bool bReset = false)
	{
		return LookAt(Target.Actor, bReset);
	}

	/**
	 * LookAtSet the target
	 *
	 * @param Target  LookAtTarget
	 * @param bReset  trueIf so, reset interpolation
	 */
	UASEventActorBase LookAt(AActor Target, const bool bReset = false)
	{
		LookAtTarget = Target;

		if(Human != nullptr)
		{
			Human.SetUseLookAt(true);
			Human.SetLookAtTargetActor(Target, bReset);
		}

		return this;
	}

	/**
	 * the cameraLookAt
	 *
	 * @param Index  LookAt Actorof index(0~)
	 */
	UASEventActorBase LookAtCamera(const int Index) { return LookAtCamera(false, Index); }

	/**
	 * the cameraLookAt
	 *
	 * @param bReset  trueIf so, reset interpolation
	 * @param Index   LookAt Actorof index(0~)
	 */
	UASEventActorBase LookAtCamera(bool bReset = false, const int Index = 0) { return this; }

	/**
	 * LookAtRelease
	 *
	 * @param bReset  trueIf so, reset interpolation
	 */
	UASEventActorBase NoLook(const bool bReset = false)
	{
		LookAtTarget = nullptr;

		if(Human != nullptr)
		{
			Human.SetLookAtTargetActor(nullptr, bReset);
		}
		return this;
	}

	/**
	 * LookAtof update
	 */
	void UpdateLookAt()
	{
		if(Human != nullptr && Human.RefAnimAI != nullptr)
		{
			if(Human.RefAnimAI.LookAtTargetActor != nullptr)
			{
				LookAt(Human.RefAnimAI.LookAtTargetActor, true);
			}
			else NoLook(true);
		}
	}

	/**
	 * Whistle change
	 */
	void ChangeWhistle( const EWhistleRank Rank )
	{
		if(Human != nullptr)
		{
			Human.ModularCharacterComponent.SyncChangeWhistle(Rank, false);
		}
	}

	/**
	 * Update process every frame
	 *
	 * @param DeltaTime  elapsed time(ms)
	 */
	void Tick(const float DeltaTime)
	{
		// Alpha update process
		if(bIsAlphaUpdate && UCel != nullptr)
		{
			float step = DeltaTime * 60.f / 20.f * AlphaFadeSpeed;
			if(EventCtrl != nullptr && EventCtrl.bIsForward) step *= 2.f;

			if(UCel.Alpha > TargetAlpha)
			{
				UCel.Alpha -= step;
				if(UCel.Alpha <= 0.f)
				{
					Hide();
					UCel.Alpha = 0.f;
					bIsAlphaUpdate = false;
				}
			}
			else if(UCel.Alpha < TargetAlpha)
			{
				UCel.Alpha += step;
				if(UCel.Alpha >= 1.f)
				{
					UCel.Alpha = 1.f;
					bIsAlphaUpdate = false;
				}
			}
		}

		if(Actor != nullptr && EventCtrl != nullptr)
		{
			Actor.CustomTimeDilation = EventCtrl.bIsForward ? 2.f : 1.f;
		}

		// Lip-sync delay
		if(LipSyncDelay > 0.f && Vowel != nullptr)
		{
			LipSyncDelay -= DeltaTime;
			if(LipSyncDelay <= 0.f) Vowel.SetEnableVowelMorph(true);
		}
	}

	//-------------------------------------------------------------------------
	//	eventActorOnly
	//-------------------------------------------------------------------------
	/**
	 * Actorof standing position settings
	 *
	 * @param PosX				left/right standing position(-1.f~1.f)
	 * @param bIsFront			front/back standing position(truemeans front)
	 * @parma bUpdateTargetPos	truethenTargetPosXUpdate
	 */
	UASEventActorBase SetPos(
		const float PosX,
		const bool bIsFront = true,
		const bool bUpdateTargetPos = true
	) {
		return this;
	}

	/**
	 * Actorof movement
	 *
	 * @param PosX  Standing position after move(-1.f~1.f)
	 */
	UASEventActorBase SetMove(const float Target)
	{
		return this;
	}

	//-------------------------------------------------------------------------
	//	private
	//-------------------------------------------------------------------------
	/**
	 * Get teleport position
	 */
	protected void GetTeleportTransform(
		const FName& TargetName, FVector& Loc, FRotator& Rot
	) {
		auto Target = FindTargetPoint(TargetName);
		if(Target != nullptr)
		{
			// Get the target point position and rotation
			Loc = Target.GetActorLocation();
			Rot = Target.GetActorRotation();

			// Capsule component height correction
			if(Type != EASPleloadTypeEnum::RESEARCH_ITEM)
			{
				auto Comp = Cast<UCapsuleComponent>(Actor.RootComponent);
				Loc.Z += Comp.GetScaledCapsuleHalfHeight();
			}
		}
	}

}; // class UASEventActorBase
