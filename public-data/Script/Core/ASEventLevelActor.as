//*****************************************************************************
//	Event level actor
//
//	[At level start]
//		ALevelScriptActor::BeginPlay
//		AASEventLevelActor::BeginPlay
//			Level initialization and get the preset camera
//		AASEventLevelActor::OnLevelSetup
//			Map-common background loading, etc.
//		AASEventBase::OnLevelSetup
//			Per-event preload, etc.
//
//	[At level end]
//		ALevelScriptActor::EndPlay
//		AASEventLevelActor::EndPlay
//
//	[Talked to]
//		TalkEvent
//			Here, determine whether an event actually derives and branch
//
//	[Mined]
//		MiningEvent
//			Here, determine whether an event actually derives and branch
//*****************************************************************************
import Core.Fiber;
import Core.Utils;
import Core.ASCameraSwitcher;
import Core.ASEventPresetCamera;
import Core.ASPreloadActor;
import Core.ASEventActor;
import Core.ASBlockLoader;
import Core.ASEventControllerBase;
import Core.ASEventPicture;
import Core.ASEventSound;
import Core.ASEventForceFeedback;
import Core.ASEventUtils;
import Core.ASEventStatus;

import Core.ASWidget;
//*****************************************************************************
//	sequence
//*****************************************************************************
/** command */
enum EEVCMD
{
	IN,
	OUT,
	LOOKAT,

}; // enum EEvCmd

/** Sequence info */
struct FEvSeq
{
	/** command */
	EEVCMD Cmd;

	/** receive commandActor */
	UASEventActor Actor;

	/** LookAtdoActor */
	AActor Target;

	/**
	 * Constructor
	 *
	 * @param Cmd     command
	 * @param Pos     Standing position
	 * @param Actot   TargetActor
	 * @param Target  LookAtTarget
	*/
	FEvSeq(
		const EEVCMD Cmd,
		UASEventActor Actor,
		AActor Target = nullptr
	) {
		this.Cmd    = Cmd;
		this.Actor  = Actor;
		this.Target = Target;
	}

} // struct FEvSeq

/**
 * Actorof exit
 *
 * @param Actot  TargetActor
 */
FEvSeq SeqOut(UASEventActor Actot)
{
	return FEvSeq(EEVCMD::OUT, Actot);
}

/**
 * Actor's entrance
 *
 * @param Actot   TargetActor
 * @param Target  LookAtTarget
 */
FEvSeq SeqIn(
	UASEventActor Actot, AActor Target = nullptr
) {
	return FEvSeq(EEVCMD::IN, Actot, Target);
}

/**
 * Actor's entrance
 *
 * @param Actot   TargetActor
 * @param Target  LookAtTarget
 */
FEvSeq SeqIn(
	UASEventActor Actot, UASEventActor Target
) {
	return FEvSeq(EEVCMD::IN, Actot, Target.Actor);
}

/**
 * LookAtChange of
 *
 * @param Actot   TargetActor
 * @param Target  LookAtTarget
 */
FEvSeq SeqLookAt(
	UASEventActor Actot, UASEventActor Target
) {
	return FEvSeq(EEVCMD::LOOKAT, Actot, Target.Actor);
}
//*****************************************************************************
//	Event controller class
//*****************************************************************************
class UASEventController : UASEventControllerBase
{
	//-------------------------------------------------------------------------
	//	variable
	//-------------------------------------------------------------------------
	/** Event level actor */
	private AASEventLevelActor Parent;

	/** eventActor */
	TMap<int, UASEventActor> EventActors;

	/** Event picture */
	private TMap<int, UASEventPicture> EventPictures;

	/** Camera switcher */
	private TArray<UASCameraSwitcher> CameraSwitcher;

	/** Currently selected switcher */
	private int SelectSwitcherNo = -1;

	/** Load complete flag */
	private bool bLoaded = true;

	/** Whether it is a system event */
	bool bIsSystem = true;

	//-------------------------------------------------------------------------
	//	Initialization and release
	//-------------------------------------------------------------------------
	/**
	 * Setup
	 *
	 * @param Parent	 Parent'sAASSimpleEventActor
	 * @param bIsSystem  trueIf so, not an event
	 */
	void Setup(AASEventLevelActor Parent, const bool bIsSystem)
	{
		this.Parent	   = Parent;
		this.bIsSystem = bIsSystem;

		PC = Cast<AMIAPlayerController>(Gameplay::GetPlayerController(0));

		// Get the event widget
		Widget = PC.EventPartsWidget;

		// Event play mode settings(Initial state is hidden)
		Widget.ShowPushIcon(true);
		Widget.SetKeyIcon(EKeyIconKind::KIK_Hide);

		// Provisionally create camera switcher
		CameraSwitcher.Empty();
		for(int i = 0 ; i < 9 ; ++ i)
		{
			CameraSwitcher.Add(
				Cast<UASCameraSwitcher>(NewObject(WorldContext, UASCameraSwitcher::StaticClass()))
			);
		}
	}

	/** Controller end process */
	void Destroy()
	{
		// Clear the fast-forward and auto icons
		Widget.SetKeyIcon(EKeyIconKind::KIK_Hide);
		Widget.ShowPushIcon(false);

		// spawned for the eventActorof deletion
		for(auto& it : EventActors) { it.Value.Destroy(); }
		EventActors.Empty();

		// Delete event pictures
		for(auto& it : EventPictures) { it.Value.Destroy(); }
		EventPictures.Empty();

		// Delete the switcher
		for(auto& it : CameraSwitcher) { it.Destroy(); }
		CameraSwitcher.Empty();

		Parent = nullptr;
	}

	/**
	 * Update process every frame
	 *
	 * @param DeltaTime  elapsed time(ms)
	 */
	void Tick(const float DeltaTime)
	{
		if(!bIsSystem)
		{
			// To normal play
			if(bIsAuto && IsRegdButtonPressed(EKeyStateAssign::PAD_CANCEL))
			{
				bIsAuto = false;
			}
			// Auto
			else if(!bIsForward && IsRegdButtonPressed(EKeyStateAssign::PAD_L1))
			{
				bIsAuto = !bIsAuto;
			}

			// Start fast-forward
			if(PC.IsRegdButtonEnabled(EKeyStateAssign::PAD_R1))
			{
				bIsForward = true;
			}
			// Cancel fast-forward
			else
			{
				bIsForward = false;
			}

			Widget.SetKeyIcon(
				bIsForward ? EKeyIconKind::KIK_Fast :
				bIsAuto    ? EKeyIconKind::KIK_Auto :
				bIsKeyWait ? EKeyIconKind::KIK_KeyWait :
							 EKeyIconKind::KIK_Hide
			);
		}

		// Event character update process
		for(auto& it : EventActors)
		{
			it.Value.Tick(DeltaTime);
		}
	}

	//-------------------------------------------------------------------------
	//	Actor
	//-------------------------------------------------------------------------
	/**
	 * for the eventActorcreate
	 *
	 * @param ID		characterID
	 * @param InName	asset name
	 * @param bShow		trueIf so, show after loading
	 * @param PosX		left/right standing position(-1.f~1.f)
	 * @param bIsFront	front/back standing position(truemeans front)
	 */
	UASEventActor SpawnActor(
		const int ID,
		const FString& InName,
		const bool bShow = true,
		const float PosX = 0.f,
		const bool bIsFront = true
	) {
		return SpawnActor(ID, InName, "EV", bShow, PosX, bIsFront);
	}
	/**
	 * for the eventActorcreate
	 *
	 * @param ID		characterID
	 * @param InName	asset name
	 * @param Suffix    Suffix asset name
	 * @param bShow		trueIf so, show after loading
	 * @param PosX		left/right standing position(-1.f~1.f)
	 * @param bIsFront	front/back standing position(truemeans front)
	 */
	UASEventActor SpawnActor(
		const int ID,
		const FString& InName,
		const FString& Suffix,
		const bool bShow = true,
		const float PosX = 0.f,
		const bool bIsFront = true
	) {
		auto Actor = CreateEventActor().Setup(
			this,
			ID,
			FString::Printf(
				"/Game/MadeInAbyss/Characters/%s/AI/BP_%s%s.BP_%s%s_C",
				InName, InName, Suffix, InName, Suffix
			),
			bShow,
			PosX,
			bIsFront,
			EventActors.Num()
		);

		EventActors.Add(ID, Actor);

		return Actor;
	}

	/**
	 * Create an object for the event
	 *
	 * @param UUID		uniqueID
	 * @param InName	asset name
	 * @param PosTag	Object bind destination
	 * @param bShow		trueIf so, show after loading
	 */
	UASEventActor SpawnObject(
		const int UUID,
		const FString& InName,
		const FName PosTag,
		const bool bShow = true
	) {
		auto Actor = CreateEventActor().SetupObject(
			this, UUID, InName, PosTag, bShow
		);

		EventActors.Add(UUID, Actor);

		return Actor;
	}

	/**
	 * for eventActorof deletion
	 *
	 * @param Actor  DeleteActor
	 */
	void DestroyActor(UASEventActor Actor)
	{
		EventActors.Remove(Actor.ID);
		Actor.Destroy();
	}

