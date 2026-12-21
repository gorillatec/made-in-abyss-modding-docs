//*****************************************************************************
//	Map03 1st Layer / Grand Bridge Way
//
//	MIA_2_004 "Deep" arc: Best Friend 3
//	MIA_3_028 Subquest arc: Companions
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;

class DeepEvent03 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_2_004_20"Get materials together with Tiare"
	private		UASPreloadActor		EnemyGokouge;	// Silkfang
	// MIA_3_028_20Cave Raider attacked by a Head-tail
	private		UASPreloadActor		TalkRaider;		// Solitary Cave Raider
	private		UASPreloadActor		EnemyTokage;	// Moloch lizard
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Before clearing the quest 2-person material search, forbid random silkfang placement
		if(!Adv.IsClearedQuest(39)) Adv.bStopRandomSpawn = true;

		// Quest 2-person material search accepted?
		if(Adv.HasOrderQuest(39))
		{
			// Silkfang
			EnemyGokouge = Adv.PreloadEnemyActor("1070Gokouge", n"EvEne_D200420", false);
		}
		// Hunting Party quest ordered?
		else if(Adv.HasOrderQuest(68))
		{
			// MIA_3_028_20Cave Raider attacked by a Head-tail
			if(Sub3028_IsActive(1))
			{
				// Solitary Cave Raider
				TalkRaider = Adv.PreloadTalkActor("0530SolitaryCaveRaider", "EV", n"EvPos_S302830", false);
				// Moloch lizard
				EnemyTokage = Adv.PreloadEnemyActor("1260Morokutokage", n"EvEne_S302830", false);
			}
			// Random placement prohibited
			Adv.bStopRandomSpawn = true;
		}
	}
	//*************************************************************************
	//	Update event state
	//*************************************************************************
	void UpdateEvent() override
	{
		//---------------------------------------------------------------------
		//	Setup character for conversation
		//---------------------------------------------------------------------
		// Quest 2-person material search accepted?
		if(Adv.HasOrderQuest(39) && EnemyGokouge != nullptr)
		{
			EnemyGokouge.Show();
		}
		// MIA_3_028_20Cave Raider attacked by a Head-tail
		else if(Sub3028_IsActive(1))
		{
			// Idle holding a pickaxe
			TalkRaider.Show().PlayAnim(6, 0.f);
			EnemyTokage.Show();
		}

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// Solitary Cave Raider's exclamation mark settings
		if(TalkRaider != nullptr) TalkRaider.ShowCaution(EventStatus.GetCautionType(3, 530), false);

		// Quest 2-person material search accepted?
		if(Adv.HasOrderQuest(39)) EnableCollisionFromFindTag(n"EvOverlap_D200420", true);
		// MIA_3_028_20Cave Raider attacked by a Head-tail
		else if(Sub3028_IsActive(1)) EnableCollisionFromFindTag(n"EvOverlap_S302820", true, EMIACautionEnum::Sub);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// Quest 2-person material search accepted?
		if(Adv.HasOrderQuest(39))  OnExecEvent(n"Deep200420_BattleStart");
		// MIA_3_028_20Cave Raider attacked by a Head-tail
		else if(CallEvNo == 302820 && Sub3028_IsActive(1)) OnExecEvent(n"Sub302820_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_3_028_20Cave Raider attacked by a Head-tail
		if(SeqNo == 302820) Sub302820_BattleStart();
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_2_004_20"Get materials together with Tiare"
			 if(EvNo == 200420 && Tag == n"Deep200420") OnExecEvent(n"Deep200420_Adv");
		// MIA_3_028_30Battle with the Head-tail ended
		else if(Tag == n"Sub302830") OnExecEvent(n"Sub302830_Adv");
	}
//*****************************************************************************
//	MIA_2_004 "Deep" arc: Best Friend 3
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_004_20"Get materials together with Tiare"
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer, somewhere (where the Silkfang is?)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Right after defeating the specified primeval creature and obtaining the material,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Deep200420_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		DestroyActorFromFindTag(n"EvOverlap_D200420");

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.ReplayGameBgm(36);

		// Delete event silkfang
		Adv.DestroyPreloadActor(EnemyGokouge);
		EnemyGokouge = nullptr;

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_D200420");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		ShowBossWall(n"BossField_D200420");

		Adv.OnEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Adv
	//-------------------------------------------------------------------------
	void Deep200420_Adv()
	{
		if(!IsAliveAndIdle()) return;
		auto Ctrl = Adv.OnBeginEvent(true, false, true);

		UnloadEnemiesLevel("_D200420");

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Tiare  = Ctrl.SpawnActor(380, "0381Tiare", true, 1.f);
		Tiare.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_D200420_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Tiare);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Tiare, true);
		Tiare.LookAt(Player).Facial("Idle.Happy_EyeOpen");
		Adv.Wait(0.5);
		Adv.PlayBgm(31); // Heroic
		pause(); pause(); Adv.FadeIn();

		// Popup: silkfang thread(4909)
		auto Pic2041 = Ctrl.SpawnPicture(2041, true).In();

		Msg(2004031); // [Tiare] ...Way to go,\n{NAME}.

		Tiare.Facial("Idle.Happy");

		Msg(2004032); // [Tiare] Mission accomplished!

		Tiare.Facial("Idle.Happy_EyeOpen");

		Msg(2004033); // [Tiare] Let's hurry back and report to the Leader.

		// Quest achieved: 2-Person Material Search
		Adv.QuestAchieved(39);
		// Add item: silkfang thread
		MIAStatus::PlayerAddItem(4909, 1, true);

		// MIA_2_004_30 to
		SetEventNo(200430);

		// To Belchero Orphanage
		Adv.OnChangeMap(80);
	}
