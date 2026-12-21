//*****************************************************************************
//	Map48 5th Layer / Front Base
//
//	MIA_4_025 Character quest arc: Frontline Base 1
//	MIA_9_090 Additional Quest arc: Encounter with a foreign Cave Raider
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;
import Core.ASSpawnExplorer;

class DeepEvent48 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_4_025_00After obtaining the White Whistle
	private		UASPreloadActor	TalkBondrewd;	// Bondrewd
	// MIA_9_083_10Encounter 1
	// MIA_9_083_20Encounter 2
	private		int				EncountID;		// Encounter number(1~)
	private		int				KillCount;		// Number of enemies defeated
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		 // MIA_4_025"Front Base 1 and 2" cleared
		if(Chr4025_IsActive(0))
		{
			TalkBondrewd = Adv.PreloadTalkActor("0050Bondrewd", "EV", n"EvPos_C402500");
		}
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// MIA_4_026_10Hand over Bondrewd's requested item
		// MIA_4_026_20Battle with Bondrewd ended
		// MIA_4_026_30After the battle with Bondrewd ends
		if(GetEvVal(EEventValue::CHR_FRONT_BASE) == 4 && !Adv.CanClearQuest(104))
		{
			Adv.OnBeginEvent(bSkipMute: true);
			Adv.FadeIn();

			Msg(9001010); // [Information] Spend some time looking for Relics in the 5th Layer.

			// Update event state
			UpdateEvent();

			Adv.OnSaveAndEndEvent(false);
			return true;
		}

		// Update event state
		UpdateEvent();

		return false;
	}
	//*************************************************************************
	//	Update event state
	//*************************************************************************
	void UpdateEvent() override
	{
		//---------------------------------------------------------------------
		//	Setup character for conversation
		//---------------------------------------------------------------------
		// MIA_4_025_00After obtaining the White Whistle
		if(Chr4025_IsActive(0)) TalkBondrewd.Show();

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Character conversation event
	//*************************************************************************
	bool CharaTalkEvent(const int EvNo, const int CharaID) override
	{
		// MIA_4_025_00After obtaining the White Whistle
		if(Chr4025_IsActive(0)) return Chr402500_TalkEvent(CharaID);

		return false;
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_9_083_10Encounter 1
		// MIA_9_083_20Encounter 2
		if(true
			&& (CallEvNo == 908310 || CallEvNo == 908320)
			&& IsEvCleared(EEventValue::SUB_CAVE_RAIDER)
		) {
			EncountID = (CallEvNo - 908300) / 10;
			OnExecEvent(n"Extra9083x0_BattleStart");
		}

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_9_083_10Encounter 1
		// MIA_9_083_20Encounter 2
		if(Tag == n"Extra908310" || Tag == n"Extra908320")
		{
			++ KillCount;
			if(KillCount >= 3) OnExecEvent(n"Extra9083x0_BattleEnd");
		}
	}
//*****************************************************************************
//	MIA_4_025 Character quest arc: Frontline Base 1
//*****************************************************************************
	//*************************************************************************
	//	Scenario control: Bondrewd-related quest structure
	//
	//	Regarding Bondrewd-related scenarios, the fact that "the protagonist does not have a White Whistle"
	//	Because it is built on that premise, the scenario falls apart after obtaining a White Whistle.
	//
	//	Also, depending on when the White Whistle was obtained and the like, the scenario branching
	//	becomes complicated. Therefore, after the protagonist obtains the White Whistle,
	//	assume a structure controlled so quests are not forcibly advanced.
	//
	//	Specifically, perform a process like the following.
	//	- Bondrewd's lines are: If you have a White Whistle, I cannot stop you.
	//	 Only repeat guidance like "the Altar of the Absolute Boundary is over there."
	//	- Do not place Prushka and Meinya anywhere. The protagonist obtaining a White Whistle
	//	 The situation of obtaining it comes after clearing the following events.
	//	 From here on, do not trigger Bondrewd-related events.
	//	·MIA_2_009_20After the battle with Tiare
	//*************************************************************************
	//*************************************************************************
	//	MIA_4_025_00After obtaining the White Whistle
	//
	//	[Condition]: [White Whistle] or higher
	//	[Location]: Front Base's fixed position
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	After the protagonist obtains the White Whistle, only the following lines are repeated.
	//	Even if a quest is in progress, it is forcibly interrupted.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Chr402500_TalkEvent(const int id)
	{
		// Bondrewd
		if(id == 50) OnExecEvent(n"Chr402500_TalkBondrewd");

		return true;
	}
	//-------------------------------------------------------------------------
	//	Bondrewd conversation
	//-------------------------------------------------------------------------
	void Chr402500_TalkBondrewd()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Bondrewd = Ctrl.SpawnActor(50, "0050Bondrewd");
		Bondrewd.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 14, n"EvCam_C402500_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Bondrewd);


		// C001 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();
		Bondrewd.PlayAnim(6);

		Msg(4025001); // [Sovereign of Dawn Bondrewd] Oh? My, my, my...

		// C002 ---------------------------------------------------------------
		Bondrewd.PlayAnim(0);

		Msg(4025002); // [Sovereign of Dawn Bondrewd] It seems you have obtained your own White Whistle.

		// C003 ---------------------------------------------------------------
		Bondrewd.PlayAnim(8, bLoop: false);

		Adv.Wait(1.1f);
		Adv.PlaySe(EEventSE::Bondrewd_HandClap1);
		Adv.Wait(0.9f);
		Adv.PlaySe(EEventSE::Bondrewd_HandClap2);
		Adv.Wait(0.9f);
		Adv.PlaySe(EEventSE::Bondrewd_HandClap3);
		Adv.Wait(0.9f);

		Msg(4025003); // [Sovereign of Dawn Bondrewd] ...Wonderful. Congratulations.
		Msg(4025004); // [Sovereign of Dawn Bondrewd] If you desire to take your Last Dive, continue on to the Altar ahead.
		Msg(4025005); // [The Sovereign of Dawn, Bondrewd] However, please submit the Last Dive notification. Other than that, you may do as you please.

		// C006 ---------------------------------------------------------------
		Bondrewd.StopAnim().PlayAnim(7);

		Msg(4025006); // [Sovereign of Dawn Bondrewd] May the Curse and blessing of the Abyss be with you as well.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Update event state
		UpdateEvent();

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Scenario control: erase Prushka and Meinya *After obtaining the White Whistle*
	//
	//	Do not place them anywhere in the Front Base.
	//	Prushka and Meinya will not be anywhere.
	//*************************************************************************
//*****************************************************************************
//	MIA_9_090 Additional Quest arc: Encounter with a foreign Cave Raider
//*****************************************************************************
	//*************************************************************************
	//	MIA_9_083_10Encounter 1
	//	MIA_9_083_20Encounter 2
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Extra9083x0_BattleStart()
	{
		auto Spawner  = FindTargetPoint(FName(FString::Printf("Encount9083%d0", EncountID)));
		auto Explorer = Cast<AASSpawnExplorer>(Spawner);

		// Voice playback on encounter
		Adv.StopGameBgm();
		Explorer.PlayEncountVoice();

		auto Ctrl = Adv.OnBeginEvent(bSkipMute:true);

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_EEX0" + EncountID);
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		ShowBossWall  (FName(FString::Printf("BossField_E9083%d0", EncountID)));
		Adv.WarpPlayer(FName(FString::Printf("EvPlayer_E9083%d0" , EncountID)));
		KillCount = 0;

		Adv.PlayGameBgm(9); // generic battle

		Adv.OnEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Battle end
	//-------------------------------------------------------------------------
	void Extra9083x0_BattleEnd()
	{
		if(!IsAliveAndIdle()) return;

		auto Spawner  = FindTargetPoint(FName(FString::Printf("Encount9083%d0", EncountID)));
		auto Explorer = Cast<AASSpawnExplorer>(Spawner);

		// Play subjugation voice
		Adv.StopGameBgm();
		Explorer.PlaySubjugationVoice();

		auto Ctrl  = Adv.OnBeginEvent(false, bSkipMute:true);

		Adv.StopGameBgm();
		Adv.BlackFadeOut(1.f);
		Explorer.DropBackpack();
		UnloadEnemiesLevel("_EEX0" + EncountID);

		wait(60.f);
		Explorer.DestroyActor();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();
	}

}; // class DeepEvent48