	/**
	 * Create player for event
	 *
	 * @param bShow		trueIf so, show after loading
	 * @param PosX		left/right standing position(-1.f~1.f)
	 * @param bIsFront	front/back standing position(truemeans front)
	 */
	UASEventActor SpawnPlayer(
		const bool bShow = true,
		const float PosX = 0.f,
		const bool bIsFront = true
	) {
		auto GI     = UMIAGameInstance::GetGameInstance();
		auto Gender = GI.PlayerAttribute.Appearance.Gender;
		if(Gender == EGender::ECG_Male)
		{
			return SpawnActor(900, "0900PlayerM", "EV", bShow, PosX, bIsFront);
		}
		else
		{
			return SpawnActor(900, "0901PlayerF", "EV", bShow, PosX, bIsFront);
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
				// Not loaded yet
				if(it.Value.Actor == nullptr)
				{
					requests.Add(FSoftObjectPath(FName(it.Value.AssetName)));
				}
			}
			// There is something to load
			if(requests.Num() >= 1)
			{
				RequestAsyncLoad(requests, this, n"OnLoadedActor");
			}
			// Everything was already loaded
			else
			{
				bLoaded = true;
				return;
			}

			while(!bLoaded) pause();

			bool IsInitialied = false;
			while(!IsInitialied)
			{
				pause();

				IsInitialied = true;
				for(auto& it : EventActors)
				{
					if(!it.Value.IsInitialied())
					{
						IsInitialied = false;
						break;
					}
				}
			}
			wait(20); // Framecount
		}
		else bLoaded = true;
	}

	/**
	 * UseCharaLightColor settings
	 *
	 * @param LightColor  color
	 */
	void SetLightColorToAllActor(const FLinearColor LightColor)
	{
		for(auto& it : EventActors)
		{
			it.Value.LightColor = LightColor;
			it.Value.SetLightColor(LightColor);
		}
	}

	/**
	 * UseCharaLightColor correction
	 *
	 * @param Scale  Scale
	 */
	void SetLightScaleToAllActor(const float Scale)
	{
		for(auto& it : EventActors) { it.Value.SetLightScale(Scale); }
	}

	/**
	 * UseCharaLightInitialization of
	 *
	 * @param Actor  InitializeActor
	 */
	void InitCharaLight(UASEventActor Actor, float Scale = 1.f)
	{
		FLinearColor LightColor = FLinearColor::White;
		if(Parent.MapLight != nullptr && IsMapOfAbyss(Parent.PlayMapNo))
		{
			float LightScale = Parent.UCelSceneActor.GlobalLightScale;

			LightColor = Parent.MapLight.GetLightColor();
// This is calculated at draw time, so it is unnecessary.
//			LightColor.R /= LightScale;
//			LightColor.G /= LightScale;
//			LightColor.B /= LightScale;
		}

		Actor.LightColor = LightColor;
		Actor.SetLightColor(LightColor);
		if(Scale != 1.f) Actor.SetLightScale(Scale);
	}

	//-------------------------------------------------------------------------
	//	Event picture
	//-------------------------------------------------------------------------
	/**
	 * create event picture(sync)
	 *
	 * @param ID	   Event picture number
	 * @param bScreen  falsethen3Ddraw in space
	 * @param bIsUMG   UMGwhether to use
	 *
	 * @return  Event picture class
	 */
	UASEventPicture SpawnPicture(
		const int ID,
		const bool bScreen = false,
		const bool bIsUMG = true
	) {
		UASEventPicture Picture;
		if(EventPictures.Find(ID, Picture)) return Picture;

		auto PicClass = Cast<UASEventPicture>(NewObject(
			WorldContext, UASEventPicture::StaticClass()
		));
		EventPictures.Add(ID, PicClass);

		auto Camera = SelectSwitcherNo >= 0 ? CameraSwitcher[SelectSwitcherNo].Camera : nullptr;
		if(Camera != nullptr)
		{
			auto Component = Cast<UCameraComponent>(
				Camera.GetComponentByClass(UCameraComponent::StaticClass())
			);
			PicClass.Spawn(
				this, Component, Camera.PictureLength, ID, bScreen, bIsUMG
			);
		}
		else
		{
			auto Component = Cast<UCameraComponent>(
				Parent.OriginalViewTarget.GetComponentByClass(UCameraComponent::StaticClass())
			);
			PicClass.Spawn(
				this, Component, 100.f, ID, bScreen, bIsUMG
			);
		}

		return PicClass;
	}

	/**
	 * Delete event pictures
	 *
	 * @param Picture  Event picture class
	 */
	void DestroyPicture(UASEventPicture Picture)
	{
		Picture.Hide();
		EventPictures.Remove(Picture.ID);
		Picture.Destroy();
	}

	/**
	 * Blackout(sync)
	 *
	 * @param bScreen  falsethen3Ddraw in space
	 */
	void BlackOut(const bool bScreen = false)
	{
		auto Pic = SpawnPicture(1012, bScreen);
		Pic.In();
		Parent.Wait(0.5f);
	}

	/**
	 * Black in(sync)
	 */
	void BlackIn()
	{
		UASEventPicture Pic;
		if(EventPictures.Find(1012, Pic))
		{
			Pic.Out();
			Parent.Wait(0.5f);
		}
	}

	/**
	 * Delete blackout
	 */
	void BlackDel()
	{
		UASEventPicture Pic;
		if(EventPictures.Find(1012, Pic)) DestroyPicture(Pic);
	}
	//-------------------------------------------------------------------------
	//	camera
	//-------------------------------------------------------------------------
	/**
	 * Create camera switcher
	 *
	 * @param SwitchNo  Switcher number(1~)
	 * @param CameraNo  Camera number
	 * @param PosTag    Camera position
	 *
	 * @return Switcher
	 */
	void CreateSwitcher(
		const int   SwitchNo,
		const int   CameraNo,
		const FName PosTag
	) {
		if(SwitchNo < 1 || SwitchNo > CameraSwitcher.Num()) return;

		AASEventPresetCamera Camera;
		Parent.PresetCamera.Find(CameraNo, Camera);
		CameraSwitcher[SwitchNo - 1].Initialize(PosTag, Camera);
	}

	/**
	 * Bind the character to the switcher
	 *
	 * @param SwitchNo	Switcher number(1~)
	 * @param Actot		TargetActor
	 */
	void BindSwitcher(const int SwitchNo, UASEventActor Actor)
	{
		if(SwitchNo < 1 || SwitchNo > CameraSwitcher.Num())
		{
			Actor.SwitchNo = -1;
			Actor.Switcher = nullptr;
		}
		else
		{
			Actor.SwitchNo = SwitchNo;
			Actor.Switcher = CameraSwitcher[SwitchNo - 1];
		}

		Actor.SetPos(Actor.TargetPosX, Actor.bIsFront);
	}

	/**
	 * camera switch
	 *
	 * @param SwitchNo  Switcher number(1~)
	 * @param bFadeIn   trueIf so, fade in
	 * @param blend     Camera blend time
	 */
	void SwitchCamera(
		const int SwitchNo,
		const bool bFadeIn = true,
		const float blend = 0.f
	) {
		if(SwitchNo < 1 || SwitchNo > CameraSwitcher.Num()) return;

		auto& Switcher = CameraSwitcher[SwitchNo - 1];
		SelectSwitcherNo = SwitchNo - 1;

		// Actorof update
		for(int Phase = 0 ; Phase < 3 ; ++ Phase)
		{
			for(auto& it : EventActors)
			{
				auto Actor = it.Value;
				if(Actor.Type != EASPleloadTypeEnum::EVENT_ACTOR) continue;

				bool bNewHide = Actor.bHide || SwitchNo != Actor.SwitchNo;

				// character'sHide
				if(Phase == 0 && bNewHide)
				{
					bool bOldHide = Actor.bHide;
					Actor.Hide(true);
					Actor.bHide = bOldHide;
				}
				// character'sShow
				else if(Phase == 1 && !bNewHide)
				{
					Actor.Hide(false);
				}
				// LookAtsettings
				else if(Phase == 2 && !bNewHide)
				{
					Actor.UpdateLookAt();
				}
			}
		}

		// Activate preset camera
		Switcher.Camera.SetActorLocation(Switcher.CameraLocation);
		Switcher.Camera.SetActorRotation(Switcher.CameraRotation);
		Parent.ActivatePresetCamera(bFadeIn, blend, Switcher.Camera);
	}

	/**
	 * cameraLookAtActorget
	 *
	 * @param SwitchNo  Switcher number(0If so, the switcher in use)
	 * @param Index     LookAt Actorof index(0~)
	 *
	 * @return  cameraLookAtActor
	 */
	AActor LookAtCamera(const int SwitchNo = 0, const int Index = 0)
	{
		if(SwitchNo < 0 || SwitchNo > CameraSwitcher.Num()) return nullptr;

		auto& Switcher = CameraSwitcher[SwitchNo == 0 ? SelectSwitcherNo : SwitchNo - 1];
		return Switcher.CameraLookAtActors[Index];
	}

	//-------------------------------------------------------------------------
	//	sequence
	//-------------------------------------------------------------------------
	/**
	 * Play sequence
	 *
	 * @param Sqe1  Sequence command
	 */
	void ExecSeq(FEvSeq& Seq1)
	{
		TArray<FEvSeq> Sequences;
		Sequences.Add(Seq1);
		ExecSequences(Sequences);
	}

	/**
	 * Play sequence
	 *
	 * @param Sqe1  Sequence command1
	 * @param Sqe2  Sequence command2
	 */
	void ExecSeq(FEvSeq& Seq1, FEvSeq& Seq2)
	{
		TArray<FEvSeq> Sequences;
		Sequences.Add(Seq1);
		Sequences.Add(Seq2);
		ExecSequences(Sequences);
	}

	/**
	 * Play sequence
	 *
	 * @param Sqe1  Sequence command1
	 * @param Sqe2  Sequence command2
	 * @param Sqe3  Sequence command3
	 */
	void ExecSeq(FEvSeq& Seq1, FEvSeq& Seq2, FEvSeq& Seq3)
	{
		TArray<FEvSeq> Sequences;
		Sequences.Add(Seq1);
		Sequences.Add(Seq2);
		Sequences.Add(Seq3);
		ExecSequences(Sequences);
	}

	/**
	 * Play sequence
	 *
	 * @param Sqe1  Sequence command1
	 * @param Sqe2  Sequence command2
	 * @param Sqe3  Sequence command3
	 * @param Sqe4  Sequence command4
	 */
	void ExecSeq(FEvSeq& Seq1, FEvSeq& Seq2, FEvSeq& Seq3, FEvSeq& Seq4)
	{
		TArray<FEvSeq> Sequences;
		Sequences.Add(Seq1);
		Sequences.Add(Seq2);
		Sequences.Add(Seq3);
		Sequences.Add(Seq4);
		ExecSequences(Sequences);
	}

	/**
	 * Play sequence
	 *
	 * @param Sequences  Sequence command list
	 */
	void ExecSequences(TArray<FEvSeq> Sequences)
	{
		for(auto& it : Sequences)
		{
			// Actorof exit
			if(it.Cmd == EEVCMD::OUT)
			{
				it.Actor.SetAlpha(0.f);
			}
			// ActorEntry preparation of
			if(it.Cmd == EEVCMD::IN)
			{
				it.Actor.SetAlpha(0.f, 0.f);
			}
		}
		pause();

		// ActorWaiting for exit of
		for(auto& it : Sequences)
		{
			if(it.Cmd == EEVCMD::OUT)
			{
				it.Actor.WaitInOut();
				it.Actor.StopAnim();
			}
		}
		pause();

		for(auto& it : Sequences)
		{
			if(it.Cmd == EEVCMD::IN)
			{
				it.Actor.SetPos(it.Actor.TargetPosX, it.Actor.bIsFront);
				it.Actor.Show();
			}
			else if(it.Cmd == EEVCMD::LOOKAT) it.Actor.LookAt(it.Target);
		}
		for(auto& it : Sequences)
		{
			// Actor's entrance
			if(it.Cmd == EEVCMD::IN)
			{
				it.Actor.SetAlpha(0.f, 1.f);
				// LookAtTarget change
				if(it.Target != nullptr) it.Actor.LookAt(it.Target, true);
				else it.Actor.NoLook(true);
			}
		}

		// ActorWaiting for entry of
		for(auto& it : Sequences)
		{
			if(it.Cmd == EEVCMD::IN) it.Actor.WaitInOut();
		}
	}

	//-------------------------------------------------------------------------
	//	event
	//-------------------------------------------------------------------------
	/**
	 * Event skip check
	 *
	 * @return  trueIf so, start skip
	*/
	bool CheckEventSkip() override
	{
		if(true
			&& IsRegdButtonPressed(EKeyStateAssign::PAD_SELECT)
			// Not a system event
			&& !bIsSystem
			// Not during event skip
			&& !bIsSkip
			// Event skip display available
			&& Parent.GI.IsActiveEventSkip()
		) {
			// Skip confirmation
			if(Parent.GI.Option.ConfirmEventSkip && !Parent.YesNo(
				ULibUtilities::GetFixedMessage("EventSkipConfirmMessage"),
				true, EYesNoWinCursor::YNC_Yes
			)) return false;

			Widget.ShowPushIcon(false);
			Parent.MsgClose();
			Parent.StopForceFeedback();
			if(!ULibFade::IsFadeOut())
			{
				ULibFade::SetBlackOut(0.5f);
				while(!ULibFade::IsFaded()) pause();
			}
			bIsAuto    = false;
			bIsForward = false;
			bIsSkip    = true;

			return true;
		}
		return false;
	}

	/**
	 * Cancel event skip
	 */
	void CancelEventSkip()
	{
		// cancel skip
		if(!bIsSkip) return;

		bIsSkip = false;

		// Restore the animation
		for(auto& it : EventActors)
		{
			auto Actor = it.Value;

			if(Actor.Actor != nullptr)
			{
				Actor.StopAnim(0.f, true);
				Actor.PlayAnim(Actor.PlayAnimNo, 0.1f, Actor.bAnimLoop);
			}
		}

		wait(20); // Framecount

		// BGMRestore of
		if(Parent.EventBgmNo != -1) ULibSound::PlayBgm(Parent.EventBgmNo, Parent.EventBgmVol);
		else ULibSound::StopBgm(0.5f);

		ULibFade::SetFadeIn(0.5f);
		while(!ULibFade::IsFaded()) pause();
	}

	//-------------------------------------------------------------------------
	//	private
	//-------------------------------------------------------------------------
	/** Actor's load complete callback */
	UFUNCTION()
	protected void OnLoadedActor()
	{
		for(auto& it : EventActors)
		{
			auto Actor = it.Value;

			// Not spawned
			if(Actor.Actor == nullptr)
			{
				Actor.Spawn();
				InitCharaLight(Actor);
			}
		}
		bLoaded = true;
	}

}; // class UASEventController
//*****************************************************************************
//	Event level actor class
//*****************************************************************************
class AASEventLevelActor : AMIAAngelScriptLevel
{
	//-------------------------------------------------------------------------
	//	variable
	//-------------------------------------------------------------------------
	/** Fiber for async processing */
	private UASFibers Fibers;

	/** Player controller */
	AMIAPlayerController PC;

	/** Game instance */
	UMIAGameInstance GI;

	/** Event widget */
	UMIAEventWidget Widget;

	/** Cel shader sceneActor */
	AUCelSceneActor UCelSceneActor;

	/** Directional light */
	ULightComponent MapLight;

	/** Default player camera */
	AActor OriginalViewTarget;

	/** Preset camera */
	TMap<int, AASEventPresetCamera> PresetCamera;

	/** Currently selected preset camera */
	private int SelectCameraNo;

	/** Position of the currently selected preset camera */
	private FName SelectCameraPosTag;

	/** PreloadActor */
	private TArray<UASPreloadActor> PreloadActors;

	/** Voice playbackActor */
	private UASPreloadActor VoicePlaybackActor;

	/** Event script */
	AASEventBase EventScript;

	/** Whether level initialization has finished */
	bool bIsLevelInitialized = false;

	/** Whether travel between maps is prohibited */
	bool bMapChangeBlocked = false;

	/** Map number during play(Overwrite prohibited) */
	int PlayMapNo = 0;

	/** Destination map number */
	int TravelMapNo = 0;

	/** Move cost */
	FMIAMapChangeCost MapChangeCost;

	/** Event controller */
	private UASEventController EventCtrl;

	/** Whether the message window is open */
	private bool bOpendMessage = false;

	/** Load complete flag */
	private bool bLoaded;

	/** Whether sublevel loading has finished */
	UPROPERTY(BlueprintReadWrite, Category = "MIA|Event")
	bool SubLevelLoaded;

	/** In-gameBGMnumber */
	int GameBgmNo = -1;

	/** In-gameBGMVolume */
	float GameBgmVol = 1.f;

	/** During eventBGMnumber(for skip restore) */
	int EventBgmNo = -1;

	/** During eventBGMVolume(for skip restore) */
	float EventBgmVol = 1.f;

	/** Sequence playing flag */
	bool bIsPlaySeq = false;

	/** Last played sequence number */
	int PlaySeqNo = 0;

	/** Level for the last played sequence */
	private FName PlaySeqName = n"";

	/** Backlog to stack after playing the sequence */
	private TArray<int> SequenceBacklogs;

	/** Autosaving */
	private bool bIsAutoSaving = false;

	/** Last drawn speaker(for skip) */
	private FText LastTalker;

	/** Last drawn message(for skip) */
	private FText LastMessage;

	/** Currently playing vibration(for skip) */
	private EEventForceFeedback LastForceFeedback = EEventForceFeedback::None;

	/** Save data was loaded */
	bool bIsGameLoaded = false;

	/** DebugExecEvent Called */
	private bool bDebugPlay = false;

	/** Whether in a tutorial*/
	bool bPlayedTutorial = false;

	/** Ambient sound volume */
	float NowEnvVolume = 1.f;

	/** Only during overlap events */
	private bool bBusyCheck = false;

	/** Event pending */
	private bool bEventPending = false;

	//-------------------------------------------------------------------------
	//	level
	//-------------------------------------------------------------------------
	/** Process after component initialization */
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents()
	{
		GI = UMIAGameInstance::GetGameInstance();
		GI.PlayMapNo = PlayMapNo;
		UMIASingletonObject::GetInstance().bSoundfxMuted = false;

		// Spawner manager initialization
		GI.SpawnManager.Initialize();

		// Mute ambient sound
		MuteEnvSound();
	}

	/**
	 * GamePausebecame, was released
	 *
	 * @param bIsPause  truethenGamePauseBecame
	 */
	UFUNCTION(BlueprintOverride)
	void SetPause( const bool bIsPause )
	{
		// If paused, switch to a snapshot
		if(bIsPause)
		{
			// Standing character
			for(auto& Actor : PreloadActors)
			{
				auto& Human = Actor.Human;
				if(Human != nullptr)
				{
					Human.StorePoseSnapshot();
					Human.RefAnimAI.SnapshotAlpha = 1.f;
				}
			}

			// Event character
			if(EventCtrl != nullptr)
			{
				for(auto& Actor : EventCtrl.EventActors)
				{
					auto& Human = Actor.Value.Human;
					if(Human != nullptr)
					{
						Human.StorePoseSnapshot();
						Human.RefAnimAI.SnapshotAlpha = 1.f;
					}
				}
			}
		}
		else
		{
			Fibers.PushBack(UASFiber::Create(this, n"SnapShotOff"));
		}
	}

	/** Restore from snapshot */
	protected void SnapShotOff()
	{
		pause();

		// Standing character
		for(auto& Actor : PreloadActors)
		{
			auto& Human = Actor.Human;
			if(Human != nullptr) Human.RefAnimAI.SnapshotAlpha = 0.f;
		}

		// Event character
		if(EventCtrl != nullptr)
		{
			for(auto& Actor : EventCtrl.EventActors)
			{
				auto& Human = Actor.Value.Human;
				if(Human != nullptr) Human.RefAnimAI.SnapshotAlpha = 0.f;
			}
		}
	}

	/** Level start */
	UFUNCTION(BlueprintOverride)
	void BeginPlay()
	{
		ULibFade::SetBlackOut(0.f);

		SubLevelLoaded = true;

		// Initialization at level start
		ULibLevel::LevelInitialize();

		PC = Cast<AMIAPlayerController>(Gameplay::GetPlayerController(0));

		Fibers = UASFibers::Create();

		// Abyss time Tick ON
		GI.bAbyssTimeTick = true;

// ToDo Don't forget to delete
		// Override the event number for debug
		if(GetEventNo() == 0)
		{
			DebugExecEvent(PlayMapNo);
			bDebugPlay = true;
		}

		// Cel shader sceneActorget
		UCelSceneActor = Cast<AUCelSceneActor>(
			Gameplay::GetActorOfClass(AUCelSceneActor::StaticClass()
		));
		UCelSceneActor.SetTickableWhenPaused(true);

		// Directional light
		auto DirectionalLight = Cast<ADirectionalLight>(
			Gameplay::GetActorOfClass(ADirectionalLight::StaticClass()
		));
		if(DirectionalLight != nullptr) MapLight = DirectionalLight.LightComponent;

		// Save camera
		OriginalViewTarget = PC.GetViewTarget();

		// Get the preset camera on the level
		FindPresetCamera();

		// Setup at level start
		OnLevelSetup();
	}

	/**
	 * Setup at level start(async)
	 *
	 * @note  Support and eventsActorload and so on
	 */
	void OnLevelSetup()
	{
		// Not a load, or an inter-level save
		if(!GI.IsGameLoaded() || GI.IsLevelSaveData()) SetEvFlag(EEventFlag::LOAD_ENEMY_LEVEL);
		else bIsGameLoaded = true;

		// Initialize weather process on load
		if(bIsGameLoaded) {
			GI.bEventWeatherEnabled = false;
			GI.bPauseWeather = false;

			// Fix flag
			{
				int Val = GetEvVal(EEventValue::CHR_SHIGGY_1_QUEST_NO);
				if(Val < 0 || Val >= 15) SetEvVal(EEventValue::CHR_SHIGGY_1_QUEST_NO, 0);
			}
			{
				int Val = GetEvVal(EEventValue::CHR_SHIGGY_2_QUEST_NO);
				if(Val < 0 || Val >= 15) SetEvVal(EEventValue::CHR_SHIGGY_2_QUEST_NO, 0);
			}
			{
				int Val = GetEvVal(EEventValue::CHR_NANACHI_QUEST_NO);
				if(Val < 0 || Val >= 10) SetEvVal(EEventValue::CHR_NANACHI_QUEST_NO , 0);
			}
		}

		if(EventScript != nullptr)
		{
			EventScript.Adv = this;
			EventScript.OnLevelSetup(GetEventNo());
		}

		// Voice playbackActor
		VoicePlaybackActor = CreatePreloadActor().Setup(
			EASPleloadTypeEnum::VOICE_PLAYBACK_ACTOR,
			"/Game/MadeInAbyss/UI/Common/BP_VoicePlayActor.BP_VoicePlayActor_C",
			true
		);
		PreloadActors.Add(VoicePlaybackActor);

		// Loading the support character
		if(IsMapOfAbyss(PlayMapNo))
		{
			for(int i = 0 ; i < 3 ; ++ i)
			{
				auto Actor = PreloadSupporter(i);
				if(Actor != nullptr) PreloadActors.Add(Actor);
			}
		}

		// Preload if necessary
		if(PreloadActors.Num() >= 1)
		{
			TArray<FSoftObjectPath> requests;
			for(auto& Actor : PreloadActors)
			{
				requests.Add(FSoftObjectPath(FName(Actor.AssetName)));
			}
			RequestAsyncLoad(requests, this, n"LoadedLevelHandler");
		}
		else LoadedLevelHandler();
	}

