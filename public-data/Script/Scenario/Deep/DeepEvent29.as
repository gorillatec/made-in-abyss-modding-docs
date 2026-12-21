//*****************************************************************************
//	Map29 3rd Layer / Freezing Hot Mines
//
//	MIA_3_019 Subquest arc: Legendary robot (interference device)
//	MIA_3_021 Subquest arc: Scorching Survival
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;

class DeepEvent29 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_3_021_20Ominous earth rumble (scorching version)
	private		int				LastCallEvNo;		// Event number to call on overlap
	// MIA_3_019_60First encounter with Interference Device 3
	private		bool			bIsBattle = false;	// Battle
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// MIA_3_021"Scorching Survival"
		Adv.RemoteEvent(
			!Sub3021_IsActive(3) ? n"OnAreaOpen" : n"OnAreaClose"
		);

		// MIA_3_021_40Rescue team arrives at the scorching area
		if(Sub3021_IsActive(3))
		{
			// Add enemy sublevel loading
			LoadEnemiesLevel("_S3021");
			// Sublevel loading
			Adv.LoadSubLevels(SubLevelList);
		}

		// Map30Whether to open the entrance to
		bool bDefeat1620 = GetEvFlag(EEventFlag::DEFEAT_ENEMY_1620);
		Adv.RemoteEvent(!bDefeat1620 ? n"Enemy1620_Before" : n"Enemy1620_After");
		// Cannot travel between maps until defeated
		EnableCollisionFromFindTag(n"Travel3000", bDefeat1620, bSetHidden:true);
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// MIA_3_019_60First encounter with Interference Device 3
		if(Sub3019_IsActive(3) && !bIsBattle) EnableCollisionFromFindTag(n"EvOverlap_S301960", true, EMIACautionEnum::Main);
		else Adv.RemoveCaution(301960);

		// MIA_3_021_20Ominous earth rumble (scorching version)
		{
			bool Show302120 = Sub3021_IsActive(1);
			EnableCollisionFromFindTag(n"EvOverlap_S302120", Show302120, EMIACautionEnum::Sub);
			EnableCollisionFromFindTag(n"EvOverlap_S302121", Show302120, EMIACautionEnum::Sub);
			EnableCollisionFromFindTag(n"EvOverlap_S302122", Show302120, EMIACautionEnum::Sub);
		}
		// MIA_3_021_30Trapped in the scorching area
		EnableCollisionFromFindTag(n"EvOverlap_S302130", Sub3021_IsActive(2), EMIACautionEnum::Sub);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_3_019_60First encounter with Interference Device 3
		if(Sub3019_IsActive(3) && CallEvNo == 301960) OnExecEvent(n"Sub301960_Seq");
		// MIA_3_021_20Ominous earth rumble (scorching version)
		else if(true
			&& Sub3021_IsActive(1)
			&& (CallEvNo >= 302120 && CallEvNo <= 302122)
		) {
			LastCallEvNo = CallEvNo;
			OnExecEvent(n"Sub302120_Adv");
		}
		// MIA_3_021_30Trapped in the scorching area
		else if(Sub3021_IsActive(2) && CallEvNo == 302130) OnExecEvent(n"Sub302130_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_3_019_60First encounter with Interference Device 3
			 if(SeqNo == 301960) OnExecEvent(n"Sub301960_BattleStart");
		// MIA_3_019_61Battle with Interference Device 3 ended
		else if(SeqNo == 301961) OnExecEvent(n"Sub301961_BattleEnd");
		// MIA_3_021_30Trapped in the scorching area
		else if(SeqNo == 302130) OnExecEvent(n"Sub302130_FreePlay");
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_3_019_61Battle with Interference Device 3 ended
		if(Tag == n"Sub3019") OnExecEvent(n"Sub301961_Seq");
		// MIA_3_021_40Rescue team arrives at the scorching area
		else if(Tag == n"Sub302140" && Sub3021_IsActive(3))
		{
			if(Adv.CanClearQuest(66)) OnExecEvent(n"Sub302140_Adv");
		}
	}