//*****************************************************************************
//	MIA_3_028 Subquest arc: Companions
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_028_20Cave Raider attacked by a Head-tail
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//
	//	[Location]: Abyss 1st Layer, somewhere
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 It is assumed this event occurs when the player moves there under player control.
	//*************************************************************************
	void Sub302820_Seq()
	{
/*
		Msg(3028005); // [Lone Cave Raider] ...Tch! So I messed up!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklog(3028005);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_3_028_20", 302820);

		// After sequence play Sub302820_BattleStart to
	}
	//*************************************************************************
	//	Scenario control: confine to the map
	//
	//	If needed, seal the map so you cannot leave this area.
	//*************************************************************************
	void Sub302820_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.ReplayGameBgm(9);	// generic battle

		// Delete the event Lone Cave Raider and Moloch lizard
		Adv.DestroyPreloadActor(TalkRaider);
		Adv.DestroyPreloadActor(EnemyTokage);
		TalkRaider = EnemyTokage = nullptr;

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_S302820");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		SetEvVal(EEventValue::SUB_FRIEND, 2);

		ShowBossWall(n"BossField_S302830");

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_3_028_30Battle with the Head-tail ended
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//
	//	[Location]: Abyss 1st Layer, somewhere
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When the battle with the Moloch lizard (provisional) ends, this event occurs.
	//*************************************************************************
	void Sub302830_Adv()
	{
		if(!IsAliveAndIdle()) return;
		auto Ctrl = Adv.OnBeginEvent();

		UnloadEnemiesLevel("_S302820");

		// Quest achieved: Hunting Party
		Adv.SetQuestValue(68);
		Adv.QuestAchieved(68);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto SolitaryCaveRaider = Ctrl.SpawnActor(530, "0530SolitaryCaveRaider", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvCam_S302830_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, SolitaryCaveRaider);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(SolitaryCaveRaider, true).PlayAnim(2, 0.f).Facial("Idle.Angry");
		SolitaryCaveRaider.LookAt(Player, true);

		Adv.PlayBgm(31); // Heroic

		pause(); pause(); Adv.FadeIn();
		SolitaryCaveRaider.PlayAnim(3).Facial("Idle.Happy");

		Msg(3028006); // [Lone Cave Raider] You saved me!

		// C002 ---------------------------------------------------------------
		Player.PlayAnim(0).Facial("Idle.Normal");
		SolitaryCaveRaider.PlayAnim(0).Facial("Idle.Angry");

		Msg(3028007); // [Lone Cave Raider] I meant to take that Head-tail down nice and easy, but...
		Msg(3028008); // [Lone Cave Raider] Ah, I blew it! I messed up at the crucial moment.

		// C004 ---------------------------------------------------------------
		SolitaryCaveRaider.Facial("Idle.Angry");

		Msg(3028009); // [Lone Cave Raider] Are you a Cave Raider belonging to Belchero Orphanage?

		// C005 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C006 ---------------------------------------------------------------
		SolitaryCaveRaider.PlayAnim(1).Facial("Idle.Happy");

		Msg(3028010); // [Lone Cave Raider] I see. That orphanage has a lot of talent.

		// C007 ---------------------------------------------------------------
		SolitaryCaveRaider.PlayAnim(0).Facial("Idle.Normal");

		Msg(3028011); // [Lone Cave Raider] If I recall, the instructor there was named Jiruo. His teaching must be good.
		Msg(3028012); // [Lone Cave Raider] Are you going to the orphanage to report now?

		// C009 ---------------------------------------------------------------
		SolitaryCaveRaider.PlayAnim(1).Facial("Idle.Happy");

		Msg(3028013); // [Lone Cave Raider] In that case, I'll go thank them for sending backup, too.

		Adv.MsgClose();
		Adv.MuteEnvSound();
		Ctrl.BlackOut(true);
		Adv.Wait(1.f);

		Msg(9001020); // [Information]{NAME}decided to return to Belchero Orphanage with Octavio to report.

		SetEvVal(EEventValue::SUB_FRIEND, 3);

		// Encyclopedia Octavio
		ReleaseCharacter(530, 0);

		// To Belchero Orphanage
		Adv.OnChangeMap(80);
	}

}; // class DeepEvent03