	/** Level end */
	UFUNCTION(BlueprintOverride)
	void EndPlay(EEndPlayReason)
	{
		// Spawner manager initialization
		GI.SpawnManager.Initialize();

		// Abyss time Tick OFF
		GI.bAbyssTimeTick = false;
	}

	/** Tick */
	UFUNCTION(BlueprintOverride)
	void Tick(float DeltaTime)
	{
		Fibers.Execute(DeltaTime);

		if(EventCtrl != nullptr) EventCtrl.Tick(DeltaTime);
		if(EventScript != nullptr) EventScript.Tick(GetEventNo(), DeltaTime);
	}

	/** Loading-complete handler at level start */
	UFUNCTION()
	protected void LoadedLevelHandler()
	{
		if(PreloadActors.Num() >= 1)
		{
			TArray<UASPreloadActor> RemoveActors;

			for(auto& Actor : PreloadActors)
			{
				Actor.Spawn();
				if(Actor.Type == EASPleloadTypeEnum::AI_SUPPORTER)
				{
					RemoveActors.Add(Actor);
				}
			}

			for(auto& Actor : RemoveActors) { PreloadActors.Remove(Actor); }
		}

		auto Fiber = UASFiber::Create(this, n"OnLevelLoaded");
		if(Fiber != nullptr) Fibers.PushBack(Fiber);
	}

	/** Loading complete at level start(Fiber) */
	protected void OnLevelLoaded()
	{
		auto Player = GetPlayer();

		// Of the player and othersBeginPlaywait
		pause();

		// Wait to get the event widget
		while(Widget == nullptr)
		{
			Widget = PC.EventPartsWidget;
			pause();
		}

		// Wait for sublevel loading
		if(EventScript != nullptr) WaitSubLevelLoading();

		Player.StartPlay();

		// Disable examinable objects
		HideEventMakeSure();

		// Mining point initialization
		GetGameMode().GimmickManager.OnLevelSetup(PlayMapNo);

		// mapBGMGet number
		GameBgmNo  = GetMapBgm();
		GameBgmVol = 1.f;

		// Apply loaded data
		bool bIsLoaded = GI.IsGameLoaded();
		if(bIsLoaded)
		{
			// If it is an inter-level save
			if(GI.IsLevelSaveData())
			{
				GI.ApplyLevelSaveData();
				bIsLoaded = false;
			}

			GI.ApplyLoadData();

			// If not an inter-level save
			if(bIsLoaded)
			{
				GameBgmNo  = GetEvVal(EEventValue::BGM_NO);
				GameBgmVol = GetEvVal(EEventValue::BGM_VOL) * 0.01f;
			}
		}
		/** Apply whistle during debug */
		else if(bDebugPlay && !GI.bIsHelloMode)
		{
			Player.ModularCharacterComponent.SyncChangeWhistle(
				GetWhistle(), GI.PlayerAttribute.bSecondWhistle
			);
			bDebugPlay = false;
		}

		// Quest update
		GI.UpdateQuestMark();

		// Create dummy exclamation mark(PS4Support)
		if(GI.PlayMapNo == 80) RemoteEvent(n"SpawnDummyCaution");

		// Payment of the fast travel cost from Orth
		if(GetEvVal(EEventValue::FAST_TRAVEL_SATIETY) > 0)
		{
			Player.StatusManager.DecFastTravel(0, GetEvVal(EEventValue::FAST_TRAVEL_SATIETY));
			SetEvVal(EEventValue::FAST_TRAVEL_SATIETY, 0);
		}

		if(GameBgmNo == -1)
		{
			int BackupGameBgmNo = GameBgmNo;
			StopGameBgm();
			GameBgmNo = BackupGameBgmNo;
		}

		// Weather initialization
		GI.InitializeWeatherOnLoaded(!bIsLoaded);

		// Gimmick initialization
		if(!bIsLoaded)
		{
			GI.GimmickState.ClearMapStates();
		}
		GI.InitializeGimmicksOnLoaded(bIsLoaded);

		GI.InitializeMappingOnLoaded();

		// Start the spawner
		GI.SpawnManager.Wakeup(bIsLoaded);

		// Cost presentation
		PC.SetFastTravelDecParamater();
		while(PC.IsDecParamaterBusy()) { pause(); }

		// Stage entry flag ON
		if(GI.PlayMapNo != 0) GI.GetFlagManager().StageFlagOn(GI.PlayMapNo);

		bIsLevelInitialized = true;
		Player.SetDisable(false);

		// Unmute ambient sound
		NowEnvVolume = 1.f;
		ResumeEnvSound();

		if(EventScript != nullptr)
		{
			if(EventScript.OnLevelLoaded(GetEventNo(), bIsLoaded))
			{
				SetGameBgmInfo(GameBgmNo, GameBgmVol);
				return;
			}
		}

		pause();
		if(GameBgmNo != -1) PlayGameBgm(GameBgmNo, GameBgmVol);

		// Auto-save at level start
		if(GI.PrevMapNo != 0 && GI.PlayMapNo != 60 && !bIsLoaded) AutoSave();

		// Update the backpack when the player departs for the Abyss
		Player.OnLevelLoaded();
		// Enable player control
		Player.EnableInput(PC);

		ULibFade::SetFadeIn(0.5f);

		// place name display
		if(!bIsLoaded && (GI.PlayMapNo != 16 && GI.PlayMapNo != 60 && GI.PlayMapNo != 80))
		{
			PC.OpenMapNamePlate(GI.PlayMapNo);
		}
	}

	//-------------------------------------------------------------------------
	//	Sublevel
	//-------------------------------------------------------------------------
	/** Wait for sublevel loading(sync) */
	void WaitSubLevelLoading()
	{
		while(!SubLevelLoaded) pause();
		while(!IsSubLevelLoaded()) pause();
	}

	/**
	 * Sublevel loading(async)
	 *
	 * @param LevelList  List of sublevels to load
	 */
	void LoadSubLevels(const TArray<FString> LevelList)
	{
		for(auto& LevelName : LevelList)
		{
			AsyncLoadSubLevel(FName(LevelName));
		}
	}

	/**
	 * Unload sublevel(async)
	 *
	 * @param LevelList  List of sublevels to unload
	 */
	void UnloadSubLevels(const TArray<FString> LevelList)
	{
		for(auto& LevelName : LevelList)
		{
			UnloadSubLevel(FName(LevelName));
		}
	}

	//-------------------------------------------------------------------------
	//	map
	//-------------------------------------------------------------------------
	/**
	 * map change(async)
	 *
	 * @param MapNo      Map number
	 * @param MapPoint   Map point
	 * @param PrevMap    0if otherwise, overwrite the previous map number
	 * @param bAutoSave  truethenAutoSaveAlso perform
	 */
	void OnChangeMap(const int MapNo, const int MapPoint = 0, const bool bAutoSave = false)
	{
		bool bQuickSave = false;

		if(true
			// From Orth
			&& (PlayMapNo == 60 || PlayMapNo == 80)
			// To the Abyss
			&& IsMapOfAbyss(MapNo)
		) {
			// Transition to the Abyss
			PrintLog(">>>> GoToAbyss");
			GI.GoToAbyss();

			// Random map unselected state
			SetEvVal(EEventValue::RANDOM_MAP_30, 0);
			SetEvVal(EEventValue::RANDOM_MAP_42, 0);
			SetEvVal(EEventValue::RANDOM_MAP_43, 0);

			// Crimson Splitjaw at the glass rock reappears
			SetEvVal(
				EEventValue::ETC_301520_BENI,
				GetEvVal(EEventValue::SUB_LOST_AND_FOUND) == 4 ? 0 : 1
			);
		}
		else if(true
			// From the Abyss
			&& IsMapOfAbyss(PlayMapNo)
			// To Orth
			&& (MapNo == 60 || MapNo == 80)
		) {
			// Transition to Orth
			PrintLog(">>>> GoToOrth");
			GI.GoToOrth();
		}
		else bQuickSave = true;

		GI.PrevMapNo    = MapNo != 80 ? GI.PlayMapNo : -1;
		GI.PrevMapPoint = MapPoint;
		GI.PlayMapNo    = MapNo;

		StopGameBgm();

		// Disable player control
		Gameplay::GetPlayerPawn(0).DisableInput(PC);
		GetPlayer().ASSequenceStart();

		BlackFadeOut();

		// Pay cost
		GetPlayer().StatusManager.DecFastTravel(MapChangeCost.Life, MapChangeCost.Satiety);

		// Quest occurrence wait counter
		if(MapNo >= (PlayMapNo != 60 ? 1 : 2) && MapNo <= 50 && MapNo != 16)
		{
			// Kiyui
			{
				int Value = GI.EventValues[int(EEventValue::EVENT_COUNT_KIYUI)];
				if(Value > 0) -- GI.EventValues[int(EEventValue::EVENT_COUNT_KIYUI)];
			}
			// Caravan Fleet
			{
				int Value = GI.EventValues[int(EEventValue::EVENT_COUNT_CARAVAN)];
				if(Value > 0) -- GI.EventValues[int(EEventValue::EVENT_COUNT_CARAVAN)];
			}
		}

		// Abyss time Tick ON
		GI.bAbyssTimeTick = true;

		// Quick save for moving between levels
		if(bQuickSave) GI.MakeSaveData(true);

		// Auto-save
		if(bAutoSave)
		{
			SetEvFlag(EEventFlag::IS_SELECT_DESTINATION, true);
			AutoSave();
			SetEvFlag(EEventFlag::IS_SELECT_DESTINATION, false);
		}

		// Discard event-related things first
		if(EventCtrl != nullptr) EventCtrl.Destroy();
		// Delete standing characters
		for(auto& Actor : PreloadActors)
		{
			Actor.ShowCaution(EMIACautionEnum::None);
			Actor.Destroy();
		}
		PreloadActors.Empty();

		// Level switch
		SetActorTickEnabled(false);
		GI.ChangeLevel(MapNo);
	}

	/**
	 * map change(nonFiber)
	 *
	 * @param MapNo     Map number
	 * @param MapPoint  Map point
	 */
	UFUNCTION(BlueprintOverride)
	void ChangeMap(const int MapNo, const int MapPoint = 0)
	{
		TravelMapNo = MapNo * 100 + MapPoint;

		auto Fiber = UASFiber::Create(this, n"FibeChangeMapEvent");
		if(Fiber != nullptr) Fibers.PushBack(Fiber);
	}

	/**
	 * Layer move(nonFiber)
	 *
	 * @param Floor  Move destination layer(1~5)
	 */
	UFUNCTION(BlueprintOverride)
	void ChangeFloor(const int Floor)
	{
		switch(Floor)
		{
			case 1: GI.PlayMapNo = 60; ChangeMap( 1, 0); break;
			case 2: GI.PlayMapNo =  9; ChangeMap(10, 0); break;
			case 3: GI.PlayMapNo = 19; ChangeMap(21, 0); break;
			case 4: GI.PlayMapNo = 29; ChangeMap(30, 0); break;
			case 5: GI.PlayMapNo = 38; ChangeMap(39, 0); break;
		}
	}

	/**
	 * Get the random map draw number
	 *
	 * @return Lottery number(0~2)
	 */
	UFUNCTION(BlueprintOverride)
	int GetRandomMapLotNo(const int MapNo)
	{
		int LotNo = 0;

		switch(MapNo)
		{
			case 30: LotNo = GetEvVal(EEventValue::RANDOM_MAP_30); break;
			case 42: LotNo = GetEvVal(EEventValue::RANDOM_MAP_42); break;
			case 43: LotNo = GetEvVal(EEventValue::RANDOM_MAP_43); break;
			default: return 0;
		}

		return LotNo == 0 ? 2 : LotNo - 1;
	}

	/** Map change event(Fiber) */
	protected void FibeChangeMapEvent()
	{
		OnChangeMap(TravelMapNo / 100, TravelMapNo % 100);
	}

	/**
	 * In-facility destination selection
	 *
	 * @param MapID  Current map number
	 * @param IDs    Destination map number list
	 * @param Types  Exclamation mark list
	 */
	int SelectRoom(
		const int MapID, const TArray<int>& IDs, TArray<EMappingEventType>& Types
	) {
		// Get map name
		TArray<FText> Texts;
		Texts.Reserve(IDs.Num());
		for(const auto ID : IDs)
		{
			auto Info = MIADatabase::GetMIAMapInfomation(ID / 100, ID % 100);
			Texts.Add(Info.Name);
		}

		// Menu control ON
		PC.bCanOpenMenu = true;

		// Open choices
		PC.OpenSelectMapMenu(
			Texts,
			MIADatabase::GetMIAMapInfomation(MapID / 100, MapID % 100).Name,
			Types,
			IDs
		);
		while(PC.IsChgMapMenuBusy()) pause();

		// Menu control OFF
		PC.bCanOpenMenu = false;

		// Selection result
		return PC.GetChgMapMenuResult();
	}

	/**
	 * Abyss time settings and weather reset(sync)
	 *
	 * @param Hour    hour(0~23)
	 * @param Minute  minute(0~59)
	 */
	void SetAbyssTimeAndReset(const int Hour, const int Minute)
	{
		auto Player = GetPlayer();
		bool bIsDisabled = Player.bIsDisabled;
		if(bIsDisabled) Player.SetDisable(false);

        auto OldAbyssTimeTick = GI.bAbyssTimeTick;
		GI.bAbyssTimeTick = true;
		GI.SetAbyssTime(Hour, Minute);
		pause();
		GI.bResetWeather = true;
		pause();
		pause();

		if(EventCtrl != nullptr)
		{
			for(auto& it : EventCtrl.EventActors)
			{
				EventCtrl.InitCharaLight(it.Value);
			}
		}

		if(bIsDisabled) Player.SetDisable(true);
		GI.bAbyssTimeTick = OldAbyssTimeTick;
	}

	/**
	 * Whether the map travel point is valid
	 *
	 * @param MapNo     Move destination map number
	 * @param MapPoint  Move destination map point
	 *
	 * @return  trueValid if true
	 */
	UFUNCTION(BlueprintOverride)
	bool IsMapPointActive( const int MapNo = 0, const int MapPoint = 0 )
	{
		if(EventScript == nullptr) return true;

		return EventScript.IsMapPointActive(MapNo, MapPoint);
	}

	//-------------------------------------------------------------------------
	//	Camera process
	//-------------------------------------------------------------------------
	/** Get the preset camera on the level */
	void FindPresetCamera()
	{
		TArray<AActor> CameraActors;
		Gameplay::GetAllActorsOfClass(
			AASEventPresetCamera::StaticClass(), CameraActors
		);

		for(auto it : CameraActors)
		{
			auto Camera = Cast<AASEventPresetCamera>(it);
			PresetCamera.Add(Camera.Index, Camera);
		}
	}

