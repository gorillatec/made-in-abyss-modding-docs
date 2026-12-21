//*****************************************************************************
//	MadeInAbyssDebug menu
//*****************************************************************************
import DebugMenu.AdDebugMenu;
import DebugMenu.Pages.Action;
import DebugMenu.Pages.Skill;
import DebugMenu.Pages.Map;
import DebugMenu.Pages.EventHello;
import DebugMenu.Pages.EventDeep;
import DebugMenu.Pages.EventSub;
import DebugMenu.Pages.EventChara;
import DebugMenu.Pages.EventFlags;
import DebugMenu.Pages.Sequence;
import DebugMenu.Pages.System;
import Core.ASPreloadActor;

class UAsDebugMenuAbyss : UAsDebugMenu
{
	//*************************************************************************
	//	variable
	//*************************************************************************
	/** At menu start AbyssTime */
	private int AbyssTime;


	//*************************************************************************
	//	function
	//*************************************************************************
	/**
	 * initialization
	 *
	 * @param InRootWiget  Parent widget
	 */
	UFUNCTION()
	void Initialize(UPauseUserWidget RootWiget) override
	{
		if(GameInst() == nullptr) return;

		AbyssTime = GetAbyssTime();

		// Action
		Pages.Add(DebugMenuPageAction());
		// Skill
		Pages.Add(DebugMenuPageSkill());
		// map
		Pages.Add(DebugMenuPageMap());
		// event play(Hello)
		Pages.Add(DebugMenuPageEventHello());
		// event play(Deep)
		Pages.Add(DebugMenuPageEventDeep());
		// event play(Sub)
		Pages.Add(DebugMenuPageEventSub());
		// event play(Chara)
		Pages.Add(DebugMenuPageEventChara());
		// Event flag
		Pages.Add(DebugMenuPageEventFlags());
		// sequence
//		Pages.Add(DebugMenuPageSequence());
		// system
		Pages.Add(DebugMenuPageSystem());

		Super::Initialize(RootWiget);
	}

	/**
	 * Close debug menu(async)
	 */
	void OnMenuClose() override
	{
		// Abyss Timenof update
		if(AbyssTime != GetAbyssTime())
		{
			auto GI = GameInst();

			Gameplay::SetGamePaused(false);
			pause();
			GI.bResetWeather = true;
			pause();
			pause();
		}

		Super::OnMenuClose();
	}

	/** Tick */
	UFUNCTION(BlueprintOverride)
	void Tick(FGeometry MyGeometry, float DeltaTime) override
	{
		Super::Tick(MyGeometry, DeltaTime);

		if(bCheatFlying) CheatMove();
	}

	/** Start cheat */
	void BeginCheat() override
	{
		Super::BeginCheat();

		Gameplay::SetGamePaused(false);
		GetPlayer().ASSequenceStart();
		GetPlayer().StartSpecificationMovementMode(EMovementMode::MOVE_Flying);
		GetPlayer().SetActorEnableCollision(false);
		HideMenu(true);
	}

	/** End cheat */
	void EndCheat() override
	{
		Gameplay::SetGamePaused(true);
		GetPlayer().ASSequenceEnd();
		GetPlayer().EndSpecificationMovementMode();
		GetPlayer().SetActorEnableCollision(true);
		HideMenu(false);

		Super::EndCheat();
		OnMenuClose();
	}

	/** Cheat move */
	void CheatMove()
	{
		auto PC = Cast<AMIAPlayerController>(Gameplay::GetPlayerController(0));
		FVector UpDown(FVector::ZeroVector);
		float Delta = Gameplay::GetWorldDeltaSeconds() / (1.f / 60.f);
		float Scale = Delta * 30.f;

		if(PC.IsButtonPressed(EKeyStateAssign::PAD_CANCEL))
		{
			EndCheat();
			return;
		}
		else if(PC.IsButtonEnabled(EKeyStateAssign::PAD_L1))
		{
			UpDown.Z += Scale;
		}
		else if(PC.IsButtonEnabled(EKeyStateAssign::PAD_L2))
		{
			UpDown.Z -= Scale;
		}

		auto Player = GetPlayer();
		auto Camera = Player.GetController();
		FVector2D LeftAxis(PC.GetLeftInputAxis());

		FVector AddV = 
			  Camera.GetActorRightVector() * LeftAxis.X * Scale
			+ Camera.GetActorForwardVector() * LeftAxis.Y * Scale
			+ UpDown;

		Player.SetActorLocation(Player.GetActorLocation() + AddV);
		Camera.SetActorLocation(Camera.GetActorLocation() + AddV);
	}

