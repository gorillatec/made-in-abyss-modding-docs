//*****************************************************************************
//	Map28 3rd Layer / Rock Slide Hall
//
//	MIA_3_010 Subquest arc: Trap of the Abyss 2
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent28 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_3_010_10Find the stranded Moon Whistle Cave Raider
	// MIA_3_010_20Hand the splint to the Cave Raider
	private		UASPreloadActor		TalkRaider;		// Moon Whistle Cave Raider
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		if(false
			// MIA_3_010_10Find the stranded Moon Whistle Cave Raider
			|| Sub3009_IsActive(1)
			// MIA_3_010_20Hand the splint to the Cave Raider
			|| Sub3009_IsActive(2)
		) {
			TalkRaider = Adv.PreloadTalkActor("0480MoonWhistle", "Ev", n"EvPos_S301010");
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
		// MIA_3_010_10Find the stranded Moon Whistle Cave Raider
		// MIA_3_010_20Hand the splint to the Cave Raider
		if(TalkRaider != nullptr) 
		{
			// Adjust and check the injured leg #476
			TalkRaider.Show().Facial("Idle.Sleep").PlayAnim(6, 0.f);
		}

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// Moon Whistle Cave Raider's exclamation mark settings
		if(TalkRaider != nullptr) TalkRaider.ShowCaution(EventStatus.GetCautionType(28, 480), false);
		// Splint display control
		FindTargetPoint(n"S301020_Splint").SetActorHiddenInGame(!Sub3009_IsActive(2));

		// MIA_3_010_10Find the stranded Moon Whistle Cave Raider
			 if(Sub3009_IsActive(1)) EnableCollisionFromFindTag(n"EvOverlap_S301010", true, EMIACautionEnum::Sub);
		// MIA_3_010_20Hand the splint to the Cave Raider
		else if(Sub3009_IsActive(2))
		{
			// Splint
			if(!Adv.CanClearQuest(61)) 
			{
				EnableCollisionFromFindTag(n"EvOverlap_S301020", true, EMIACautionEnum::Sub);
			}
			EnableCollisionFromFindTag(n"EvOverlap_S301010");
		}
	}
	//*************************************************************************
	//	Special event
	//*************************************************************************
	bool OnExtraEvent(const int EvNo, const EExEventType EventType, const int ID) override
	{
		if(Super::OnExtraEvent(EvNo, EventType, ID)) return true;
		if(!Adv.bIsLevelInitialized) return false;

		if(EventType == EExEventType::QUEST_UPDATE)
		{
			// MIA_3_010_20Hand the splint to the Cave Raider
			if(Adv.CanClearQuest(61)) EnableCollisionFromFindTag(n"EvOverlap_S301020", false);
		}

		return false;
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_3_010_10Find the stranded Moon Whistle Cave Raider
			 if(CallEvNo == 301010 && Sub3009_IsActive(1)) OnExecEvent(n"Sub301010_TalkRaider");
		// MIA_3_010_20Hand the splint to the Cave Raider
		else if(CallEvNo == 301010 && Sub3009_IsActive(2)) OnExecEvent(n"Sub301020_TalkRaider");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
//*****************************************************************************
//	MIA_3_010 Subquest arc: Trap of the Abyss 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_010_10Find the stranded Moon Whistle Cave Raider
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//			:MIA_3_009"Trap of the Abyss 1" already cleared
	//	[Location]: Abyss 3rd Layer - *Undecided* (around the middle to the latter half?)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you talk to a Moon Whistle Cave Raider.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Moon Whistle Cave Raider conversation
	//-------------------------------------------------------------------------
	void Sub301010_TalkRaider()
	{
		auto Ctrl = Adv.OnBeginEvent(EnvVolume: 0.1f);

		// Character loading
		auto Raider = Ctrl.SpawnActor(480, "0480MoonWhistle");
		Raider.PlayAnimNo = 7; // Look up with injured leg

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam_S301010_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Raider);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Raider.Facial("Idle.Painful"); // Adjustment and check #476-7
		pause(); pause(); Adv.FadeIn();

		Msg(3010001); // [Moon Whistle Cave Raider] ...Ah! Perfect timing!

		// C002 ---------------------------------------------------------------

		Msg(3010002); // [Moon Whistle Cave Raider] Sorry, but could you help me?
		Msg(3010003); // [Moon Whistle Cave Raider] Actually, I injured my leg and cannot walk alone.
		Msg(3010004); // [Moon Whistle Cave Raider] To treat this, could you find something like a splint?

		// Accept quest: Let's Find a Splint
		Adv.QuestOrders(61);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::SUB_ABYSSAL_TRAP, 2);

		Adv.WarpPlayer(n"EvPlayer_S301010");

		// Encyclopedia Moon Whistle Cave Raider
		ReleaseCharacter(480, 0);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	NPC conversation "Moon Whistle Cave Raider"
	//*************************************************************************
	void Sub301011_TalkRaider()
	{
		auto Ctrl = Adv.OnBeginEvent(EnvVolume: 0.1f);

		// Character loading
		auto Raider = Ctrl.SpawnActor(480, "0480MoonWhistle");
		Raider.PlayAnimNo = 7; // Look up with injured leg

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam_S301010_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Raider);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Raider.Facial("Idle.Painful");
		pause(); pause(); Adv.FadeIn();

		Msg(3010005); // [Moon Whistle Cave Raider] Sorry, but could you find something like a splint?
		Msg(3010006); // [Moon Whistle Cave Raider] I injured my leg and cannot walk alone.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.WarpPlayer(n"EvPlayer_S301010");

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_3_010_20Hand the splint to the Cave Raider
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Abyss 3rd Layer - *Undecided* (around the middle to the latter half?)
	//	[Time]: Evening
	//	[Weather]: unspecified (sunny)
	//
	//	Note: While holding the "item for clearing" required for this quest,
	//	 When you talk to a Moon Whistle Cave Raider, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Moon Whistle Cave Raider conversation
	//-------------------------------------------------------------------------
	void Sub301020_TalkRaider()
	{
		// Do not have the "splint"
		if(!Adv.CanClearQuest(61))
		{
			Sub301011_TalkRaider();
			return;
		}

		auto Ctrl = Adv.OnBeginEvent(EnvVolume: 0.2f);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Raider = Ctrl.SpawnActor(480, "0480MoonWhistle");
		Raider.PlayAnimNo = 7; // Look up with injured leg

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam_S301010_C1");
		Ctrl.CreateSwitcher(2, 11, n"EvPos99");
		Ctrl.CreateSwitcher(3, 10, n"EvCam_S301010_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Raider);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Raider.Facial("Idle.Painful"); // Adjustment and check #476-7
		pause(); pause(); Adv.FadeIn();

		Msg(3010007); // [Moon Whistle Cave Raider] ...Oh! Thank you!

		// C002 ---------------------------------------------------------------

		Msg(3010008); // [Moon Whistle Cave Raider] With this, I should be able to treat my leg.
		Msg(3010009); // [Moon Whistle Cave Raider] Are you here to help?

		// C004 ---------------------------------------------------------------
		Raider.Facial("Idle.Normal");

		Msg(3010010); // [Moon Whistle Cave Raider] Thank you. I really appreciate it.

		// Settle quest: Let's Find a Splint
		Adv.QuestClear(61);
		Adv.StopBgm();

		// C005 ---------------------------------------------------------------
		Raider.Facial("Idle.Painful");

		Msg(3010011); // [Moon Whistle Cave Raider] ...Yeah, something like that. Wrap the bandage tight.

		// C006 ---------------------------------------------------------------
		Raider.PlayAnim(0, 1.f);
		Adv.Wait(1.0f);
		Raider.PlayAnim(4, bLoop: false);

		Msg(3010012); // [Moon Whistle Cave Raider] All right. With this, I can somehow walk even alone.

		// C007 ---------------------------------------------------------------
		Raider.Facial("Idle.Normal");

		Msg(3010013); // [Moon Whistle Cave Raider] ...It looks like it will get dark soon.
		Msg(3010014); // [Moon Whistle Cave Raider] How about we camp here today?

		// C009 ---------------------------------------------------------------
		// Protagonist nods

		// C010 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Raider.OffsetYaw = 10.f;

		// C011 ---------------------------------------------------------------
		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Raider);

		Raider.SetPos(-1.f);
		Player.SetPos(1.f);
		Player.LookAt(Raider, true).Show();
		Raider.LookAt(Player, true).StopAnim(0.f);

		Adv.Wait(1.f);
		Adv.PlayBgm(19); // 3rd Layer 2
		pause(); pause(); Adv.FadeIn();

		Raider.PlayAnim(4, bLoop: false);

		//Adjust and check delaying lip sync for Japanese only #38
		if(Adv.GI.Option.VoiceLanguage == 1) Raider.LipSyncDelay = 1.f;

		Msg(3010015); // [Moon Whistle Cave Raider] I see...
		Msg(3010016); // [Moon Whistle Cave Raider] So Marulk at Seeker Camp put out a search request for me.

		// C013 ---------------------------------------------------------------
		Raider.StopAnim().Facial("Idle.Happy");

		Msg(3010017); // [Moon Whistle Cave Raider] That child is truly kind, and a good kid.

		// C014 ---------------------------------------------------------------
		Raider.Facial("Idle.Normal");

		Msg(3010018); // [Moon Whistle Cave Raider] When you get back to Seeker Camp, pass my regards to Marulk.

		int sel = Choice(
			// [Choice 1] You aren't returning to Seeker Camp?
			3010019,
			// [Choice 2] You're going to continue cave raiding?
			3010020
		);

		// C015 ---------------------------------------------------------------
		// [Choice 1] You aren't returning to Seeker Camp?
		if(sel == 0)
		{
			Adv.PlayBgm(31); // Heroic
			Msg(3010021); // [Moon Whistle Cave Raider] I don't intend to return to Seeker Camp yet.
			Msg(3010022); // [Moon Whistle Cave Raider] Food and gear aren't a problem, and my leg has been treated. I can still dive.
		}
		// C017 ---------------------------------------------------------------
		// [Choice 2] You're going to continue cave raiding?
		else
		{
			Adv.PlayBgm(31); // Heroic
			Raider.PlayAnim(4, bLoop: false);

			Msg(3010023); // [Moon Whistle Cave Raider] Of course. I still plan to keep cave raiding.
			Msg(3010024); // [Moon Whistle Cave Raider] Thanks to you, I can walk on my own like this now.
		}

		// C019 ---------------------------------------------------------------
		Raider.NoLook();

		Msg(3010025); // [Moon Whistle Cave Raider] Hmm... I really did make Marulk worry.
		Msg_(3010026);// [Moon Whistle Cave Raider] ...

		// C021 ---------------------------------------------------------------
		Raider.PlayAnim(4, bLoop: false).LookAt(Player);

		Msg(3010027); // [Moon Whistle Cave Raider] ...Understood. As you say, let's return to Seeker Camp for now.

		// C022 ---------------------------------------------------------------
		// Protagonist nods
		Adv.StopBgm();
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C023 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C024 ---------------------------------------------------------------
		// No character
		Player.SetPos(0.f).Hide();
		Raider.SetPos(0.f);
		Ctrl.BindSwitcher(3, Player);
		Ctrl.BindSwitcher(2, Raider);
		Ctrl.SwitchCamera(3, false);
		Player.PlayAnim(0, 0.f).PlayAnim(11, bLoop: false).NoLook(true);
		Adv.SetAbyssTimeAndReset(6, 0);
		Adv.TimeElapsed();
		Adv.Wait(0.5f);

		// C025 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Player));

		Msg(3010028); // [Information] The next morning, when you woke, the Moon Whistle Cave Raider was nowhere to be seen.
		Msg(3010029); // [Information] Instead, two letters appear to have been left behind.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C026 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2, false);

		auto Pic1012 = Ctrl.SpawnPicture(1012).Show();

		Raider.StopAnim(0.f).NoLook(true);
		Adv.PlayBgm(31); // Heroic
		pause(); pause(); Adv.FadeIn();

		Msg(3010030); // [Left Letter] I intended to do as you said, but...
		Msg(3010031); // [Left Letter] Forgive me. I'm going to continue cave raiding.
		Msg(3010032); // [Left Letter] I wrote a letter addressed to Marulk, so it would help if you handed it to that child.
		Msg(3010033); // [Left Letter] Well then, I hope we meet again somewhere in the Abyss, both still alive.
		Msg(3010034); // [Letter Left Behind] But that wish may be in vain, and one may find the other's corpse.
		Msg(3010035); // [Letter Left Behind] When that time comes, I will mourn you... or you will mourn me. Let us make it so.

		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1012);

		// C032 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3, false);
		Player.StopAnim(0.f);
		pause(); pause(); Adv.FadeIn();

		// Popup: Letter addressed to Marulk(4905)
		auto Pic2033 = Ctrl.SpawnPicture(2033, true).In();	// Staging direction: Mail Balloon letter(4906)Corrected to

		Msg(3010036); // [Information] Received a letter addressed to Marulk.

		Pic2033.Out();

		// Quest achieved: Search Request
		Adv.QuestAchieved(60);
		// Accept quest: Moon Whistle's Left Letter
		Adv.QuestOrders(62);
		// Add item: Letter addressed to Marulk
		MIAStatus::PlayerAddItem(4905, 1, true);

		// C034 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.DestroyPreloadActor(TalkRaider);
		TalkRaider = nullptr;

		SetEvVal(EEventValue::SUB_ABYSSAL_TRAP, 3);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}

}; // class DeepEvent28