	/**
	 * Activate preset camera
	 *
	 * @param bFadeIn  trueIf so, fade in
	 * @param blend    Camera blend time
	 * @param Camera   Camera to activate(When omitted, the active camera)
	 */
	void ActivatePresetCamera(
		const bool  bFadeIn = true,
		const float blend = 0.f,
		AASEventPresetCamera InCamera = nullptr
	) {
		// Hide the player and supporter
		ShowParty(false);
		// for conversationActorHide
		HideAllTalkActor();

		// Switch camera
		if(InCamera == nullptr)
		{
			AASEventPresetCamera Camera = GetActiveCamera();
			PC.SetViewTargetWithBlend(Camera, blend);
			SelectCameraNo = -1;
		}
		else
		{
			PC.SetViewTargetWithBlend(InCamera, blend);
			SelectCameraNo = InCamera.Index;
		}

		// Reset character brightness
		if(UCelSceneActor != nullptr) UCelSceneActor.ResetFade();

		// If fading in
		if(bFadeIn) FadeIn();
	}

	/**
	 * Get the selected camera
	 *
	 * @return camera
	 */
	AASEventPresetCamera GetActiveCamera()
	{
		AASEventPresetCamera Camera;
		PresetCamera.Find(SelectCameraNo, Camera);

		return Camera;
	}

	UFUNCTION(BlueprintOverride)
	FName DebugCameraAdjustment(
		const FVector Loc,
		const FRotator Rot,
		const int CamNo,
		FVector& NewLoc,
		FRotator& NewRot,
		int& DefCamNo
	) {
		if(UMIAGameInstance::GetGameInstance() == nullptr) return n"";

		auto Target = FindTargetPoint(SelectCameraPosTag);
		if(Target == nullptr || EventCtrl == nullptr) return n"";

		AASEventPresetCamera Camera;
		PresetCamera.Find(CamNo == -1 ? SelectCameraNo : CamNo, Camera);
		PC.SetViewTargetWithBlend(Camera, 0.f);

		auto CamRot = Target.GetActorRotation() + Rot;

		NewLoc = Target.GetActorLocation() + CamRot.RotateVector(Loc);
		NewRot = CamRot;
		DefCamNo = SelectCameraNo;
/*
		Camera.SetLocationAndRotation(
			NewLoc,
			NewRot + FRotator(0.f, 180.f, 0.f)
		);
*/
		// Actorof update
		for(auto& it : EventCtrl.EventActors)
		{
			auto Actor = it.Value;

			Actor.SetPos(Actor.TargetPosX, Actor.bIsFront);
		}

		return SelectCameraPosTag;
	}

	//-------------------------------------------------------------------------
	//	Vibration
	//-------------------------------------------------------------------------
	/**
	 * Start vibration
	 *
	 * @param Kind  Vibration type
	 */
	void PlayForceFeedback(EEventForceFeedback Kind)
	{
		// If something is vibrating, stop it
		if(LastForceFeedback != EEventForceFeedback::None)
		{
			StopForceFeedback(LastForceFeedback);
		}

		// During event skip
		if(EventCtrl != nullptr && EventCtrl.bIsSkip) return;

		LastForceFeedback = Kind;
		PC.ClientPlayForceFeedback(GI.FFBEs[int(Kind)], n"FFBE_Event", false, false, false);
	}

	/**
	 * Stop vibration
	 *
	 * @param Kind  Vibration type
	 */
	void StopForceFeedback(EEventForceFeedback Kind = EEventForceFeedback::None)
	{
		EEventForceFeedback _Kind = Kind;
		if(Kind == EEventForceFeedback::None)
		{
			if(LastForceFeedback == EEventForceFeedback::None) return;
			_Kind = LastForceFeedback;
		}

		PC.ClientStopForceFeedback(GI.FFBEs[int(_Kind)], n"FFBE_Event");
		LastForceFeedback = EEventForceFeedback::None;
	}

	//-------------------------------------------------------------------------
	//	sound
	//-------------------------------------------------------------------------
	/**
	 * BGMplay(For walking around)
	 *
	 * @param BgmNo   BGMnumber
	 * @param Volume  Volume(0.f~1.f)
	 * @param Fade    Fade in(0.f~)
	 *
	 * @return  BGMHandle
	 */
	int PlayGameBgm(const int BgmNo, const float Volume = 1.f, const float Fade = 0.f)
	{
		if(BgmNo == -1)
		{
			StopGameBgm();
			return -1;
		}

//		PrintLog(FString::Printf("PlayGameBgm No:%d, Vol:%f Fade:%f", BgmNo, Volume, Fade));

		if(CheckBgm(BgmNo, Volume))
		{
			SetGameBgmInfo(BgmNo, Volume);
			return GI.PlayBgmHandle;
		}

		ULibSound::PlayBgm(BgmNo, Volume * CurseVolume, Fade);
		SetGameBgmInfo(BgmNo, Volume);

		return GI.PlayBgmHandle;
	}

	/** For walking aroundBGMReplay */
	int PlayGameBgm()
	{
		return PlayGameBgm(GameBgmNo, GameBgmVol);
	}

	/** Of the sequenceBGMCarryover */
	int ReplayGameBgm(const int BgmNo, const float Volume = 1.f)
	{
		SetGameBgmInfo(GI.PlayBgmNo, GI.PlayBgmVolume);
		return PlayGameBgm(BgmNo, Volume);
	}

	/**
	 * BGMstop(For walking around)
	 */
	void StopGameBgm(const float Fade = 0.5f)
	{
//		PrintLog(FString::Printf("StopGameBgm Fade:%f", Fade));

		if(GI.PlayBgmHandle != -1) ULibSound::StopBgm(Fade, GI.PlayBgmHandle);

		SetGameBgmInfo(-1, 1.f);
	}

	/**
	 * BGMUpdate settings
	 *
	 * @param BgmNo		 BGMnumber
	 * @param Volume	 Volume(0.f~1.f)
	 */
	void SetGameBgmInfo(const int BgmNo, const float Volume = 1.f)
	{
		GameBgmNo  = EventBgmNo  = BgmNo;
		GameBgmVol = EventBgmVol = Volume;
		SetEvVal(EEventValue::BGM_NO , GameBgmNo);
		SetEvVal(EEventValue::BGM_VOL, int(GameBgmVol * 100));
	}

	/**
	 * BGMplay(for event)
	 *
	 * @param BgmNo		 BGMnumber
	 * @param Volume	 Volume(0.f~1.f)
	 * @param Fade		 Fade in(0.f~)
	 * @param bCantSkip	 trueIf so, play even while skipping
	 *
	 * @return  BGMHandle
	 */
	int PlayBgm(
		const int BgmNo,
		const float Volume = 0.3f,
		const float Fade = 0.f,
		const bool bCantSkip = false
	) {
		EventBgmNo  = BgmNo;
		EventBgmVol = Volume;

		// Skipping
		if(!bCantSkip && EventCtrl != nullptr && EventCtrl.bIsSkip) return GI.PlayBgmHandle;

//		PrintLog(FString::Printf("PlayBgm No:%d, Vol:%f Fade:%f", BgmNo, Volume, Fade));

		if(CheckBgm(BgmNo, Volume)) return GI.PlayBgmHandle;

		ULibSound::PlayBgm(BgmNo, Volume, Fade);
		return GI.PlayBgmHandle;
	}

	/**
	 * BGMstop(for event)
	 */
	void StopBgm(const float Fade = 0.5f)
	{
		EventBgmNo  = -1;
		EventBgmVol = 1.f;

//		PrintLog(FString::Printf("StopBgm Fade:%f", Fade));

		if(GI.PlayBgmHandle != -1) ULibSound::StopBgm(Fade, GI.PlayBgmHandle);
	}

	/**
	 * sameBGMCheck if playing
	 *
	 * @param BgmNo   BGMnumber
	 * @param Volume  Volume(0.f~1.f)
	 *
	 * @return  trueIf so, sameBGM
	 */
	private bool CheckBgm(const int BgmNo, const float Volume)
	{
		// sameBGMIn the case of
		if(BgmNo > 0 && GI.PlayBgmHandle != -1 && GI.PlayBgmNo == BgmNo)
		{
			// If the volume differs
			if(UUSoundObject::GetMusicVolume(GI.PlayBgmHandle) != Volume * CurseVolume)
			{
				UUSoundObject::SetMusicVolume(GI.PlayBgmHandle, Volume * CurseVolume);
				GI.PlayBgmVolume = Volume;
			}
			return true;
		}
		return false;
	}

	/**
	 * SEof play
	 *
	 * @param SeNo  SEnumber(A_AdvCue)
	 *
	 * @return  Used for playbackAudioComponent
	 */
	UAudioComponent PlaySe(const int SeNo, const float Volume = 1.f)
	{
		if(EventCtrl != nullptr && EventCtrl.bIsSkip) return nullptr;

		return UMIASingletonObject::GetInstance().PlayAdvSe(SeNo, Volume);
	}

	//-------------------------------------------------------------------------
	//	Conversation window
	//-------------------------------------------------------------------------
	/**
	 * Display message(sync)
	 *
	 * @param id        message number
	 * @param bIsFast   trueif so, instant draw
	 * @param bLipSync  Whether to lip sync
	 * @param TalkerID  Speaker characterID(0thenDTbased on)
	 */
	void Msg(
		const int id,
		const bool bIsFast = false,
		const bool bLipSync = true,
		const int TalkerID = 0
	) {
		Msg(id, MIADatabase::GetEventMessage(id), bIsFast, bLipSync, TalkerID);
	}

	/**
	 * Display message(sync)
	 *
	 * @param id        message number
	 * @param MsgInfo   Message info
	 * @param bIsFast   trueif so, instant draw
	 * @param bLipSync  Whether to lip sync
	 * @param TalkerID  Speaker characterID(0thenDTbased on)
	 * @param LogParam  Backlog parameter 
	 */
	void Msg(
		const int id,
		const FMIAEventMessage MsgInfo,
		const bool bIsFast  = false,
		const bool bLipSync = true,
		const int TalkerID = 0,
		const int LogParam = -1
	) {
		if(!bOpendMessage)
		{
			// HelpIN
			if(!bIsFast) Widget.EventHelpIn();
		}
		Widget.ClearMessage(true);

		// Message drawing
		auto CharaID = MsgInfo.CharaID;
		if(CharaID <= 189) CharaID -= MsgInfo.CharaID % 10;
		LastTalker  = MIADatabase::GetMIACharacterName(CharaID);
		LastMessage = GI.FTextReplacePlayerName(MsgInfo.Message); 

		if(MsgInfo.Talker.ToString() != "") LastTalker = MsgInfo.Talker;

		if(!EventCtrl.bIsSkip)
		{
			Widget.OpenMessage(
				LastTalker,
				LastMessage,
				bIsFast || EventCtrl.bIsForward || EventCtrl.bIsSkip ? 2 : 0
			);
			if(!bOpendMessage) Wait(0.5f);
		}
		bOpendMessage = true;

		// Voice playback
		UASEventActorBase TalkActor = nullptr;
		int VoiceNo = MsgInfo.Voice;
		int CharaNo = TalkerID == 0 ? MsgInfo.CharaID : TalkerID;
		if(true
			&& !bIsFast
			&& !EventCtrl.bIsForward
			&& !EventCtrl.bIsSkip
			&& GI.VoiceVolume > 0.f
		) {
			TalkActor = GetTalkActor(
				// Speaker overwrite?
				CharaNo,
				VoiceNo,
				bLipSync
			);
			if(TalkActor != nullptr) TalkActor.PlayVoice(MsgInfo.Voice);
		}

		// Backlog settings
		GI.AddBackLog(id, LogParam);

		if(bIsFast || EventCtrl.bIsSkip) return;

		// Wait for key
		MsgKeyWait(TalkActor);

		if(TalkActor != nullptr) TalkActor.StopVoice();
	}

	/**
	 * Show shop message
	 *
	 * @param CharaID   characterID
	 * @param Message   Dialogue
	 * @param Voice     Voice number
	 * @param bKeyWait  whether to wait for key
	 *
	 * @return  Actor that played the voice
	 */
	UASEventActorBase ShopMsg(
		const int   CharaID,
		const FText Message,
		const int   Voice = 0,
		const bool  bKeyWait = false
	) {
		bOpendMessage = true;
		Widget.ClearMessage(true);

		// Voice playback
		UASEventActorBase TalkActor = nullptr;
		if(GI.VoiceVolume > 0.f && Voice > 0)
		{
			TalkActor = GetTalkActor(CharaID, Voice, true);
			if(TalkActor != nullptr) TalkActor.PlayVoice(Voice);
		}

		// Message drawing
		Widget.OpenMessage(
			MIADatabase::GetMIACharacterName(CharaID), Message, 2
		);

		// Wait for key
		if(bKeyWait)
		{
			// Show key-wait icon
			Widget.SetKeyIcon(EKeyIconKind::KIK_KeyWait);
			Widget.ShowPushIcon(true);

			while(true)
			{
				pause();
				if(IsRegdButtonPressed(EKeyStateAssign::PAD_OK)) break;
			}

			// Clear key-wait icon
			Widget.ShowPushIcon(false);
		}

		return TalkActor;
	}

	/**
	 * Open the message window
	 *
	 * @param bIsFast   trueif so, instant draw
	 */
	void MsgOpen(
		const bool bIsFast = false
	) {
		if(!bOpendMessage)
		{
			// HelpIN
			if(!bIsFast) Widget.EventHelpIn();
		}
		Widget.ClearMessage(true);

		if(!EventCtrl.bIsSkip)
		{
			Widget.OpenMessage(
				FText::FromString(""),
				FText::FromString(""),
				2
			);
			if(!bOpendMessage) wait(30);
			while(Widget.IsMessageBusy()) pause();
		}
		bOpendMessage = true;
	}

	/**
	 * Close the message window
	 *
	 * @param bIsWait  trueIf so, wait for close
	 */
	void MsgClose(bool bIsWait = false)
	{
		if(!bOpendMessage) return;
		bOpendMessage = false;

		// HelpOUT
		Widget.EventHelpOut();
		Widget.CloseMessage();

		if(bIsWait)
		{
			while(Widget.IsMessageBusy()) pause();
		}
	}

	/** Message window'sUIClose(For shop) */
	void MsgCloseUI()
	{
		// Clear key-wait icon
		Widget.ShowPushIcon(false);
		// HelpOUT
		Widget.EventHelpOut();
	}

	/** Hide the message window */
	void MsgHide()
	{
		if(!bOpendMessage) return;
		bOpendMessage = false;

		Widget.HideMessageWindow();
	}

	/**
	 * choice(sync)
	 *
	 * @param Texts    Choice list
	 * @param Focus    Initial cursor position
	 * @param bCancel  trueIf so, can cancel
	 *
	 * @return  Selected choice number
	 */
	int Choice(
		const TArray<FText> Texts, const int Focus = -1, const bool bCancel = false
	) {
		int Csr = 0;

		// cancel skip
		if(EventCtrl.bIsSkip)
		{
			if(!bOpendMessage)
			{
				bOpendMessage = true;
				// HelpIN
				Widget.EventHelpIn();
			}
			Widget.ClearMessage(true);
			Widget.OpenMessage(LastTalker, LastMessage, 2);

			// cancel skip
			EventCtrl.CancelEventSkip();
		}

		// Open choices
		PlaySystemSe(4);
		Widget.OpenSelect(Texts, Focus != -1 ? Focus : 0);

		// Initial cursor position settings
		if(Focus != -1)
		{
//			Widget.SetSelectFocus(Focus);
			Csr = Focus;
		}

		// Wait for open
		while(Widget.IsSelectBusy()) pause();

		// Choice selection
		while(true)
		{
			if(IsRegdButtonPressed(EKeyStateAssign::PAD_OK))
			{
				PlaySystemSe(0);
				Widget.AnimeSelectDecide(Csr);
				break;
			}
			else if(bCancel && IsRegdButtonPressed(EKeyStateAssign::PAD_CANCEL))
			{
				Csr = -1;
				break;
			}
			else if(PC.IsButtonRepeated(EKeyStateAssign::PAD_LU))
			{
				PlaySystemSe(2);
				if(Csr == 0) Csr = Texts.Num();
				-- Csr;
				Widget.SetSelectFocus(Csr);
			}
			else if(PC.IsButtonRepeated(EKeyStateAssign::PAD_LD))
			{
				PlaySystemSe(2);
				++ Csr;
				if(Csr == Texts.Num()) Csr = 0;
				Widget.SetSelectFocus(Csr);
			}
			// Backlog
			else if(IsRegdButtonPressed(EKeyStateAssign::PAD_L2))
			{
				UUSoundObject::PauseOutput(0x0a);
				Widget.CallBacklog();
				while(Widget.IsScreenBusy()) pause();
				UUSoundObject::RestartOutput(0x0a);
			}
			pause();
		}
		if(Csr != -1) while(Widget.IsSelectBusy()) pause();

		// Close selection
		PlaySystemSe(5);
		Widget.CloseSelect();
		while(Widget.IsSelectBusy()) pause();
		Wait(0.25f);

		return Csr;
	}