	//*************************************************************************
	//	Sync process
	//*************************************************************************
	/** map change(sync) */
	void OnMapChange() override
	{
		auto GI = GameInst();
		auto PC = Cast<AMIAPlayerController>(Gameplay::GetPlayerController(0));
		bool bQuickSave = false;

		// Disable player control
		Gameplay::GetPlayerPawn(0).DisableInput(PC);

		// Fade out
		ULibFade::SetBlackOut(0.5f);
		while(!ULibFade::IsFaded()) { pause(); }

		if(MapNo < 0)
		{
			ULibLoadingScreen::PlayLoadingScreen(false, 0.f);
			Gameplay::OpenLevel(FName(FString::Printf(
				"/Game/MadeInAbyss/Maps/AnimationsCheck/EnemiesCheckMap%02d",
				-MapNo
			)));
			return;
		}

		if(true
			// From Orth
			&& (GI.PlayMapNo == 60 || GI.PlayMapNo == 80)
			// To the Abyss
			&& IsMapOfAbyss(MapNo)
		) {
			// Transition to the Abyss
			GI.GoToAbyss();
		}
		else if(true
			// From the Abyss
			&& IsMapOfAbyss(GI.PlayMapNo)
			// To Orth
			&& (MapNo == 60 || MapNo == 80)
		) {
			// Transition to Orth
			GI.GoToOrth();
		}
		else bQuickSave = true;

		GI.PrevMapNo    = MapNo != 80 ? GI.PlayMapNo : -1;
		GI.PrevMapPoint = 0;
		GI.PlayMapNo    = MapNo;

		ULibSound::StopBgm();

		// Quick save for moving between levels
		if(bQuickSave) GI.MakeSaveData(true);

		// Now Loading show
		ULibLoadingScreen::PlayLoadingScreen(false, 0.f);
		Gameplay::OpenLevel(ULibLevel::GetLevelNmae(MapNo));
	}

	/** Play sequence(sync) */
	void OnPlaySequuence() override
	{
		auto GI = GameInst();

		Gameplay::SetGamePaused(false);
		ULibFade::SetBlackOut(0.f);
		ULibSound::StopBgm(0.f);

		pause();
		GI.bResetWeather = true;
		pause();
		pause();

		auto AsLevel = UMIASingletonObject::GetInstance().AngelScriptLevel;

		if(SeqName == n"SEQ_MIA_1_007_10")
		{
			AsLevel.AsyncLoadSubLevel(n"/Game/MadeInAbyss/Maps/Sequence/10/Event/MIA_1_007_10/MIA_1_007_10_WIND_MILL");
			AsLevel.AsyncLoadSubLevel(n"/Game/MadeInAbyss/Maps/Sequence/10/Event/MIA_1_007_10/MIA_1_007_10_FT01");
			AsLevel.AsyncLoadSubLevel(n"/Game/MadeInAbyss/Maps/Sequence/10/Event/MIA_1_007_10/MIA_1_007_10_FT02");
			AsLevel.AsyncLoadSubLevel(n"/Game/MadeInAbyss/Maps/Sequence/10/Event/MIA_1_007_10/MIA_1_007_10_FT03");
			while(!AsLevel.IsSubLevelLoaded()) pause();
		}
		else if(false
			|| SeqName == n"SEQ_MIA_4_019_10"
			|| SeqName == n"SEQ_MIA_4_019_20"
			|| SeqName == n"SEQ_MIA_4_020_10"
			|| SeqName == n"SEQ_MIA_4_020_20"
		) {
			AsLevel.AsyncLoadSubLevel(n"/Game/MadeInAbyss/Maps/15/MIA_4_019");
			while(!AsLevel.IsSubLevelLoaded()) pause();
		}

		AsLevel.RemoteEvent(SeqName);

		MenuClose();
	}

}; // class UAsDebugMenuAbyss : UPauseUserWidget
