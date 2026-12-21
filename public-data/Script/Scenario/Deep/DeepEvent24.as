//*****************************************************************************
//	Map24 3rd Layer / Cold Heat Layer
//
//	MIA_3_020 Subquest arc: Extreme Cold Survival
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent24 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_3_020_10Eerie earth rumble (extreme cold version)
	// MIA_3_020_20Trapped in the frigid area
	// MIA_3_020_30Rescue team arrives at the extreme cold area
	private		UASPreloadActor		TalkOldRaider;		// Veteran Cave Raider
	private		UASPreloadActor		TalkRobustRaider;	// Burly Cave Raider
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// MIA_3_020"Extreme Cold Survival"
		switch(GetEvVal(EEventValue::SUB_FRIGID_SURVIVAL))
		{
			// Cleared
			case -1:
				Adv.RemoteEvent(n"OnRoomAfter");
				break;
			// Eerie ground rumble
			case 0:
			// Trapped in the frigid area
			case 1:
				Adv.RemoteEvent(n"OnRoomBefore");
				break;
			// Rescue team arrives at the extreme cold area
			case 2:
				Adv.RemoteEvent(n"OnRoomClose");
				// Add enemy sublevel loading
				LoadEnemiesLevel("_S3020");
				// Sublevel loading
				Adv.LoadSubLevels(SubLevelList);
				break;
		}

		// MIA_3_020_10Eerie earth rumble (extreme cold version)
		// MIA_3_020_20Trapped in the frigid area
		// MIA_3_020_30Rescue team arrives at the extreme cold area
		if(Sub3020_IsActive(0) || Sub3020_IsActive(1) || Sub3020_IsActive(2))
		{
			TalkOldRaider	 = Adv.PreloadTalkActor("0540OldCaveRaider"	  , "Ev", n"EvPos_S302032", false);
			TalkRobustRaider = Adv.PreloadTalkActor("0550RobustCaveRaider", "Ev", n"EvPos_S302031", false);
		}
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// MIA_3_020_10Eerie earth rumble (extreme cold version)
		if(Sub3020_IsActive(0))
		{
			EnableCollisionFromFindTag(n"EvOverlap_S302010", true, EMIACautionEnum::Sub);
		}
		// MIA_3_020_20Trapped in the frigid area
		else if(Sub3020_IsActive(0) || Sub3020_IsActive(1))
		{
			EnableCollisionFromFindTag(n"EvOverlap_S302020", true, EMIACautionEnum::Sub);
		}
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_3_020_10Eerie earth rumble (extreme cold version)
			 if(Sub3020_IsActive(0) && CallEvNo == 302010) OnExecEvent(n"Sub302010_Adv");
		// MIA_3_020_20Trapped in the frigid area
		else if(Sub3020_IsActive(1) && CallEvNo == 302020) OnExecEvent(n"Sub302020_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Character conversation event
	//*************************************************************************
	bool CharaTalkEvent(const int EvNo, const int CharaID) override
	{
		// MIA_3_020_30Rescue team arrives at the extreme cold area
		if(TalkOldRaider != nullptr) return Sub302030_TalkEvent(CharaID);

		return false;
	}
	//*************************************************************************
	//	Special event
	//*************************************************************************
	bool OnExtraEvent(const int EvNo, const EExEventType EventType, const int ID) override
	{
		if(Super::OnExtraEvent(EvNo, EventType, ID)) return true;
		if(!Adv.bIsLevelInitialized) return false;

		// MIA_3_020_30Rescue team arrives at the extreme cold area
		if(EventType == EExEventType::QUEST_UPDATE && Adv.CanClearQuest(67))
		{
			OnExecEvent(n"Sub302030_Adv");
			return true;
		}

		return false;
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_3_020_20Trapped in the frigid area
		if(SeqNo == 302020) OnExecEvent(n"Sub302020_Adv");
	}
//*****************************************************************************
//	MIA_3_020 Subquest arc: Extreme Cold Survival
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_020_10Eerie earth rumble (extreme cold version)
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//			: or [Black Whistle] (Expert) or higher -> can dive as far as the 5th Layer
	//	[Location]: Abyss 3rd Layer, frigid area
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you come just before the frigid area.
	//*************************************************************************
	void Sub302010_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent(EnvVolume: 0.075f);

		// Character loading
		auto Player = Ctrl.SpawnPlayer();
		Player.OffsetYaw = 180.f;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 30, n"EvCam_S302010_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		// Screen shake
		auto AudioComp = Adv.PlaySe(EEventSE::Rumble_Loop);	// Ground rumble
		Adv.GetActiveCamera().Shake(2);
		Adv.PlayForceFeedback(EEventForceFeedback::EarthquakeL);
		Adv.Wait(1.f);
		Player.PlayAnim(6,0.3f).Facial("Idle.Surprise_One");
		Adv.Wait(1.f);
		Adv.GetActiveCamera().Shake(-1);
		if(AudioComp != nullptr) AudioComp.FadeOut(1.f, 0.f);	//SE FadeOut
		Adv.Wait(2.f);

		// C002 ---------------------------------------------------------------
		Msg(3020001); // [Information] A strong tremor in the Abyss gave you a bad feeling.

		Player.PlayAnim(2).Facial("Idle.Angry");

		Msg(3020002); // [Information] If we go any further, we should be careful.

		SetEvVal(EEventValue::SUB_FRIGID_SURVIVAL, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_3_020_20Trapped in the frigid area
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//			: or [Black Whistle] (Expert) or higher -> can dive as far as the 5th Layer
	//	[Location]: Abyss 3rd Layer, frigid area
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you arrive at the event trigger point in the extreme cold area.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Sub302020_Seq()
	{
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_3_020_20", 302020);
	}
	//-------------------------------------------------------------------------
	//	ADV
	//-------------------------------------------------------------------------
	void Sub302020_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent(EnvVolume: 0.075f);

		// Get trapped
		Adv.RemoteEvent(n"OnRoomClose");
		Adv.WarpPlayer(n"EvPos_S302020");

		// Character loading
		auto Player = Ctrl.SpawnPlayer();

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_S302020_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam_S302020_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);

		// C002 ---------------------------------------------------------------
// ToDo From the sequenceBGMcan't we carry it over?
		Adv.PlayBgm(36, 0.3f);	//Music playing in the sequence(Lowered volume)

		// Show that the passage they came through is blocked.
		Ctrl.SwitchCamera(2, false);
		Player.Facial("Idle.Angry");
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		// C003 ---------------------------------------------------------------
		Msg(3020003); // [Information] It seems the route we came through has been blocked by the collapse just now.

		// C004 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Player.PlayAnim(2);

		Msg(3020004); // [Information] Until rescue comes, there is no choice but to endure the cold and survive here!

		// Accept quest: Freezing Survival
		Adv.QuestOrders(67);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::SUB_FRIGID_SURVIVAL, 2);

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_S3020");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	Game control: Extreme Cold Survival game over process
	//
	//	During extreme cold survival, it will likely take the form of confining the player to the map, as above.
	//	Regarding the game-over process in this case,
	//	After the final specifications are decided, add lines if needed.
	//*************************************************************************
	//*************************************************************************
	//	MIA_3_020_30Rescue team arrives at the extreme cold area
	//
	// [Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//			: or [Black Whistle] (Expert) or higher -> can dive as far as the 5th Layer
	//	[Location]: Abyss 3rd Layer, frigid area
	//	[Time]: Evening
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Immediately after Extreme Cold Survival is cleared, seamlessly
	//	 This event is expected to occur.
	//	 The intended image is that the set number of days has passed and it has become evening.
	//*************************************************************************
	void Sub302030_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent(EnvVolume: 0.075f);

		UnloadEnemiesLevel("_S3020");

		// Release confinement
		Adv.RemoteEvent(n"OnRoomAfter");
		Adv.WarpPlayer(n"EvPos_S302020");

		// Character loading
		auto OldRaider    = Ctrl.SpawnActor(540, "0540OldCaveRaider"   , true ,  1.f);
		auto RobustRaider = Ctrl.SpawnActor(550, "0550RobustCaveRaider", true , -1.f);
		RobustRaider.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 31, n"EvCam_S302030_C1");
		Ctrl.CreateSwitcher(2, 12, n"EvCam_S302030_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, OldRaider);
		Ctrl.BindSwitcher(1, RobustRaider);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Ctrl.BindSwitcher(2, OldRaider);
		Ctrl.BindSwitcher(2, RobustRaider);
		OldRaider.LookAt(Ctrl.LookAtCamera(OldRaider.SwitchNo), true);
		RobustRaider.Facial("Idle.Happy").LookAt(Ctrl.LookAtCamera(RobustRaider.SwitchNo), true);

		// Event background: white flash
		auto Pic3015 = Ctrl.SpawnPicture(3015, true).Show();

		// RumbleSE
		Adv.PlayForceFeedback(EEventForceFeedback::Rockcollapse);
		Adv.PlaySe(EEventSE::Rock_Drop3);	// 51:Extreme cold confinement collapse3
		Adv.Wait(0.1f);
		Adv.PlaySe(EEventSE::Rock_Drop4);	// 51:Extreme cold confinement collapse4
		Adv.Wait(0.1f);
		Adv.PlaySe(EEventSE::Rock_Drop5);	// 51:Extreme cold confinement collapse5
		Adv.Wait(0.1f);
		Adv.PlaySe(EEventSE::Rock_Drop3);	// 51:Extreme cold confinement collapse3
		Adv.Wait(0.1f);
		Adv.PlaySe(EEventSE::Rock_Drop5);	// 51:Extreme cold confinement collapse5

		pause(); pause(); Adv.FadeIn();

		Adv.Wait(2.f);
		Pic3015.PlayAnim(0);

		Msg(3020005); // [Experienced Cave Raider] ...Oh! So you were trapped in here after all!

		// C002 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg(3020006); // [Burly Cave Raider] I'm glad we dug this place out just to be safe.

		// C003 ---------------------------------------------------------------
		RobustRaider.Facial("Idle.Normal");

		Msg(3020007); // [Burly Cave Raider] Hey, you over there!
		Msg(3020008); // [Burly Cave Raider] We made the collapsed route passable for us.

		// C005 ---------------------------------------------------------------
		RobustRaider.Facial("Idle.Happy");
		OldRaider.Facial("Idle.Happy");

		Msg(3020009); // [Burly Cave Raider] ...Hahaha! Getting trapped in a place like this must have been rough!

		// Settle quest: Extreme Cold Survival
		Adv.QuestClear(67);

		// "Extreme Cold Survival" cleared
		EvCleared(EEventValue::SUB_FRIGID_SURVIVAL);
		EventStatus.EventCleared();

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Show the rescue team on the map
		TalkOldRaider.Show();
		TalkRobustRaider.Show();
		Adv.StoreTalkActorShowFlag();

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.OnSaveAndEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Sub302030_TalkEvent(const int id)
	{
		// Rescue team
		OnExecEvent(n"Sub302030_Talk");
		return true;
	}
	//-------------------------------------------------------------------------
	//	Rescue team conversation
	//-------------------------------------------------------------------------
	void Sub302030_Talk()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto OldRaider	  = Ctrl.SpawnActor(540, "0540OldCaveRaider"   , true,  1.f);
		auto RobustRaider = Ctrl.SpawnActor(550, "0550RobustCaveRaider", true, -1.f);
		RobustRaider.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 12, n"EvCam_S302031_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, OldRaider);
		Ctrl.BindSwitcher(1, RobustRaider);

		Ctrl.SwitchCamera(1, false);
		OldRaider   .Facial("Idle.Happy").LookAt(Ctrl.LookAtCamera(OldRaider   .SwitchNo), true);
		RobustRaider.Facial("Idle.Happy").LookAt(Ctrl.LookAtCamera(RobustRaider.SwitchNo), true);
		pause(); pause(); Adv.FadeIn();

		Msg(3020009); // [Burly Cave Raider] ...Hahaha! Getting trapped in a place like this must have been rough!

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Scenario control: unlock the map
	//
	//	From the map where this Extreme Cold Survival takes place, in some way
	//	Repair the collapsed route so it can be passed and you can get outside.
	//*************************************************************************

}; // class DeepEvent24