	/**
	 * Yes/NoWindow(sync)
	 *
	 * @param Message  message
	 * @param bCancel  trueIf so, can cancel
	 * @param Cursor   Initial cursor position
	 * @param bShowBG  trueIf so, show the fade plate
	 *
	 * @return  treuthenYes
	 */
	bool YesNo(
		const FText Message,
		const bool bCancel = true,
		const EYesNoWinCursor Cursor = EYesNoWinCursor::YNC_Yes,
		const bool bShowBG = false
	) {
		Widget.YesNoWindow(Message, bCancel, bShowBG, Cursor);

		while(Widget.IsScreenBusy()) pause();

		return Widget.GetYesNoResult();
	}

	/**
	 * Line message(sync)
	 *
	 * @param Message  message
	 */
	void LineMessage(const FText Message)
	{
		Widget.LineMessage(Message);
	}

	/**
	 * Display caption
	 *
	 * @param Picture  Event picture class
	 * @param id       message number
	 */
	void Telop(UASEventPicture Picture, const int id)
	{
		// HelpIN
		if(!bOpendMessage) Widget.EventHelpIn();

		Picture.PlayAnim(id);
		Picture.In();
		if(!EventCtrl.bIsSkip && !EventCtrl.bIsForward) Picture.WaitAnime();

		// Voice playback
		auto MsgInfo = MIADatabase::GetEventMessage(id);
		if(!EventCtrl.bIsSkip && !EventCtrl.bIsForward) VoicePlaybackActor.PlayVoice(MsgInfo.Voice);

		// Backlog settings
		GI.AddBackLog(id, -1);

		// Wait for key
		if(!EventCtrl.bIsSkip) MsgKeyWait(VoicePlaybackActor);
		VoicePlaybackActor.StopVoice();

		Picture.Out();
		if(!EventCtrl.bIsSkip && !EventCtrl.bIsForward) Picture.WaitAnime();
	}

	/** Key wait while a message is displayed */
	private void MsgKeyWait(UASEventActorBase TalkActor)
	{
		// Wait for key
		bool  bIsWaiting = false;
		float DelayTime  = 0.f;
		while(!bIsWaiting || DelayTime > 0.f)
		{
			pause();

			// While message is displayed
			if(Widget.IsMessageBusy())
			{
				if(false
					// Confirm button
					|| (!EventCtrl.bIsAuto && IsRegdButtonPressed(EKeyStateAssign::PAD_OK))
					// Fast-forward
					|| EventCtrl.bIsForward
				) {
					// Display message all at once
					if(Widget.IsMessageBusy()) Widget.SkipMessageFade();
				}
			}
			// Message display ended
			else
			{
				// If not auto or fast-forward, show the key-wait icon
				if(Widget.GetKeyIcon() == EKeyIconKind::KIK_Hide)
				{
					EventCtrl.bIsKeyWait = true;
				}

				// Time setting during display
				else if(!bIsWaiting && (false
					// If auto, go to wait when voice playback ends
					|| (EventCtrl.bIsAuto && (TalkActor != nullptr ? !TalkActor.IsPlayingVoice() : true))
					// If fast-forward, go to wait immediately
					|| EventCtrl.bIsForward
				)) {
					bIsWaiting = true;
					DelayTime  = (
						EventCtrl.bIsForward ? 10.f : 90.f - 30.f * GI.Option.MessageSpeed
					) / 60.f;
				}

				// Advance with the confirm button during key wait
				if(true
					&& Widget.GetKeyIcon() == EKeyIconKind::KIK_KeyWait
					&& IsRegdButtonPressed(EKeyStateAssign::PAD_OK)
				) {
					break;
				}
				// If auto or fast-forward during a key-wait, go to the next
				else if(true
					&& (EventCtrl.bIsAuto || EventCtrl.bIsForward)
					&& Widget.GetKeyIcon() == EKeyIconKind::KIK_KeyWait
				) {
					break;
				}
			}

			// Event skip check
			if(EventCtrl.CheckEventSkip()) return;
			// Backlog
			else if(IsRegdButtonPressed(EKeyStateAssign::PAD_L2))
			{
				if(!PC.bOpenedSystemMenu)
				{
					UUSoundObject::PauseOutput(0x0a);
					Widget.CallBacklog();
					while(Widget.IsScreenBusy()) pause();
					UUSoundObject::RestartOutput(0x0a);
				}
			}
			// While displayed
			else if(bIsWaiting)
			{
				DelayTime -= Gameplay::GetWorldDeltaSeconds();

				// Auto or fast-forward was canceled
				if(!EventCtrl.bIsAuto && !EventCtrl.bIsForward)
				{
					bIsWaiting = false;
				}
			}
		}

		// Clear key-wait icon
		EventCtrl.bIsKeyWait = false;
	}

	/**
	 * Emit voiceActorget
	 *
	 * @param CharaID   characterID
	 * @param VoiceNo   Voice number
	 * @param bLipSync  Whether to lip sync
	 *
	 * @return  Emit voiceActor
	 */
	protected UASEventActorBase GetTalkActor(
		const int CharaID, const int VoiceNo, const bool bLipSync
	) {
		if(VoiceNo == 0 || CharaID == -2) return nullptr;

		UASEventActorBase TalkActor;
		UASEventActor	  EventActor;

		if(true
			// Has an entity
			&& EventCtrl.EventActors.Find(CharaID, EventActor)
			// Is displayed
			&& !EventActor.Actor.bHidden
			// Do lip sync
			&& bLipSync
		) {
			TalkActor = EventActor;
		}
		// Has no entity
		else
		{
			TalkActor = VoicePlaybackActor;
		}

		return TalkActor;
	}

	//-------------------------------------------------------------------------
	//	Fade
	//-------------------------------------------------------------------------
	/**
	 * Wait
	 *
	 * @param delay  Wait value
	 */
	void Wait(const float delay, bool bCanSkip = true)
	{
		double t = delay;

		while(t >= 0.0)
		{
			if(EventCtrl != nullptr && bCanSkip && (false
				// During event skip
				|| EventCtrl.bIsSkip
				// Event skip check
				|| EventCtrl.CheckEventSkip()
			)) break;

			t -= UASFiber::_tpf;
			if(EventCtrl != nullptr && EventCtrl.bIsForward) t -= UASFiber::_tpf;
			pause();
		}
	}

	/**
	 * Black fade out(sync)
	 *
	 * @param speed  Fade speed(sec)
	 */
	void BlackFadeOut(const float delay = 0.5f)
	{
		if(true
			// Not during event skip
			&& (EventCtrl == nullptr || !EventCtrl.bIsSkip)
			// Not already faded out
			&& !ULibFade::IsFadeOut()
		) {
			ULibFade::SetBlackOut(GetSpeed(delay));
			WaitFade();
		}

		if(bOpendMessage) Widget.ClearMessage(true);
	}

	/**
	 * White fade out(sync)
	 *
	 * @param speed  Fade speed(sec)
	 */
	void WhiteFadeOut(const float delay = 0.5f)
	{
		// During event skip
		if(EventCtrl != nullptr && EventCtrl.bIsSkip) return;

		if(ULibFade::IsFadeOut()) return;

		ULibFade::SetWhiteOut(GetSpeed(delay));
		WaitFade();

		if(bOpendMessage) Widget.ClearMessage(true);
	}

	/**
	 * Fade in(sync)
	 *
	 * @param speed  Fade speed(sec)
	 */
	void FadeIn(const float delay = 0.5f)
	{
		// During event skip
		if(EventCtrl != nullptr && EventCtrl.bIsSkip) return;

		if(ULibFade::IsFadeOut())
		{
			ULibFade::SetFadeIn(GetSpeed(delay));
			WaitFade();
		}
	}

	/**
	 * Elapsed time(sync)
	 *
	 * @param delay  Wait value
	 */
	void TimeElapsed(const float delay = 1.f)
	{
		if(!ULibFade::IsFadeOut()) BlackFadeOut();
		Wait(delay);
		FadeIn();
	}

	/** Wait for fade(sync) */
	protected void WaitFade()
	{
		while(!ULibFade::IsFaded())
		{
			if(EventCtrl != nullptr && (false
				// During event skip
				|| EventCtrl.bIsSkip
				// Event skip check
				|| EventCtrl.CheckEventSkip()
			)) break;

			pause();
		}
	}

	/**
	 * Fast-forward speed calculation
	 *
	 * @param delay  Original wait value
	 *
	 * @return  Wait value after calculation
	 */
	protected float GetSpeed(const float delay) const
	{
		if(EventCtrl == nullptr || !EventCtrl.bIsForward) return delay;

		return delay / 2.f;
	}

	//-------------------------------------------------------------------------
	//	Player and supporter
	//-------------------------------------------------------------------------
	/**
	 * Add a supporter during an event(sync)
	 *
	 * @param ID1  supporter1
	 * @param ID2  supporter2
	 * @param ID3  supporter3
	 */
	void AddEventSupporter(
		const int ID1, const int ID2 = 0, const int ID3 = 0
	) {
		TArray<UASPreloadActor> Supporters;
		TArray<FSoftObjectPath> Requests;

		if(ID1 != -1) SetEvVal(EEventValue::EVENT_SUPPORTER_1, ID1);
		if(ID2 != -1) SetEvVal(EEventValue::EVENT_SUPPORTER_2, ID2);
		if(ID3 != -1) SetEvVal(EEventValue::EVENT_SUPPORTER_3, ID3);

		for(int i = 0 ; i < 3 ; ++ i)
		{
			const int SupporterID = i == 0 ? ID1 : i == 1 ? ID2 : ID3;
			if(SupporterID <= 0) continue;

			// Register the supporter in the system
			GI.SetSpecificIndexSupporter(i, SupporterID);
			if(PlayMapNo >= 60) continue;

			// Prepare supporter loading
			auto Actor = PreloadSupporter(i);
			if(Actor == nullptr) continue;

			Supporters.Add(Actor);
			Requests.Add(FSoftObjectPath(FName(Actor.AssetName)));
		}

		// supporter appears
		if(Requests.Num() >= 1)
		{
			bLoaded = false;
			RequestAsyncLoad(Requests, this, n"LoadedSupporter");
			while(!bLoaded) pause();

			for(auto& Actor : Supporters) { Actor.Spawn(); }
		}
	}

	/** Delete supporters added during an event */
	void DelEventSupporter()
	{
		for(int i = 0 ; i < 3 ; ++ i)
		{
			auto FlagNo = EEventValue(int(EEventValue::EVENT_SUPPORTER_1) + i);

			// Supporter added in the eventIDget
			auto SupporterID = GetEvVal(FlagNo);
			if(SupporterID == 0) continue;

			// Get slot
			auto Index = GI.GetSupporterIndex(SupporterID);
			if(Index == -1) continue;

			// Delete supporter
			GI.RemoveSupporter(Index);
			SetEvVal(FlagNo, 0);

			// Remove from party
			GetGameMode().DeletePartyFromID(SupporterID);

			// Delete panel
			PC.ReleaseSupporterPanel(Index);
		}
	}

	/** End of supporter loading*/
	UFUNCTION()
	protected void LoadedSupporter() { bLoaded = true; }

	/**
	 * Player and supporter display control
	 *
	 * @param Flag  trueShow if true
	 */
	void ShowParty(const bool bShow = true)
	{
		// Do not control display in the city of Orth
		if(PlayMapNo == 60) return;

		// Player and supporter display control
		TArray<AMIACharacterBase> Party;
		GetGameMode().GetParty(false, Party);
		for(auto it : Party) { it.SetDisable(!bShow); }

		// UnrelatedActorof display control
		PC.HideInSequence(!bShow);

		// Show and hide enemies
		GI.SpawnManager.HideEnemies(!bShow);
	}

	/**
	 * Player position settings(sync)
	 *
	 * @param Tag  Target point name
	 */
	void WarpPlayer(const FName& Tag, const float Yaw = 0.f)
	{
		auto Player = GetPlayer();
		auto Target = FindTargetPoint(Tag);

		if(Player != nullptr && Target != nullptr)
		{
			// PlayerStartIf not, position correction
			FVector Offset = FVector::ZeroVector;
			if(Cast<APlayerStart>(Target) == nullptr)
			{
				auto Comp = Cast<UCapsuleComponent>(Player.RootComponent);
				Offset.Z = Comp.GetScaledCapsuleHalfHeight();
			}

			FVector NewLoc = Target.GetActorLocation() + Offset;
			FHitResult HitResult;
			Player.SetActorLocationAndRotation(
				NewLoc,
				Target.GetActorRotation() + FRotator(0.f, Yaw, 0.f),
				false,
				HitResult,
				ETeleportType::TeleportPhysics
			);

			// Reset position info and avoid fall damage and Curse
			Player.ASResetLocationInfo(NewLoc);

			// Camera direction correction
			auto Camera = Player.GetController();
			Camera.SetControlRotation(Player.GetActorRotation());
			PC.SetViewTargetWithBlend(OriginalViewTarget, 0.f);

			// Of the weatherOverlapwait
			int AbyssTime = GetAbyssTime();
			SetAbyssTimeAndReset(AbyssTime / 100, AbyssTime % 100);

			// Reset character brightness
			if(UCelSceneActor != nullptr) UCelSceneActor.ResetFade();
		}
	}

	/** Waiting for player idle */
	private void WaitingForPlayerIdle()
	{
		if(bBusyCheck)
		{
			auto Player = GetPlayer();

			Player.ASSequenceStart();
			while(Player.ASIsBusy()) pause();
		}
	}

	//-------------------------------------------------------------------------
	//	event
	//-------------------------------------------------------------------------
	/**
	 * Check if it is a map transition event
	 *
	 * @param Target  Of the targetActor
	 *
	 * @return  Destination map number
	 */
	private int GetTravelNo(const AActor Actor)
	{
		const auto Helper = Cast<UMIAChangeMapHelperComponent>(
			Actor.GetComponentByClass(UMIAChangeMapHelperComponent::StaticClass())
		);
		if(Helper != nullptr)
		{
			auto Gimmick = Cast<AMIAGimmickBase>(Actor);
			Gimmick.SetBusy(false);

			// Keep the cost
			MapChangeCost = Helper.MapChangeCost;

			return Helper.NextMapNo * 100 + Helper.NextMapPoint;
		}

		// Reset cost except for movement between maps
		MapChangeCost = FMIAMapChangeCost();

		const auto TravelActor = Cast<AMIAEventTravelActor>(Actor);
		return TravelActor != nullptr
			? TravelActor.NextMapNo * 100 + TravelActor.NextMapPoint
			: 0;
	}

	/**
	 * Conversation event
	 *
	 * @param TalkTarget  Person spoken to
	 *
	 * @return  truewhen an event exists
	 */
	UFUNCTION(BlueprintOverride)
	bool TalkEvent(const AActor TalkTarget)
	{
		// no target
		if(TalkTarget == nullptr) return false;
		if(PC.bShowedMenu || PC.bOpenedSystemMenu) return false;

		// In the case of a map transition event
		TravelMapNo = GetTravelNo(TalkTarget);

		if(TravelMapNo != 0)
		{
			bIsPlayEvent = _TravelEvent();
			return bIsPlayEvent;
		}

		// In the case of a character event
		auto Target = Cast<AMIAAISupporterBase>(TalkTarget);
		if(true
			// target exists
			&& Target != nullptr
			// Facing the target's direction
			&& IsLookingAtTheTarget(Target)
		) {
			bIsPlayEvent = CharaTalkEvent(Target);
			return bIsPlayEvent;
		}

		// If it is an examinable item
		auto Talkable = Cast<AMIAEventTalkableActor>(TalkTarget);
		if(Talkable != nullptr)
		{
			bIsPlayEvent = ResearchEvent(Talkable);
			return bIsPlayEvent;
		}

		return false;
	}

