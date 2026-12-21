//*****************************************************************************
//	Map19 2nd Layer / Heaven's Waterfall
//
//	MIA_3_019 Subquest arc: Legendary robot (interference device)
//	MIA_4_024 Character Quest arc: Seeker Camp 6
//	MIA_9_090 Additional Quest arc: Encounter with a foreign Cave Raider
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;
import Core.ASSpawnExplorer;

class DeepEvent19 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_3_019_50First encounter with Interference Device 2
	private		UASPreloadActor	EnemyInterferer2;	// Interference Device 2
	// MIA_9_081_10Encounter 1
	// MIA_9_081_20Encounter 2
	// MIA_9_081_30Encounter 3
	// MIA_9_081_40Encounter 4
	// MIA_9_081_50Encounter 5
	private		int				EncountID;			// Encounter number(1~)
	private		int				KillCount;			// Number of enemies defeated
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// MIA_2_007_51Accept the Moon Whistle promotion quest (move)
		if(Sub3019_IsActive(2))
		{
			// Interference Device 2 for event
			EnemyInterferer2 = Adv.PreloadEnemyActor(
				"1610Interferer2", n"EvPos_S301950_Boss", false
			);
		}

		// Map20,21Whether to open the entrance to
		bool bDefeat1610 = GetEvFlag(EEventFlag::DEFEAT_ENEMY_1610);
		Adv.RemoteEvent(!bDefeat1610 ? n"Enemy1610_Before" : n"Enemy1610_After");
		// Cannot travel between maps until defeated
		EnableCollisionFromFindTag(n"Travel2100", bDefeat1610, bSetHidden:true);
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// MIA_4_024_11"All-out battle with Ozen"(M19)
		if(Chr4024_IsActive(1))
		{
			OnExecEvent(n"Chr402410_C020_Seq");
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
		// MIA_3_019_50First encounter with Interference Device 2
		if(EnemyInterferer2 != nullptr) EnemyInterferer2.Show();

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// MIA_3_019_50First encounter with Interference Device 2
		if(EnemyInterferer2 != nullptr) EnableCollisionFromFindTag(n"EvOverlap_S301950");
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_3_019_50First encounter with Interference Device 2
		if(EnemyInterferer2 != nullptr && CallEvNo == 301950) OnExecEvent(n"Sub301950_Seq");
		// MIA_9_081_10Encounter 1
		// MIA_9_081_20Encounter 2
		// MIA_9_081_30Encounter 3
		// MIA_9_081_40Encounter 4
		// MIA_9_081_50Encounter 5
		else if(true
			&& CallEvNo >= 908110 && CallEvNo <= 908150
			&& IsEvCleared(EEventValue::SUB_CAVE_RAIDER)
		) {
			EncountID = (CallEvNo - 908100) / 10;
			OnExecEvent(n"Extra9081x0_BattleStart");
		}

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_3_019_50First encounter with Interference Device 2
			 if(SeqNo == 301950) OnExecEvent(n"Sub301950_BattleStart");
		// MIA_3_019_51Battle with Interference Device 2 ended
		else if(SeqNo == 301951) OnExecEvent(n"Sub301951_BattleEnd");
		// MIA_4_024_11"All-out battle with Ozen"(M19)
		else if(SeqNo == 402411) OnExecEvent(n"Chr402410_BattleStart");
		// MIA_4_024_20Lost the battle against serious Ozen
		else if(SeqNo == 402420) OnExecEvent(n"Chr402420_C004_Adv");
		// MIA_4_024_30Victory against serious Ozen
		else if(SeqNo == 402430) OnExecEvent(n"Chr402430_C009_Adv");
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_3_019_51Battle with Interference Device 2 ended
		if(Tag == n"Sub3019") OnExecEvent(n"Sub301951_Seq");
		// MIA_4_024_11"All-out battle with Ozen"(M19)
		else if(Tag == n"Chr402410" && Chr4024_IsActive(1)) OnExecEvent(n"Chr402430_C001_Seq");
		// MIA_9_081_10Encounter 1
		// MIA_9_081_20Encounter 2
		// MIA_9_081_30Encounter 3
		// MIA_9_081_40Encounter 4
		// MIA_9_081_50Encounter 5
		else if(false
			|| Tag == n"Extra908110"
			|| Tag == n"Extra908120"
			|| Tag == n"Extra908130"
			|| Tag == n"Extra908140"
			|| Tag == n"Extra908150"
		) {
			++ KillCount;
			if(KillCount >= 3) OnExecEvent(n"Extra9081x0_BattleEnd");
		}
	}
	//*************************************************************************
	//	Death
	//*************************************************************************
	bool OnDeathEvent(const int EvNo) override
	{
		if(Chr4024_IsActive(1))
		{
			OnExecEvent(n"Chr402420_C001_Seq");
			return true;
		}
		return false;
	}