//*****************************************************************************
//	MIA_3_019 Subquest arc: Legendary robot (interference device)
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_019_60First encounter with Interference Device 3
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play appearance sequence
	//-------------------------------------------------------------------------
	void Sub301960_Seq()
	{
		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_3_019_60", 301960);

		// After sequence play Sub301960_BattleStart to
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Sub301960_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.ReplayGameBgm(10); // for mid-boss battle
		UMIASingletonObject::GetInstance().bSoundfxMuted = false;

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_S3019");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		ShowBossWall(n"BossField_S3019");
		bIsBattle = true;

		Adv.WarpPlayer(n"EvPos_S301960_Player");

		// Update event state
		UpdateEvent();

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_3_019_61Battle with Interference Device 3 ended
	//*************************************************************************
	void Sub301961_Seq()
	{
		if(!IsAliveAndIdle()) return;

		// Play sequence
		Adv.SequenceSetup();

		GameInst().GetFlagManager().CollectMonsterInfo(1620);
		UnloadEnemiesLevel("_S3019");
		bIsBattle = false;

		Adv.DirectPlaySequence("SEQ_MIA_3_019_61", 301961);

		// After sequence play Sub301961_BattleEnd to
	}
	//-------------------------------------------------------------------------
	//	Battle end
	//-------------------------------------------------------------------------
	void Sub301961_BattleEnd()
	{
		auto Ctrl = Adv.OnBeginEvent(false);

		// Defeated Interference Device 3
		SetEvFlag(EEventFlag::DEFEAT_ENEMY_1620);

		Adv.WarpPlayer(n"EvPos_S301961_Player");

		// Map30Open entrance to
		Adv.RemoteEvent(n"Enemy1620_After");
		EnableCollisionFromFindTag(n"Travel3000", true, bSetHidden:true);

		Adv.ShowParty(true);
		Adv.FadeIn();
		// Settle quest: 3rd Layer Survey
		Adv.QuestClear(48);
		// Accept quest: 4th Layer Survey
		Adv.QuestOrders(49);

		// Update event state
		UpdateEvent();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		// Free play
		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent(false);
	}
//*****************************************************************************
//	MIA_3_021 Subquest arc: Scorching Survival
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_021_20Ominous earth rumble (scorching version)
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 3rd Layer, scorching area
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you come up to just before the scorching area.
	//*************************************************************************
	void Sub302120_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer();
		Player.OffsetYaw = 180.f;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightColorToAllActor(FLinearColor(0.739944f, 0.385304f, 0.392665f, 1.f));
		Ctrl.SetLightScaleToAllActor(0.3f);

		// Create switcher
		FName EvCam = FName(FString::Printf("EvCam_S%d_C1", LastCallEvNo));
		Ctrl.CreateSwitcher(1, 32, n"EvCam_S302120_C1");
		Ctrl.CreateSwitcher(2, 33, EvCam);

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		// While the protagonist is walking, a screen shake occurs.

		// RumbleSE
		auto AudioComp = Adv.PlaySe(EEventSE::Rumble_Loop);

		// Screen shake
		Adv.GetActiveCamera().Shake(1);
		Adv.PlayForceFeedback(EEventForceFeedback::EarthquakeS);
		Adv.Wait(1.f);
		Player.PlayAnim(2).Facial("Idle.Angry");
		Adv.Wait(1.f);
		Adv.GetActiveCamera().Shake(-1);
		if(AudioComp != nullptr) AudioComp.FadeOut(1.f, 0.f);	//SE FadeOut
		Adv.Wait(2.f);

		// C002 ---------------------------------------------------------------
		// Look around the protagonist's surroundings. Overhead pulled-back camera
		Ctrl.BindSwitcher(2, Player);
		Ctrl.SwitchCamera(2);
		Player.PlayAnim(11, bLoop: false);

		Msg(3021008); // [Information] A strong tremor in the Abyss gave you a bad feeling.
		Msg(3021009); // [Information] If we go any further, we should be careful.

		SetEvVal(EEventValue::SUB_BURNING_SURVIVAL, 2);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_3_021_30Trapped in the scorching area
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 3rd Layer, scorching area
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you arrive at the event trigger point in the scorching area.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Sub302130_Seq()
	{
		// Play sequence
		Adv.SequenceSetup();
		EnableCollisionFromFindTag(n"EvOverlap_S302130", false);
		Adv.DirectPlaySequence("SEQ_MIA_3_021_30", 302130);

		// After sequence play Sub302130_FreePlay to
	}
	//-------------------------------------------------------------------------
	//	Free play after playing the sequence
	//-------------------------------------------------------------------------
	void Sub302130_FreePlay()
	{
		auto Ctrl = Adv.OnBeginEvent();

		SetEvVal(EEventValue::SUB_BURNING_SURVIVAL, 3);

		// Get trapped
		Adv.RemoteEvent(n"OnAreaClose");

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_S3021");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		// Update event state
		UpdateEvent();

		pause(); pause(); Adv.FadeIn();

		Msg(3021010); // [Information] It seems the route we came through has been blocked by the collapse just now.
		Msg(3021011); // [Information] Until rescue comes, there is no choice but to endure the heat and survive here!

		// Accept quest: Scorching Survival
		Adv.QuestOrders(66);

		// Free play
		Adv.OnSaveAndEndEvent(false);
	}
	//*************************************************************************
	//	Game control: Scorching Survival game over process
	//
	//	During scorching survival, it will likely take the form of confining the player to the map, as above.
	//	Regarding the game-over process in this case,
	//	After the final specifications are decided, add lines if needed.
	//*************************************************************************
	//*************************************************************************
	//	MIA_3_021_40Rescue team arrives at the scorching area
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 3rd Layer, scorching area
	//	[Time]: Evening
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Immediately after the Scorching Survival clear is achieved, seamlessly
	//	 This event is expected to occur.
	//	 The intended image is that the set number of days has passed and it has become evening.
	//*************************************************************************
	void Sub302140_Adv()
	{
		if(!IsAliveAndIdle()) return;

		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo", false, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam_S302140_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.20f);

		pause(); pause(); Adv.FadeIn();

		Msg(3021012); // [Jiruo] ...{NAME}huh?

		// C002 ---------------------------------------------------------------
		Player.PlayAnim(2).Facial("Idle.Angry");
		Jiruo.Facial("Idle.Angry");
		Ctrl.ExecSeq(SeqIn(Jiruo, Player), SeqLookAt(Player, Jiruo));

		Msg(3021013); // [Jiruo] So you were held up in a place like this.

		// C003 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Adv.PlayBgm(31); // Heroic
		Jiruo.PlayAnim(8).Facial("Idle.Normal");

		Msg(3021014); // [Jiruo] If you mean the rubble on the collapsed path, I already moved it. You can get through now.

		// C004 ---------------------------------------------------------------
		Player.PlayAnim(0);
		Jiruo.PlayAnim(0);

		Msg(3021015); // [Jiruo] I had you take over, but there was still no report that the request was finished.
		Msg(3021016); // [Jiruo] So I came myself, to make the deadline.

		// C006 ---------------------------------------------------------------
		Jiruo.PlayAnim(7);

		Msg(3021017); // [Jiruo] So, have you finished the ecological survey?

		// C007 ---------------------------------------------------------------
		// Protagonist shakes head left and right.
		Adv.MsgClose();
		Player.PlayAnim(5, bLoop: false).Facial("Idle.Sad").WaitAnime().Facial("Idle.Normal");

		// C008 ---------------------------------------------------------------
		Jiruo.PlayAnim(0);

		Msg(3021018); // [Jiruo] I see...
		Msg(3021019); // [Jiruo] It can't be helped. The 2 of us will split up and do an ecological survey.

		// C010 ---------------------------------------------------------------
		// Protagonist nod performance.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Happy").WaitAnime();

		// C011 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C012 ---------------------------------------------------------------
		Player.PlayAnim(2, 0.f).Facial("Idle.Normal").NoLook(true);
		Jiruo.NoLook(true);
		Adv.TimeElapsed(2.f);
		Adv.Wait(0.5f);
		Player.LookAt(Jiruo);
		Jiruo.LookAt(Player).Facial("Idle.Happy");

		Msg(3021020); // [Jiruo] ...We managed to finish.

		// C013 ---------------------------------------------------------------
		Player.PlayAnim(0);
		Jiruo.Facial("Idle.Normal");

		Msg(3021021); // [Jiruo] That said, the deadline is cutting it close. I will return to the surface as is.

		// C014 ---------------------------------------------------------------
		Jiruo.PlayAnim(7);

		Msg(3021022); // [Jiruo] The work you needed to do ends here. After that, do as you like.

		// Settle quest: Scorching Survival
		Adv.QuestClear(66);
		// Settle quest: High-Temperature Region Ecology Survey
		Adv.QuestClear(65);

		// C015 ---------------------------------------------------------------
		// Jiruo's footstepsSE
		auto AudioComp = Adv.PlaySe(EEventSE::Foot_Dirt);
		Ctrl.ExecSeq(SeqOut(Jiruo));
		Adv.Wait(2.f);
		if(AudioComp != nullptr) AudioComp.FadeOut(0.2f, 0.f);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Is unlocked
		Adv.RemoteEvent(n"OnAreaOpen");

		// "Scorching Survival" cleared
		EvCleared(EEventValue::SUB_BURNING_SURVIVAL);
		EventStatus.EventCleared(140, true);

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	Scenario control: unlock the map
	//
	//	From the map where this Scorching Survival takes place, in some way
	//	Repair the collapsed route so it can be passed and you can get outside.
	//*************************************************************************

}; // class DeepEvent29