	/**
	 * Orth town event
	 *
	 * @param Point  Selected base
	 * @param Floor  Layer when selecting Netherworld Gate
	 */
	UFUNCTION(BlueprintOverride)
	void OrthEvent(const int Point, const int Floor) {}

	/** Reopen Orth */
	UFUNCTION(BlueprintEvent)
	void RecallPanel() {}

	/**
	 * Shop clerk reaction event
	 *
	 * @param bIsBuy  trueIf so, buy,falseIf so, sell
	 */
	UFUNCTION(BlueprintOverride)
	void ShopReactionEvent(const bool bIsBuy, const int ItemID) {}

	/**
	 * Overlap event
	 *
	 * @param CallEvNo  Event number to call
	 *
	 * @return  trueIf so, occurs repeatedly
	 */
	UFUNCTION(BlueprintOverride)
	bool OverlapEvent(const int CallEvNo)
	{
		if(PC.bShowedMenu || PC.bOpenedSystemMenu) return true;

		if(!bEventPending && !bIsPlayEvent && EventScript != nullptr)
		{
			if(true
				&& GetPlayer().ASIsBusy()
				// Patch for glass rock
				&& CallEvNo != 301521
			) return true;

			bBusyCheck = EventScript.OverlapEvent(GetEventNo(), CallEvNo);
			return bBusyCheck;
		}
		return false;
	}

	/**
	 * Call the map transition event
	 *
	 * @return  truewhen an event exists
	 */
	bool _TravelEvent()
	{
		// Event transition event
		if(EventScript != nullptr)
		{
			const FString Overlaped = FString::Printf("Travel%04d", TravelMapNo);

			if(EventScript.TravelEvent(GetEventNo(), TravelMapNo, Overlaped)) return true;
		}

		// Map transition event
		if(TravelEvent(TravelMapNo)) return true;

		// Area moveSE
		PlaySystemSe(48);

		// map change
		auto MainFiber = UASFiber::Create(this, n"FibeChangeMapEvent");
		if(MainFiber != nullptr) Fibers.PushBack(MainFiber);

		return true;
	}

	/**
	 * Map transition event
	 *
	 * @param MapNo  Destination map number(Destination map number * 100 + Destination map point)
	 *
	 * @return  truewhen an event exists
	 */
	bool TravelEvent(const int MapNo)
	{
		return false;
	}

	/**
	 * Character conversation event
	 *
	 * @param Target  Person spoken to
	 *
	 * @return  truewhen an event exists
	 */
	bool CharaTalkEvent(const AMIAAISupporterBase Target)
	{
		// Not during an event
		auto EvNo = GetEventNo();
		if(EvNo == 0) return false;

		if(EventScript != nullptr)
		{
			return EventScript.CharaTalkEvent(EvNo, Target.CharaID);
		}
		return false;
	}

	/**
	 * Research event
	 *
	 * @param Target  Research target
	 *
	 * @return  truewhen an event exists
	 */
	bool ResearchEvent(AMIAEventTalkableActor Target)
	{
		if(EventScript != nullptr)
		{
			return EventScript.ResearchEvent(Target);
		}
		return false;
	}

	/**
	 * Event execution
	 *
	 * @param EventName  event name
	 * @param Parent     Parent of the event to call
	 *
	 * @return  truewhen an event exists
	 */
	bool OnExecEvent(const FName EventName, UObject Parent = nullptr)
	{
		auto MainFiber = UASFiber::Create(
			Parent != nullptr ? Parent : this, EventName
		);
		if(MainFiber != nullptr)
		{
			Fibers.PushBack(MainFiber);
			return true;
		}
		return false;
	}

	/**
	 * Mining event
	 *
	 * @param Actor   Mining point'sActor
	 * @param ItemId  Item number
	 *
	 * @return  truewhen an event exists
	 */
	UFUNCTION(BlueprintOverride)
	bool MiningEvent(const AActor Actor, const int32 ItemId)
	{
		if(EventScript != nullptr)
		{
			bIsPlayEvent = EventScript.OnMiningEvent(GetEventNo(), ItemId, Actor);
			return bIsPlayEvent;
		}
		return false;
	}

	/**
	 * Special event
	 *
	 * @param EventType  Event type
	 * @param ID         Some kind ofID
	 *
	 * @return  truewhen an event exists
	 */
	UFUNCTION(BlueprintOverride)
	bool ExtraEvent(const EExEventType EventType, const int ID)
	{
		// Cave Raider Guild quest clear
		if(EventType == EExEventType::QUEST_CLEAR)
		{
			// Count up the number of cleared quests
			CountupQuestCleared();
			EventScript.EventStatus.EventCleared();
			return false;
		}

		if(!bIsPlayEvent && EventScript != nullptr)
		{
			bIsPlayEvent = EventScript.OnExtraEvent(GetEventNo(), EventType, ID);
			return bIsPlayEvent;
		}
		return false;
	}

	/**
	 * Event start
	 *
	 * @param bFadeOut		  trueIf so, fade out
	 * @param bIsSystem		  trueIf so, not an event
	 * @param bSkipBusyCheck  trueif so, the player'sBusydo not check
	 * @param bSkipMute		  truethenBGM, environmentSEdo not lower the volume of
	 * @param EnvVolume		  EnvironmentSEof volume
	 *
	 * @return  Event controller
	 *
	 * @note Because supporter selection etc. enters a gimmick interaction
	 *		 bSkipBusyCheckobjecttrueMake into
	 */
	UASEventController OnBeginEvent(
		const bool bFadeOut = true,
		const bool bIsSystem = false,
		const bool bSkipBusyCheck = false,
		const bool bSkipMute = false,
		const float EnvVolume = 0.3f
	) {
		auto Player = GetPlayer();

		// Is dead
		while(Player != nullptr && Player.GetIsDead()) pause();

		if(EventCtrl != nullptr)
		{
			PrintLog("Multiple calls OnBeginEvent(" + EventCtrl.bIsSystem + " => " + bIsSystem + ")");
			EventCtrl.bIsSystem = bIsSystem;
			return EventCtrl;
		}

		while(bPlayedTutorial && !bIsSystem) pause();

		// System menu or pause menu is open
		// During Mail Balloon use
		bEventPending = true;
		while(PC.bOpenedSystemMenu || PC.bShowedMenu) pause();
		bIsPlayEvent = true;
		WaitBulletinShip();
		bEventPending = false;

		// Mute notification sound effects
		UMIASingletonObject::GetInstance().bSoundfxMuted = true;

		GetGameMode().StopPartyVoice();

		// Get the event widget again
		Widget = PC.EventPartsWidget;

		SelectCameraNo = -1;

		// Dump event state
		if(EventScript != nullptr) EventScript.EventStatus.DebugDump("BeginEvent");

		// Disable player control
		Player.DisableInput(PC);
		Player.ASSequenceStart();

		// Waiting for player idle
		if(!bSkipBusyCheck) WaitingForPlayerIdle();

		// Abyss time Tick OFF
		GI.bAbyssTimeTick = false;

		// Menu control OFF
		PC.bCanOpenMenu = false;

		if(!bSkipMute)
		{
			// BGMlower the volume of
			CheckBgm(GameBgmNo, 0.3f);
			// EnvironmentSElower the volume of
			UMIASingletonObject::GetInstance().SetEnvMuteVolume(EnvVolume);
			NowEnvVolume = EnvVolume;
		}

		// UIOut
		PC.HideHUD(!ULibFade::IsFadeOut());

		// If fading out
		if(bFadeOut)
		{
			BlackFadeOut();

			// Show black bar
			if(!bIsSystem) Widget.EventBeltIn();
		}

		// for conversationActorof display state save
		StoreTalkActorShowFlag();

		// Create event controller
		EventCtrl = Cast<UASEventController>(NewObject(
			GetWorld(), UASEventController::StaticClass()
		));
		EventCtrl.Setup(this, bIsSystem);

		/** Wait for auto-save to end */
		while(bIsAutoSaving) pause();

		return EventCtrl;
	}

	/**
	 * Auto-save and end the event
	 */
	void OnSaveAndEndEvent(const bool bIsFade = true)
	{
		OnEndEvent(bIsFade, false, true);
	}

	/**
	 * Event end
	 *
	 * @param bIsFade		  trueif so, fade out and fade in
	 * @param bNextEvent	  trueIf so, there is a following event
	 * @param bAutoSave		  trueIf so, autosave
	 * @param bSkipShowParty  truethen ShowParty, HideAllTalkActor skip the process of
	 */
	void OnEndEvent(
		const bool bIsFade		  = true,
		const bool bNextEvent	  = false,
		const bool bAutoSave	  = false,
		const bool bSkipShowParty = false
	) {
		// Close the message window
		MsgClose();
		// Clear the backlog
		Widget.ClearBacklog();

		// played by the eventBGMwhether to stop
		if(GameBgmNo != GI.PlayBgmNo) StopBgm();

		// Hide black bar
		if(EventCtrl != nullptr && !EventCtrl.bIsSystem) Widget.EventBeltOut();

		if(bIsFade) BlackFadeOut();

		// Delete what was spawned for the event
		if(EventCtrl != nullptr)
		{
			EventCtrl.Destroy();
			EventCtrl = nullptr;
		}

		// Restore camera
		PC.SetViewTargetWithBlend(OriginalViewTarget, 0.f);

		if(bNextEvent) return;

		if(!bSkipShowParty)
		{
			// Show the player and supporter
			ShowParty(true);
			// for conversationActorshow
			HideAllTalkActor(false);
		}

		// UIIn
		PC.ShowHUD();
		// Abyss time Tick ON
		GI.bAbyssTimeTick = true;

		// BGMRestore
		PlayGameBgm(GameBgmNo, GameBgmVol);
		// EnvironmentSEVolume restore of
		UMIASingletonObject::GetInstance().SetEnvMuteVolume(1.f);
		NowEnvVolume = 1.f;

		if(bAutoSave) AutoSave();

		// Fade in
		if(bIsFade || ULibFade::IsFaded())
		{
			ULibFade::SetFadeIn(0.5f);
		}

		/** Wait for auto-save to end */
		while(bIsAutoSaving) pause();

		// Enable player control
		auto Player = GetPlayer();
		Player.EnableInput(PC);
		Player.ASSequenceEnd();

		// Menu control ON
		PC.bCanOpenMenu = true;

		// Event end Delegate Call[OneShot]
		PC.OnEndedASEvent.Broadcast();
		PC.OnEndedASEvent.Clear();

		// Dump event state
		if(EventScript != nullptr) EventScript.EventStatus.DebugDump("EndEvent");

		// Event end
		bIsPlayEvent = bBusyCheck = false;
		// Unmute notification sound effects
		UMIASingletonObject::GetInstance().bSoundfxMuted = false;
	}

	/**
	 * Start tutorial event
	 *
	 * @return  Event controller
	 */
	UASEventController OnBeginEventTutorial()
	{
		auto Player = GetPlayer();

		if(EventCtrl != nullptr)
		{
			PrintLog("Multiple calls OnBeginEvent(" + EventCtrl.bIsSystem + " => " + true + ")");
			EventCtrl.bIsSystem = true;
			return EventCtrl;
		}

		// Get the event widget again
		Widget = PC.EventPartsWidget;

		// Disable player control
		Player.DisableInput(PC);

		// Menu control OFF
		PC.bCanOpenMenu = false;

		// Create event controller
		EventCtrl = Cast<UASEventController>(NewObject(
			GetWorld(), UASEventController::StaticClass()
		));
		EventCtrl.Setup(this, true);

		/** Wait for auto-save to end */
		while(bIsAutoSaving) pause();

		return EventCtrl;
	}

	/**
	 * Start tutorial event
	 *
	 * @return  Event controller
	 */
	void OnEndEventTutorial()
	{
		// Delete what was spawned for the event
		if(EventCtrl != nullptr)
		{
			EventCtrl.Destroy();
			EventCtrl = nullptr;
		}

		// Enable player control
		auto Player = GetPlayer();
		Player.EnableInput(PC);

		// Menu control ON
		PC.bCanOpenMenu = true;
	}

	/**
	 * Whether the target is in front
	 *
	 * @param TargetActor  Target
	 * @param threashold   Allowable angle(Dot product)
	 *
	 * @return  trueIf so, the target is in front
	 */
	protected bool IsLookingAtTheTarget(
		const AActor TargetActor,
		const float threashold = 0.2617f
	) const {
		APawn playerPawn = Gameplay::GetPlayerPawn(0);
		FVector v = TargetActor.ActorLocation - playerPawn.ActorLocation;
		v.Normalize(0.00001f);
		float dp = playerPawn.GetActorForwardVector().DotProduct(v);
		if(dp > threashold) return true;
		return false;
	}

	/**
	 * for conversationActorof display state save
	 */
	void StoreTalkActorShowFlag()
	{
		for(auto& Actor : PreloadActors)
		{
			if(Actor.Type == EASPleloadTypeEnum::TALK_ACTOR)
			{
				Actor.bHideOld = Actor.IsHide();
			}
		}
	}

	/**
	 * for conversationActorof display control
	 *
	 * @param bHide  trueif so, hide
	 */
	UFUNCTION(BlueprintOverride)
	void HideAllTalkActor(const bool bHide = true)
	{
		// hide
		if(bHide)
		{
			for(auto& Actor : PreloadActors)
			{
				if(Actor.Type == EASPleloadTypeEnum::TALK_ACTOR)
				{
					Actor.Hide();
				}
			}
		}
		// show
		else
		{
			for(auto& Actor : PreloadActors)
			{
				if(Actor.Type == EASPleloadTypeEnum::TALK_ACTOR)
				{
					Actor.bSkipHide = false;
					Actor.Hide(Actor.bHideOld);
				}
			}
		}
	}

	/**
	 * Auto-save(sync)
	 */
	void AutoSave()
	{
		bool bSystemMneu = PC.bCanOpenSystemMenu;
		PC.bCanOpenSystemMenu = false;

		bIsAutoSaving = true;
		GI.ShowAutoSaveIcon(true);

		GI.MakeSaveData();
		GI.SaveGame(0, GI.bIsHelloMode);

		float DelayTime  = 0.5f;
		while(!GI.bSaveLoadCompleted || DelayTime > 0.f)
		{
			DelayTime -= Gameplay::GetWorldDeltaSeconds();
			pause();
		}
		GI.CleanupSaveData();

		GI.bIsSaveData = true;
		GI.TitleIndex  = 1;

		GI.ShowAutoSaveIcon(false);
		bIsAutoSaving = false;
		PC.bCanOpenSystemMenu = bSystemMneu;
	}


	/**
	 * System save(sync)
	 */
	void SystemSave()
	{
		bool bSystemMneu = PC.bCanOpenSystemMenu;
		PC.bCanOpenSystemMenu = false;

		bIsAutoSaving = true;
		GI.ShowAutoSaveIcon(true);

		GI.SaveSystemData();

		float DelayTime  = 0.5f;
		while(GI.SystemSaveGame != nullptr || DelayTime > 0.f)
		{
			DelayTime -= Gameplay::GetWorldDeltaSeconds();
			pause();
		}

		GI.ShowAutoSaveIcon(false);
		bIsAutoSaving = false;
		PC.bCanOpenSystemMenu = bSystemMneu;
	}

	/**
	 * Call the save screen
	 */
	void SaveGame()
	{
		auto Loader = CreateBlockLoader();
		Loader.Add("/Game/MadeInAbyss/Core/Event/BP_SavePoint.BP_SavePoint_C");
		Loader.SyncLoad();

		auto Actor = SpawnActor(Loader.GetUClass(0));
		while(!Actor.bHidden) pause();
		Actor.DestroyActor();
	}