//*****************************************************************************
//	MIA_3_019 Subquest arc: Legendary robot (interference device)
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_019_50First encounter with Interference Device 2
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play appearance sequence
	//-------------------------------------------------------------------------
	void Sub301950_Seq()
	{
		Adv.RemoveCaution(301950);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_3_019_50", 301950);

		// After sequence play Sub301950_BattleStart to
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Sub301950_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.ReplayGameBgm(9);	// generic battle

		// Delete event interference device 2
		Adv.DestroyPreloadActor(EnemyInterferer2);
		EnemyInterferer2 = nullptr;

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_S3019");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		Adv.WarpPlayer(n"EvPos_S301950_Player");

		ShowBossWall(n"BossField_S3019");

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_3_019_51Battle with Interference Device 2 ended
	//*************************************************************************
	void Sub301951_Seq()
	{
		if(!IsAliveAndIdle()) return;

		GameInst().GetFlagManager().CollectMonsterInfo(1610);
		Adv.SequenceSetup(FadeOutSpeed: 0.25f);

		Adv.WarpPlayer(n"EvPos_S301951_Player");

		// Map20,21Open entrance to
		UnloadEnemiesLevel("_S3019");

		// Play sequence
		Adv.DirectPlaySequence("SEQ_MIA_3_019_51", 301951);

		// After sequence play Sub301951_BattleEnd to
	}
	//-------------------------------------------------------------------------
	//	Battle end
	//-------------------------------------------------------------------------
	void Sub301951_BattleEnd()
	{
		auto Ctrl = Adv.OnBeginEvent(false);

		// Defeated Interference Device 2
		SetEvFlag(EEventFlag::DEFEAT_ENEMY_1610);

		// 21show the entrance hole to
		Adv.RemoteEvent(n"Enemy1610_After");
		EnableCollisionFromFindTag(n"Travel2100", true, bSetHidden:true);

		// Quest achieved: Moon Whistle Trial
		Adv.QuestAchieved(47);

		Adv.FadeIn();
		Msg(9001017); // [Information] The survey of Heaven's Great Waterfall should be enough now. Let's go back to report.

		// MIA_2_007_60 to
		SetEventNo(200760);

		// Update event state
		UpdateEvent();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_024 Character Quest arc: Seeker Camp 6
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_024_11"All-out battle with Ozen"(M19)
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Seeker Camp, Ozen's private room
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Ozen in the private room, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C020~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr402410_C020_Seq()
	{
/*
		Msg(4024017); // [Unmovable Sovereign Ozen] Here, no matter how hard you go at it, it won't break, so rest easy.
		Msg(4024018); // [Unmovable Sovereign Ozen] Mind you, I won't guarantee anything about your body.
		Msg(4024019); // [Unmovable Sovereign Ozen] Well... even if you break, it's fine as long as you don't die.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4024017, 4024019);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::STOP, true, -1.f);
		Adv.DirectPlaySequence("SEQ_MIA_4_024_10", 402411);

		// After sequence play Chr402410_BattleStart to
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Chr402410_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.ReplayGameBgm(39, 0.6f);	//VS Unmovable Sovereign Ozen

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_S4024");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		Adv.WarpPlayer(n"EvPos_C402420");

		ShowBossWall(n"BossField_S4024");

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Scenario control: confine to the map (required)
	//
	//	Seal off the map so they cannot leave this area.
	//	Because if they escape, the scenario falls apart.
	//*************************************************************************
	//*************************************************************************
	//	Scenario control: branch the scenario by win or loss against Ozen
	//
	//	For the battle with Ozen, after this, by victory or defeat
	//	Branch the scenario.
	//*************************************************************************
	//*************************************************************************
	//	MIA_4_024_20Lost the battle against serious Ozen
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 2nd Layer, Edge of the Great Pit
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you lose the battle against serious Ozen.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr402420_C001_Seq()
	{
/*
		Msg(1010030); // [Unmovable Sovereign Ozen] How very irredeemable.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1010030, 1010030);

		Adv.SequenceSetup(FadeOutSpeed: 2.f, bSkipBusyCheck: true);

		UnloadEnemiesLevel("_S4024");

		SetEvVal(EEventValue::CHR_MONITORING_BASE_6, 2);

		// HPrecovery
		ULibDebug::SetPlayerHp(GetPlayer().StatusManager.GetMaxLife());

		// Collapsed protagonist
		// Ozen looking down

		// Play sequence
		Adv.DirectPlaySequence("SEQ_MIA_4_024_20", 402420);

		// After sequence play Chr402420_C004_Adv to
	}
	//-------------------------------------------------------------------------
	//	C004~(ADV)
	//-------------------------------------------------------------------------
	void Chr402420_C004_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Ozen   = Ctrl.SpawnActor( 40, "0041Ozen");
		auto Marulk = Ctrl.SpawnActor(180, "0181Marulk");
		Ozen.PlayAnimNo = 0;
		Marulk.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.05f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam_C402420_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam_C402420_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Ozen);
		Ctrl.BindSwitcher(2, Marulk);

		// C004 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Ozen.NoLook(true);
		pause(); pause(); Adv.FadeIn();

		Msg(4024020); // [Unmovable Sovereign Ozen] That was easy...

		// C005 ---------------------------------------------------------------
		Ozen.PlayAnim(3).Facial("Idle.Amazed");

		Msg(4024021); // [Unmovable Sovereign Ozen] Looks like I expected too much. This was not enough for me.

		// C006 ---------------------------------------------------------------
		Ozen.Facial("Idle.BitterSmile");

		Msg(4024022); // [Unmovable Sovereign Ozen] Whatever.

		// C007 ---------------------------------------------------------------
		Ozen.PlayAnim(0).Facial("Idle.Normal");

		Msg(4024023); // [Unmovable Sovereign Ozen] If you feel like it, come anytime. I'll take you on again.

		// C008 ---------------------------------------------------------------
		Ozen.Facial("Idle.Happy");

		Msg(4024024); // [Unmovable Sovereign Ozen] But I won't go easy.

		// C009 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Marulk.PlayAnim(3).Facial("Idle.Sad");

		Msg(4024025); // [Marulk] You can't... can you, Master.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		// Here, player control becomes available.
		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();

		// place name display
		Adv.PC.OpenMapNamePlate(Adv.PlayMapNo);
	}
	//*************************************************************************
	//	MIA_4_024_30Victory against serious Ozen
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 2nd Layer, Edge of the Great Pit
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you win the battle against serious Ozen.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr402430_C001_Seq()
	{
		if(!IsAliveAndIdle()) return;

		Adv.SequenceSetup(FadeOutSpeed: 0.5f);

		UnloadEnemiesLevel("_S4024");
/*
		Msg(4024034); // [Unmovable Sovereign Ozen] How about this?!
		Msg(4024035); // [Unmovable Sovereign Ozen] ...Hah, hah, I give up... I give up...
		Msg(4024036); // [Unmovable Sovereign Ozen] I admit defeat. Don't push an old person too hard.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4024034, 4024036);

		Adv.Wait(2.f);	//Leave a short pause

		// Play sequence
		Adv.DirectPlaySequence("SEQ_MIA_4_024_30", 402430);

		// After sequence play Chr402430_C009_Adv to
	}
	//-------------------------------------------------------------------------
	//	C009~(ADV)
	//-------------------------------------------------------------------------
	void Chr402430_C009_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Ozen   = Ctrl.SpawnActor( 40, "0041Ozen");
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo");
		auto Marulk = Ctrl.SpawnActor(180, "0181Marulk");
		auto Simred = Ctrl.SpawnActor(190, "0190Simred", false);
		auto Zapo   = Ctrl.SpawnActor(200, "0200Zapo",   false, -1.4f);
		auto Yelme  = Ctrl.SpawnActor(210, "0210Yelme",  false,  1.2f);
		Ozen.PlayAnimNo = 0;
		Marulk.PlayAnimNo = 0;
		Simred.PlayAnimNo = 2;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.05f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam_C402420_C1");
		Ctrl.CreateSwitcher(2, 11, n"EvPos99");
		Ctrl.CreateSwitcher(3, 11, n"EvCam_C402420_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Ozen);
		Ctrl.BindSwitcher(2, Jiruo);
		Ctrl.BindSwitcher(3, Marulk);
		Ctrl.BindSwitcher(3, Simred);
		Ctrl.BindSwitcher(3, Zapo);
		Ctrl.BindSwitcher(3, Yelme);

		// C009 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(43); // For field 3
		Ozen.Facial("Idle.Amazed");
		pause(); pause(); Adv.FadeIn();
		Ozen.PlayAnim(3);

		Msg(4024037); // [Unmovable Sovereign Ozen] When did you turn into a monster like this?

		// C010 ---------------------------------------------------------------
		Ozen.Facial("Idle.BitterSmile");

		Msg(4024038); // [Unmovable Sovereign Ozen] I thought someone like you would be easy to get, though...

		// C011 ---------------------------------------------------------------
		Ozen.Facial("Idle.Angry");

		Msg(4024039); // [Unmovable Sovereign Ozen] Nothing in this world goes as you wish. Honestly, every last one of them...

		// C012 ---------------------------------------------------------------
		// put Jiruo above black
		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut(1.f);
		Ctrl.SwitchCamera(2, false);

		// Set to daytime
		int AbyssTime = GetAbyssTime();
		Adv.SetAbyssTimeAndReset(11, 0);
		Ctrl.SetLightScaleToAllActor(0.2f);

		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012).Show();

		pause(); pause(); Adv.FadeIn(1.f);
		Adv.Wait(1.f);

		// C013 ---------------------------------------------------------------
		Adv.BlackFadeOut(1.f);
		// Process the still image
		// Event background: Lyza's picture
		auto Pic1019 = Ctrl.SpawnPicture(1019, true).Show();
		pause(); pause(); Adv.FadeIn(1.f);
		Adv.Wait(1.f);

		// C014 ---------------------------------------------------------------
		Adv.BlackFadeOut(1.f);
		Ctrl.DestroyPicture(Pic1012);
		Ctrl.DestroyPicture(Pic1019);

		// Restore the time
		Adv.SetAbyssTimeAndReset(AbyssTime / 100, AbyssTime % 10);
		Ctrl.SetLightScaleToAllActor(0.05f);

		// C015 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3, false);

		Marulk.Facial("Idle.Surprise_One");
		Adv.Wait(1.f);
		Adv.ResumeEnvSound();
		pause(); pause(); Adv.FadeIn();

		Marulk.PlayAnim(2);

		Msg(4024040); // [Marulk] M-Master...!?

		// C016 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Marulk));

		Zapo.PlayAnim(2, 0.f).Facial("Idle.Angry");
		Simred.Facial("Idle.Angry");
		Yelme.PlayAnim(2, 0.f).Facial("Idle.Angry");
		Ctrl.ExecSeq(SeqIn(Zapo), SeqIn(Simred, Ctrl.LookAtCamera()), SeqIn(Yelme, Ctrl.LookAtCamera()));

		Marulk.SetPos(-1.f);
		Ozen.SetPos(1.f, false);
		Ctrl.BindSwitcher(1, Marulk);
		Marulk.LookAt(Ozen).PlayAnim(2).Facial("Idle.Sad");
		Ozen.NoLook(true).PlayAnim(0, 0.f).Facial("Idle.BitterSmile");

		Msg(4024041); // [Subterranean Bandits] Ozen!!

		// C017 ---------------------------------------------------------------
		Msg(4024042); // [Unmovable Sovereign Ozen] Help me up...

		// C018 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Marulk.Show();
		Ozen.PlayAnim(3);

		Msg(4024043); // [Unmovable Sovereign Ozen] Ah, that really was good exercise.

		// C019 ---------------------------------------------------------------
		Ozen.Facial("Idle.Normal").LookAt(Marulk);

		Msg(4024044); // [Unmovable Sovereign Ozen] Now, I'm hungry. Let's go home...

		// C020 ---------------------------------------------------------------
		Marulk.PlayAnim(4, bLoop: false).Facial("Idle.Happy");
		Ozen.Facial("Idle.Normal");

		Msg(4024045); // [Marulk] Yes! Master! I'll get the meal ready right away.

		// C021 ---------------------------------------------------------------
		Marulk.Facial("Idle.Happy_EyeOpen");
		Ozen.Facial("Idle.Happy");

		Msg(4024046); // [Unmovable Sovereign Ozen] ...I want to eat meat.

		// C022 ---------------------------------------------------------------
		Marulk.PlayAnim(4, bLoop: false).Facial("Idle.Happy");
		Ozen.Facial("Idle.Normal");

		Msg(4024047); // [Marulk] Yes, Master!

		// C023 ---------------------------------------------------------------
		Marulk.Facial("Idle.Happy_EyeOpen");
		Ozen.Facial("Idle.Happy");

		Msg(4024048); // [Unmovable Sovereign Ozen] Also...I want stew as well.

		// C024 ---------------------------------------------------------------
		Marulk.PlayAnim(4, bLoop: false).Facial("Idle.Happy");
		Ozen.Facial("Idle.Normal");

		Msg(4024049); // [Marulk] Yes, Master!

		// C025 ---------------------------------------------------------------
		Marulk.Facial("Idle.Happy_EyeOpen");

		Msg(4024050); // [Unmovable Sovereign Ozen] And then...

		// C026 ---------------------------------------------------------------
		Marulk.PlayAnim(4, bLoop: false).Facial("Idle.Happy");

		Msg(4024051); // [Marulk] Yes, Master!

		Adv.MsgClose();

		// C027 ---------------------------------------------------------------
		Ctrl.BlackOut(true);

		// Unmovable Sovereign's cave raiding umbrella
		{
			auto Popup = Ctrl.SpawnPicture(2049, true);
			PlaySystemSe(49);
			Popup.In(true);
			MIAStatus::PlayerAddItem(3328, 1, true);
			auto MsgInfo = MIADatabase::GetEventMessage(9001035);
			MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, 3328);
			Adv.Msg(9001035, MsgInfo, LogParam: 3328);
			Popup.Out();
		}
		// Unmovable Sovereign Ozen's White Whistle
		{
			auto Popup = Ctrl.SpawnPicture(2051, true);
			PlaySystemSe(49);
			Popup.In(true);
			MIAStatus::PlayerAddItem(4623, 1, true);
			auto MsgInfo = MIADatabase::GetEventMessage(9001035);
			MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, 4623);
			Adv.Msg(9001035, MsgInfo, LogParam: 4623);
			Popup.Out();
		}
		// Thousand-Men Wedge
		{
			auto Popup = Ctrl.SpawnPicture(2025, true);
			PlaySystemSe(49);
			Popup.In(true);
			MIAStatus::PlayerAddItem(3039, 1, true);
			auto MsgInfo = MIADatabase::GetEventMessage(9001035);
			MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, 3039);
			Adv.Msg(9001035, MsgInfo, LogParam: 3039);
			Popup.Out();
		}

		Adv.MsgClose();
		Adv.BlackFadeOut();

//		Msg(4024052); // [Information] You can now choose the Unmovable Sovereign Ozen as your mentor!

		// Item encyclopedia(Curse-warding basket)
		Adv.GI.GetFlagManager().ObtainItemFlagOn(3017);

		// "Seeker Camp 6" cleared
		EvCleared(EEventValue::CHR_MONITORING_BASE_6);

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		// Player control becomes available here, and the series of quests is completed.
		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();

		// place name display
		Adv.PC.OpenMapNamePlate(Adv.PlayMapNo);
	}
//*****************************************************************************
//	MIA_9_090 Additional Quest arc: Encounter with a foreign Cave Raider
//*****************************************************************************
	//*************************************************************************
	//	MIA_9_081_10Encounter 1
	//	MIA_9_081_20Encounter 2
	//	MIA_9_081_30Encounter 3
	//	MIA_9_081_40Encounter 4
	//	MIA_9_081_50Encounter 5
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Extra9081x0_BattleStart()
	{
		auto Spawner  = FindTargetPoint(FName(FString::Printf("Encount9081%d0", EncountID)));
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

		ShowBossWall  (FName(FString::Printf("BossField_E9081%d0", EncountID)));
		Adv.WarpPlayer(FName(FString::Printf("EvPlayer_E9081%d0" , EncountID)));
		KillCount = 0;

		Adv.PlayGameBgm(9); // generic battle

		Adv.OnEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Battle end
	//-------------------------------------------------------------------------
	void Extra9081x0_BattleEnd()
	{
		if(!IsAliveAndIdle()) return;

		auto Spawner  = FindTargetPoint(FName(FString::Printf("Encount9081%d0", EncountID)));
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

}; // class DeepEvent19