	/**
	 * Whether a caution is registered on the map
	 *
	 * @param EventId   Event number
	 * @param SubIndex  sub-index
	 *
	 * @return  trueIf so, it is registered
	 */
	bool IsMapCaution(const int EventId, const int SubIndex = 0)
	{
		return GI.IsEventMarkingPoint(EventId, SubIndex);
	}

	/**
	 * Add caution(Character and map)
	 *
	 * @param Actor     Character to attach the caution
	 * @param Type      caution type
	 * @param EventId   Event number
	 * @param MapId     Map number
	 * @param QuestID   Quest number
	 * @param SubIndex  sub-index
	 * 
	 */
	void AddCaution(
		UASPreloadActor Actor,
		const EMIACautionEnum Type,
		const int EventId  = 0,
		const int MapId    = 0,
		const int QuestID  = 0,
		const int SubIndex = 0
	) {
		// Show caution on character head
		Actor.ShowCaution(Type);
		// Show map caution
		if(EventId > 0)
		{
			AddCaution(Type, EventId, MapId, Actor.TargetLocation, QuestID, SubIndex);
		}
	}

	/**
	 * Add caution(map)
	 *
	 * @param Type      caution type
	 * @param EventId   Event number
	 * @param MapId     Map number
	 * @param Location  position
	 * @param QuestID   Quest number
	 * @param SubIndex  sub-index
	 * 
	 */
	void AddCaution(
		const EMIACautionEnum Type,
		const int EventId,
		const int MapId,
		const FVector Location = FVector::ZeroVector,
		const int QuestID = 0,
		const int SubIndex = 0
	) {
		// If deleting
		if(Type == EMIACautionEnum::None)
		{
			RemoveCaution(EventId, SubIndex);
			return;
		}

		// Show map caution
		GI.AddEventMarkingPoint(
			Type == EMIACautionEnum::Main
			  ? EMappingEventType::MET_MainEvent : EMappingEventType::MET_SubEvent,
			EventId,
			SubIndex,
			MapId % 100,
			Location,
			EventId == MapId ? false : true,
			QuestID
		);
	}

	/**
	 * Delete caution(Character and map)
	 *
	 * @param Actor     Character to remove the caution
	 * @param EventId   Event number
	 * @param SubIndex  sub-index
	 */
	void RemoveCaution(
		UASPreloadActor Actor,
		const int EventId  = 0,
		const int SubIndex = 0
	) {
		// Remove caution on character head
		Actor.ShowCaution(EMIACautionEnum::None);
		// Delete map caution
		if(EventId > 0) GI.RemoveEventMarkingPoint(EventId, SubIndex);
	}

	/**
	 * Delete caution(map)
	 *
	 * @param EventId   Event number
	 * @param SubIndex  sub-index
	 */
	void RemoveCaution(const int EventId, const int SubIndex = 0)
	{
		// Delete map caution
		GI.RemoveEventMarkingPoint(EventId, SubIndex);
	}

	/** Delete all cautions(map) */
	void RemoveAllCaution()
	{
		TArray<AActor> Actors;
		int SubIndex = 0;

		// Delete all map cautions
		GI.RemoveAllEventMarkingPoint();
/*
		// Tutorial exclamation mark settings(Map travel)
		if(IsShowedTutorial(591))
		{
			Actors.Empty();
			Gameplay::GetAllActorsWithTag(n"GM_MapChange", Actors);
			for(const auto Actor : Actors)
			{
				const auto Gimmick = Cast<AMIAGimmickBase>(Actor);
				if(Gimmick == nullptr || !Gimmick.bGimmickMarkable) continue;

				GI.AddEventMarkingPoint(
					EMappingEventType::MET_SubEvent,
					600000 + (SubIndex ++), 0, PlayMapNo, Gimmick.GetActorLocation(), true
				);
			}
		}

		// Tutorial exclamation mark settings(gimmick)
		Actors.Empty();
		Gameplay::GetAllActorsWithTag(n"EvTutorial", Actors);
		for(const auto Actor : Actors)
		{
			GI.AddEventMarkingPoint(
				EMappingEventType::MET_SubEvent,
				600000 + (SubIndex ++), 0, PlayMapNo, Actor.GetActorLocation(), true
			);
		}
*/
	}

	/** Mute ambient sound */
	void MuteEnvSound()
	{
		UMIASingletonObject::GetInstance().SetEnvMuteVolume(0.f);
	}

	/** Unmute ambient sound */
	void ResumeEnvSound()
	{
		UMIASingletonObject::GetInstance().SetEnvMuteVolume(NowEnvVolume);
	}

	/**
	 * Gimmick re-overlap(sync)
	 *
	 * @param Tag  Gimmick'sTagName
	 */
	void GimmickReOverlaped(FName Tag = n"")
	{
		auto Gimmick = FindTargetPoint(
			Tag != n"" ? Tag : FName(FString::Printf("Travel%04d", TravelMapNo))
		);
		Gimmick.SetActorEnableCollision(false);
		pause();
		Gimmick.SetActorEnableCollision(true);
	}

	//-------------------------------------------------------------------------
	//	Quest
	//-------------------------------------------------------------------------
	/**
	 * Accept quest(sync)
	 *
	 * @param QuestID  Quest number
	 */
	void QuestOrders(const int QuestID)
	{
		MsgClose();

		// cancel skip
		EventCtrl.CancelEventSkip();

		Widget.QuestWindow(QuestID, false, IsMapOfAbyss(PlayMapNo));
		while(Widget.IsScreenBusy()) pause();
	}

	/**
	 * Mark the quest as achieved
	 *
	 * @param QuestID  Quest number
	 */
	void QuestAchieved(const int QuestID)
	{
		bool bOldIsPlayEvent = bIsPlayEvent;
		bIsPlayEvent = true;
		GI.SetOrderQuestAchieve(QuestID, true);
		bIsPlayEvent = bOldIsPlayEvent;
	}

	/**
	 * Set quest counter value
	 *
	 * @param QuestID  Quest number
	 * @param Index    Counter index
	 * @param Value    Set value(-1If so, count up)
	 */
	void SetQuestValue(const int QuestID, const int Index = 0, const int Value = -1)
	{
		GI.SetOrderQuestWork(QuestID, Index, Value);
	}

	/**
	 * Settle quest(sync)
	 *
	 * @param QuestID       Quest number
	 * @param bSubtraction  falseIf so, do not subtract items
	 */
	void QuestClear(const int QuestID, const bool bSubtraction = true)
	{
		MsgClose();

		// cancel skip
		EventCtrl.CancelEventSkip();
		Widget.QuestWindow(QuestID, true, IsMapOfAbyss(PlayMapNo), bSubtraction);
		while(Widget.IsScreenBusy()) pause();

		// Count up the number of cleared quests
		CountupQuestCleared();

		// Also complete Town Request 1
		if(CanClearQuest(40))
		{
			Widget.QuestWindow(40, true, IsMapOfAbyss(PlayMapNo), true);
			while(Widget.IsScreenBusy()) pause();
		}
	}

	/** Count up the number of cleared quests */
	void CountupQuestCleared()
	{
		// Number of cleared quests + 1
		IncEvVal(EEventValue::CLEARED_QUEST_COUNT);

		// Quest: Town Request 1
		if(HasOrderQuest(40) && !CanClearQuest(40))
		{
			const auto Info = MIADatabase::GetMIAQuestInfo(40);
			SetQuestValue(40, 0);
			if(GI.GetOrderQuestWork(40, 0) >= Info.SurveyCount) QuestAchieved(40);
		}
	}

	/**
	 * Whether the quest is accepted
	 *
	 * @param QuestID		   Quest number
	 * @param bIncludingClear  Whether to include cleared
	 *
	 * @return  trueIf so, order in progress
	 */
	bool HasOrderQuest(const int QuestID, bool bIncludingClear = false) const
	{
		if(bIncludingClear && GI.GetFlagManager().IsClearedQuest(QuestID)) return true;
		return GI.HasOrderQuest(QuestID);
	}

	/**
	 * Whether the quest can be achieved
	 *
	 * @param QuestID  Quest number
	 *
	 * @return  trueIf so, achievable
	 */
	bool CanClearQuest(const int QuestID) const
	{
		return GI.CanClearOrderQuest(QuestID);
	}

	/**
	 * Whether the quest is already cleared
	 *
	 * @param QuestID  Quest number
	 *
	 * @return  trueIf so, already cleared
	 */
	bool IsClearedQuest(const int QuestID) const
	{
		return GI.GetFlagManager().IsClearedQuest(QuestID);
	}

	/**
	 * Whether a specific client's quest has been accepted
	 *
	 * @param CharaID  characterID
	 *
	 * @return trueIf so, has accepted
	 */
	bool HasClientQuest(const int CharaID) const
	{
		return GI.HasClientQuest(CharaID);
	}
	//-------------------------------------------------------------------------
	//	Present
	//-------------------------------------------------------------------------
	/**
	 * Present selection(sync)
	 *
	 * @param Kind       Kind
	 * @param CharaKind  0:Stone,1:Nanachi,2:Mio
	 * @param bCancel    trueIf so, can cancel
	 *
	 * @return  ItemID(-1If so, cancel)
	 */
	int SelectPresent(const EItemKind Kind, int CharaKind = 0, const bool bCancel = true)
	{
		MsgClose();

		// cancel skip
		EventCtrl.CancelEventSkip();

		// Present selection
		Widget.SelectPresent(IsMapOfAbyss(PlayMapNo), Kind, CharaKind == 0, CharaKind, bCancel);

		// Wait for end
		while(Widget.IsScreenBusy()) pause();

		// Get the selected present number
		return Widget.SelectPresentId();
	}

	//-------------------------------------------------------------------------
	//	Battle
	//-------------------------------------------------------------------------
	/**
	 * Enter territory
	 *
	 * @param EnemyID  EnemyID
	 */
	UFUNCTION(BlueprintOverride)
	void EnterTerritoryEvent(const int32 EnemyID)
	{
//		PrintLog("EnterTerritory: " + EnemyID);
		if(EventScript != nullptr) EventScript.OnEnterTerritoryEvent(GetEventNo(), EnemyID);
	}

	/**
	 * Leave territory
	 *
	 * @param EnemyID  EnemyID
	 */
	UFUNCTION(BlueprintOverride)
	void LeaveTerritoryEvent(const int32 EnemyID)
	{
//		PrintLog("LeaveTerritory: " + EnemyID);
		if(EventScript != nullptr) EventScript.OnLeaveTerritoryEvent(GetEventNo(), EnemyID);
	}

	/**
	 * Enemy death in territory
	 *
	 * @param Tag      Spawner'sActor TAG
	 * @param EnemyID  EnemyID
	 */
	UFUNCTION(BlueprintOverride)
	void EnemyDeathEvent(const FName Tag, const int EnemyID)
	{
//		PrintLog("EnemyDeathEvent: " + Tag.ToString());
		if(EventScript != nullptr) EventScript.OnEnemyDeathEvent(GetEventNo(), Tag, EnemyID);
	}

	//-------------------------------------------------------------------------
	//	Death
	//-------------------------------------------------------------------------
	/**
	 * Death
	 *
	 * @return  truewhen an event exists
	 */
	UFUNCTION(BlueprintOverride)
	bool DeathEvent()
	{
		if(EventScript != nullptr)
		{
			return EventScript.OnDeathEvent(GetEventNo());
		}
		return false;
	}

	/**
	 * Death by falling
	 *
	 * @return  truewhen an event exists
	 */
	UFUNCTION(BlueprintOverride)
	bool FallingDeathEvent()
	{
		if(EventScript != nullptr)
		{
			return EventScript.OnFallingDeathEvent(GetEventNo());
		}
		return false;
	}

	//-------------------------------------------------------------------------
	//	Tutorial
	//-------------------------------------------------------------------------
	/**
	 * Whether to show the tutorial
	 *
	 * @param ID          TutorialID
	 * @param bBusyCheck  ASIsBusy whether to check
	 *
	 * @return  trueIf so, show
	 */
	UFUNCTION(BlueprintOverride)
	bool IsShowedTutorial(const int ID, const bool bBusyCheck = true)
	{
		if(true
			&& bBusyCheck
			&& GetPlayer().ASIsBusy( true, true )
			// Status isBusyNo check needed
			&& ID < 241
			&& ID > 271
		) return false;
		return !GI.IsTutorialViewed(ID);
	}

	/**
	 * Show tutorial
	 *
	 * @param ID  TutorialID
	 *
	 * @return  trueWhen true, start tutorial display
	 */
	void OnDrawTutorial(const int ID, const bool bFadeOut = false)
	{
		if(GI.IsTutorialViewed(ID)) return;

		int DrawID = ID;

		UASEventPicture PicNow = nullptr;
		UASEventPicture PicOld = nullptr;
		while(true)
		{
			auto Info = MIADatabase::GetTutorialInfo(DrawID);
			if(Info.ID == 0) break;

			// Has image
			if(Info.GId > 0 && (PicOld == nullptr || PicOld.ID != Info.GId))
			{
				PicNow = EventCtrl.SpawnPicture(Info.GId, true);
				PlaySystemSe(50);
				PicNow.In().WaitAnime();
			}
			else PicNow = nullptr;

			// Delete previous image
			if(PicOld != nullptr) EventCtrl.DestroyPicture(PicOld);
			PicOld = PicNow;

			GI.AddBackLog(-9001030, DrawID);
			ShopMsg(740, Info.Text, 0, true);
			Widget.ClearMessage(true);

			++ DrawID;
		}
		if(bFadeOut) BlackFadeOut();
		Widget.CloseMessage();

		// Delete the last image
		if(PicOld != nullptr)
		{
			PicOld.Out();
			if(bFadeOut) PicOld.WaitAnime();
			EventCtrl.DestroyPicture(PicOld);
		}

		GI.SetTutorialFlag(ID);
		Widget.CloseMessage();
		Widget.SetWidgetPause(false);
	}

	//-------------------------------------------------------------------------
	//	sequence
	//-------------------------------------------------------------------------
	/**
	 * Prepare sequence play
	 *
	 * @param BgmMode		  BGMWhat to do with
	 * @param bEnvSoundMute   EnvironmentSEWhat to do with
	 * @param FadeOutSpeed    Fade out speed
	 * @param EnvVolume		  EnvironmentSEof volume
	 * @param bSkipBusyCheck  trueif so, the player'sBusydo not check
	 */
	void SequenceSetup(
		const ESoundMode BgmMode = ESoundMode::STOP,
		const bool bEnvSoundMute = true,
		const float FadeOutSpeed = 0.5f,
		const float EnvVolume = 0.3f,
		const bool bSkipBusyCheck = false
	) {
		auto Player = GetPlayer();

		// Mute notification sound effects
		UMIASingletonObject::GetInstance().bSoundfxMuted = true;
		bIsPlayEvent = true;
		GetGameMode().StopPartyVoice();

		// Disable player control
		Player.DisableInput(PC);
		Player.ASSequenceStart();

		// Menu control OFF
		PC.bCanOpenMenu = false;

		// BGMsettings
			 if(BgmMode == ESoundMode::STOP) StopBgm();
		else if(BgmMode == ESoundMode::MUTE) CheckBgm(GameBgmNo, 0.3f);
		// SEsettings
		if(bEnvSoundMute)
		{
			UMIASingletonObject::GetInstance().SetEnvMuteVolume(EnvVolume);
			NowEnvVolume = EnvVolume;
		}
		// Fade out
		if(FadeOutSpeed != 0.f)
		{
			// Waiting for player idle
			if(!bSkipBusyCheck) WaitingForPlayerIdle();

			BlackFadeOut(FadeOutSpeed < 0 ? 0.f : FadeOutSpeed);

			// UIOut
			PC.HideHUD(false);
			// Hide the player and supporter
			ShowParty(false);
		}
	}

	/**
	 * play sequence(No level loading for playback)
	 *
	 * @param EventName		  event name
	 * @param SeqNo			  Sequence number
	 * @param bSkipBusyCheck  trueif so, the player'sBusydo not check
	 */
	void DirectPlaySequence(
		const FString& SeqName,
		const int SeqNo = 0,
		const bool bSkipBusyCheck = false
	) {
		auto Player = GetPlayer();

		// Is dead
		while(Player != nullptr && Player.GetIsDead()) pause();

		// Mute notification sound effects
		UMIASingletonObject::GetInstance().bSoundfxMuted = false;
		bIsPlayEvent = true;
		bIsPlaySeq	 = true;
		PlaySeqName	 = n"";
		PlaySeqNo	 = SeqNo;

		// Waiting for player idle
		if(!bSkipBusyCheck) WaitingForPlayerIdle();

		RemoteEvent(FName(SeqName));
	}

	/**
	 * End sequence play
	 */
	UFUNCTION(BlueprintCallable, Category = "AS|Event")
	void ASEndSequence()
	{
//		if(GI.PlayBgmNo != -1) SetGameBgmInfo(GI.PlayBgmNo, GI.PlayBgmVolume);
		ApplySequenceBacklogs();

		if(bIsPlaySeq) ULibFade::SetBlackOut(0.f);
		else {
			ULibFade::SetFadeIn(0.f);
			return;
		}
		bIsPlaySeq = false;

		// for conversationActorshow
		HideAllTalkActor(false);

		if(PlaySeqName != n"")
		{
			PlaySeqName = n"";

			FLatentActionInfo LatentInfo;
			Gameplay::UnloadStreamLevel(PlaySeqName, LatentInfo, false);
		}

		if(EventScript != nullptr)
		{
			auto MainFiber = UASFiber::Create(EventScript, n"_OnEndSequence");
			if(MainFiber != nullptr) Fibers.PushBack(MainFiber);
		}
	}

	/** Clear the backlog after playing the sequence */
	void ClearSequenceBacklog()
	{
		SequenceBacklogs.Empty();
		SequenceBacklogs.Reserve(50);
	}

	/**
	 * Add to the backlog after playing the sequence
	 *
	 * @param ID  messageID
	 */
	void AddSequenceBacklog(const int ID)
	{
		SequenceBacklogs.Add(ID);
	}

	/**
	 * Add the backlog in bulk after playing the sequence
	 *
	 * @param StartID  Start messageID
	 * @param EndID    End messageID
	 */
	void AddSequenceBacklogs(const int StartID, const int EndID)
	{
		for(int i = StartID ; i <= EndID ; ++ i) SequenceBacklogs.Add(i);
	}

	/** Reflect text during the sequence into the backlog */
	UFUNCTION(BlueprintOverride)
	void ApplySequenceBacklogs()
	{
		GI.ClearTempBackLog();
		for(int id : SequenceBacklogs) { GI.AddBackLog(id, -1); }
		ClearSequenceBacklog();
	}

	//-------------------------------------------------------------------------
	//	Preload
	//-------------------------------------------------------------------------
	/**
	 * Preload the support character
	 *
	 * @param Index  Supporter index(0~3)
	 *
	 * @return PreloadActorclass
	 */
	protected UASPreloadActor PreloadSupporter(const int Index)
	{
		int ID = GI.HiredSupporter[Index];
		if(ID == 0) return nullptr;

		FString AssetName = GetSupporterAssetName(ID);
		if(AssetName == "") return nullptr;

		UASPreloadActor Actor = CreatePreloadActor().Setup(
			EASPleloadTypeEnum::AI_SUPPORTER, AssetName, true
		);
		Actor.ID	= ID;
		Actor.Index = Index;
		return Actor;
	}

	/**
	 * for conversationActorof preload
	 *
	 * @param InName      Shortened asset name
	 * @param Suffix      Suffix asset name
	 * @param TargetName  Standing position target point name
	 * @param bIsLookAt   trueIf so, look at the player
	 */
	UASPreloadActor PreloadTalkActor(
		const FString& InName,
		const FString& Suffix,
		const FName& TargetName,
		const bool bIsLookAt = true
	) {
		auto Actor = CreatePreloadActor().Setup(
			EASPleloadTypeEnum::TALK_ACTOR,
			FString::Printf(
				"/Game/MadeInAbyss/Characters/%s/AI/BP_%s%s.BP_%s%s_C",
				InName, InName, Suffix, InName, Suffix
			),
			false,
			TargetName,
			bIsLookAt
		);
		PreloadActors.Add(Actor);

		return Actor;
	}

	/**
	 * Preload the research actor
	 *
	 * @param InName      Shortened asset name
	 * @param TargetName  Standing position target point name
	 */
	UASPreloadActor PreloadTalkItem(
		const FString& InName,
		const FName& TargetName
	) {
		auto Actor = CreatePreloadActor().Setup(
			EASPleloadTypeEnum::RESEARCH_ITEM,
			FString::Printf(
				"/Game/MadeInAbyss/Events/BP_Event%s.BP_Event%s_C",
				InName, InName
			),
			false,
			TargetName
		);
		PreloadActors.Add(Actor);

		return Actor;
	}

	/**
	 * EnemyActorof preload
	 *
	 * @param InName      Shortened asset name
	 * @param TargetName  Standing position target point name
	 * @param bIsLookAt   trueIf so, look at the player
	 * @param bIsHide     trueIf so, hide after loading completes
	 */
	UASPreloadActor PreloadEnemyActor(
		const FString& InName,
		const FName& TargetName,
		const bool bIsLookAt = true
	) {
		auto Actor = CreatePreloadActor().Setup(
			EASPleloadTypeEnum::TALK_ACTOR,
			FString::Printf(
				"/Game/MadeInAbyss/Enemies/%s/AI/BP_%s.BP_%s_C",
				InName, InName, InName
			),
			false,
			TargetName,
			bIsLookAt
		);
		PreloadActors.Add(Actor);

		return Actor;
	}

	/**
	 * PreloadedActorof deletion
	 *
	 * @param Actor  DeleteActor
	 */
	void DestroyPreloadActor(UASPreloadActor Actor)
	{
		Actor.ShowCaution(EMIACautionEnum::None);
		Actor.Destroy();
		PreloadActors.Remove(Actor);
	}

	/**
	 * PreloadedActorSwap of(sync)
	 *
	 * @param InActor  ReplaceActor
	 * @param InName   Shortened asset name
	 * @param Suffix   Suffix asset name
	 */
	UASPreloadActor ReloadPreloadActor(
		UASPreloadActor Actor,
		const FString& InName,
		const FString& Suffix
	) {
		auto PreloadActor = PreloadTalkActor(
			InName, Suffix, Actor.TargetName, Actor.bLookAtPlayer
		);

		DestroyPreloadActor(Actor);

		TArray<FSoftObjectPath> requests;
		requests.Add(FSoftObjectPath(FName(PreloadActor.AssetName)));
		RequestAsyncLoad(requests, this, n"OnReloadPreloadActor");

		while(PreloadActor.Actor == nullptr) pause();

		return PreloadActor;
	}

	UFUNCTION()
	protected void OnReloadPreloadActor()
	{
		for(auto& Actor : PreloadActors)
		{
			// Not spawned
			if(Actor.Actor == nullptr) Actor.Spawn();
		}
	}

	/**
	 * for eventActorof preload
	 *
	 * @param InName  Shortened asset name
	 */
	protected UASPreloadActor PreloadEventActor(const FString& InName)
	{
		auto Actor = CreatePreloadActor().Setup(
			EASPleloadTypeEnum::EVENT_ACTOR,
			FString::Printf(
				"/Game/MadeInAbyss/Characters/%s/AI/BP_%sEV.BP_%sEV_C",
				InName, InName, InName
			)
		);
		PreloadActors.Add(Actor);

		return Actor;
	}

}; // class AASEventLevelActor
//*****************************************************************************
//	Event base class
//*****************************************************************************
class AASEventBase : UObject
{
	//-------------------------------------------------------------------------
	//	variable
	//-------------------------------------------------------------------------
	/** Event level actor */
	AASEventLevelActor Adv;

	/** Event occurrence state */
	FASEventStatus EventStatus;

	/** For sublevel loading */
	protected TArray<FString> SubLevelList;

	/** Information message number */
	protected int InfoMsgNo;

	/** Tag name to re-overlap after the information display */
	protected FString InfoReOverlaped;

	//-------------------------------------------------------------------------
	//	function
	//-------------------------------------------------------------------------
	/**
	 * Setup at level start
	 *
	 * @param EvNo  Event number
	 */
	void OnLevelSetup(const int EvNo) {}

	/**
	 * Loading complete at level start
	 *
	 * @param EvNo		   Event number
	 * @param bIsLoadGame  Save data was loaded
	 *
	 * @return  truewhen an event exists
	 */
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame)
	{
		UpdateEventState();
		return false;
	}

	/**
	 * Update process every frame
	 *
	 * @param EvNo       Event number
	 * @param DeltaTime  elapsed time(ms)
	 */
	void Tick(const int EvNo, const float DeltaTime) {}

	/** Update event state */
	void UpdateEventState() {};

	/** Update event state */
	void UpdateEvent() {}

	//-------------------------------------------------------------------------
	//	event
	//-------------------------------------------------------------------------
	/**
	 * Character conversation event
	 *
	 * @param EvNo     Event number
	 * @param CharaID  characterID
	 *
	 * @return  truewhen an event exists
	 */
	bool CharaTalkEvent(const int EvNo, const int CharaID) { return false; }

	/**
	 * Orth town event
	 *
	 * @param EvNo   Current event number
	 * @param Point  Selected base
	 *
	 * @return  truewhen an event exists
	 */
	bool OrthEvent(const int EvNo, const int Point) { return false; }

	/**
	 * Overlap event
	 *
	 * @param EvNo      Current event number
	 * @param CallEvNo  Event number to call
	 *
	 * @return  trueIf so, occurs repeatedly
	 */
	bool OverlapEvent(const int EvNo, const int CallEvNo) { return false; }

	/**
	 * Research event
	 *
	 * @param Target  Research target
	 *
	 * @return  truewhen an event exists
	 */
	bool ResearchEvent(AMIAEventTalkableActor Target) { return false; }

	/**
	 * Event execution
	 *
	 * @param EventName  event name
	 * @param Parent     Parent of the event to call
	 *
	 * @return  truewhen an event exists
	 */
	bool OnExecEvent(const FName EventName, UObject Parent = nullptr)
	{
		return Adv.OnExecEvent(EventName, Parent != nullptr ? Parent : this);
	}

	/**
	 * Mining event
	 *
	 * @param EvNo    Event number
	 * @param ItemId  Item number
	 * @param Actor   Mining point'sActor
	 *
	 * @return  truewhen an event exists
	 */
	bool OnMiningEvent(const int EvNo, const int32 ItemId, const AActor Actor)
	{
		return false;
	}

	/**
	 * Special event
	 *
	 * @param EvNo       Event number
	 * @param EventType  Event type
	 * @param ID         Some kind ofID
	 *
	 * @return  truewhen an event exists
	 */
	bool OnExtraEvent(const int EvNo, const EExEventType EventType, const int ID) { return false; }

	/**
	 * Map transition event
	 *
	 * @param EvNo		 Event number
	 * @param MapNo		 Destination map number(Destination map number * 100 + Destination map point)
	 * @param Overlaped	 of the overlapped switch pointTagName
	 *
	 * @return  truewhen an event exists
	 */
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped = "")
	{
		return false;
	}

	/** End sequence play(Fiber) */
	private void _OnEndSequence() { OnEndSequence(GetEventNo(), Adv.PlaySeqNo); }

	/**
	 * End sequence play
	 *
	 * @param EvNo   Event number
	 * @param SeqNo  Sequence number
	 */
	void OnEndSequence(const int EvNo, const int SeqNo) {}

	/**
	 * Display message(sync)
	 *
	 * @param id	   message number
	 * @param CharaID  Speaker characterID(0thenDTbased on)
	 */
	void Msg(const int id, const int TalkerID = 0)
	{
		Adv.Msg(id, false, true, TalkerID);
	}

	/**
	 * Display message without lip-sync(sync)
	 *
	 * @param id  message number
	 */
	void Msg_(const int id)
	{
		Adv.Msg(id, false, false);
	}

	/** Hide the message window */
	void MsgHide() { Adv.MsgHide(); }

	/**
	 * choice(sync)
	 *
	 * @param id  message number
	 *
	 * @return  Selected choice number
	 */
	int Choice(const int id0, const int id1 = 0, const int id2 = 0)
	{
		TArray<FText> Texts;
		TArray<int>   ids;

		// Extract choice messages
		ids.Add(id0);
		if(id1 != 0) ids.Add(id1);
		if(id2 != 0) ids.Add(id2);
		for(int& id : ids)
		{
			auto EvMsg = MIADatabase::GetEventMessage(id);
			Texts.Add(EvMsg.Message);
		}

		return Adv.Choice(Texts);
	}

	//-------------------------------------------------------------------------
	//	Information
	//-------------------------------------------------------------------------
	/**
	 * Information display
	 *
	 * @param MessageID  message number
	 * @param QuestID    Quest number
	 */
	void InformationEvent(const int MessageID, const FString ReOverlaped = "")
	{
		InfoMsgNo		= MessageID;
		InfoReOverlaped = ReOverlaped;
		OnExecEvent(n"OnInformationEvent");
	}
	/** Information display */
	private void OnInformationEvent()
	{
		Adv.OnBeginEvent(false, false, true, true);
		Msg(InfoMsgNo);
		Adv.OnEndEvent(false);
		if(InfoReOverlaped != "") Adv.GimmickReOverlaped(FName(InfoReOverlaped));
	}

	//-------------------------------------------------------------------------
	//	Battle
	//-------------------------------------------------------------------------
	/**
	 * Add enemy sublevel loading
	 *
	 * @param Suffix  Suffix("_H", "_D", "_HD")
	 */
	void LoadEnemiesLevel(const FString& Suffix = "")
	{
		SubLevelList.Add(FString::Printf(
			"/Game/MadeInAbyss/Maps/%02d/Enemies/M%02d_Enemies%s",
			Adv.PlayMapNo, Adv.PlayMapNo, Suffix
		));
	}

	/**
	 * Release enemy sublevel
	 *
	 * @param Suffix  Suffix("_H", "_D", "_HD")
	 */
	void UnloadEnemiesLevel(const FString& Suffix = "")
	{
		Adv.UnloadSubLevel(FName(
			FString::Printf(
				"/Game/MadeInAbyss/Maps/%02d/Enemies/M%02d_Enemies%s",
				Adv.PlayMapNo, Adv.PlayMapNo, Suffix
			)
		));
	}

	/**
	 * Enter territory
	 *
	 * @param EvNo     Event number
	 * @param EnemyID  EnemyID
	 */
	void OnEnterTerritoryEvent(const int EvNo, const int32 EnemyID) {}

	/**
	 * Leave territory
	 *
	 * @param EvNo     Event number
	 * @param EnemyID  EnemyID
	 */
	void OnLeaveTerritoryEvent(const int EvNo, const int32 EnemyID) {}

	/**
	 * Enemy death in territory
	 *
	 * @param EvNo     Event number
	 * @param Tag      Spawner'sActor TAG
	 * @param EnemyID  EnemyID
	 */
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) {}

	//-------------------------------------------------------------------------
	//	Death
	//-------------------------------------------------------------------------
	/**
	 * Death
	 *
	 * @param EvNo  Event number
	 *
	 * @return  truewhen an event exists
	 */
	bool OnDeathEvent(const int EvNo) { return false; }

	/**
	 * Death by falling
	 *
	 * @param EvNo  Event number
	 *
	 * @return  truewhen an event exists
	 */
	bool OnFallingDeathEvent(const int EvNo) { return false; }

	//-------------------------------------------------------------------------
	//	map
	//-------------------------------------------------------------------------
	/**
	 * Whether the map travel point is valid
	 *
	 * @param MapNo     Move destination map number
	 * @param MapPoint  Move destination map point
	 *
	 * @return  trueValid if true
	 */
	bool IsMapPointActive( const int MapNo = 0, const int MapPoint = 0 )
	{
		return true;
	}

}; // class AASEventBase : UObject
