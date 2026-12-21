//*****************************************************************************
//	Map05 1st Layer / Twin Falls
//
//	MIA_3_014 Subquest arc: Forgotten Item 1
//	MIA_4_036 Character quest arc: Master and Disciple
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent05 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// MIA_3_014_20After lost item recovery
		if(Sub3014_IsActive(2)) EnableCollisionFromFindTag(n"EvOverlap_S301420", true, EMIACautionEnum::Sub);
		EnableCollisionFromFindTag(n"EvLostAndFound", Sub3014_IsActive(2), bSetHidden: true);

		// MIA_4_036_20Jiruo evaluates the cave raid
		if(Chr4036_IsActive(1)) EnableCollisionFromFindTag(n"EvOverlap_C403620", true, EMIACautionEnum::Sub);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_3_014_20After lost item recovery
			 if(CallEvNo == 301420 && Sub3014_IsActive(2)) OnExecEvent(n"Sub301420_Adv");
		// MIA_4_036_20Jiruo evaluates the cave raid
		else if(CallEvNo == 403620 && Chr4036_IsActive(1)) OnExecEvent(n"Chr403620_C001_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_4_036_20Jiruo evaluates the cave raid
		if(MapNo != 500 && Chr4036_IsActive(1))
		{
			InformationEvent(9001002, Overlaped); // [Information] Let's go to the ! location!
			return true;
		}

		return false;
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_4_036_20Jiruo evaluates the cave raid
			 if(SeqNo == 403620) OnExecEvent(n"Chr403620_C005_Adv");
		else if(SeqNo == 403621) OnExecEvent(n"Chr403620_FreePlay");
	}
//*****************************************************************************
//	MIA_3_014 Subquest arc: Forgotten Item 1
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_014_20After lost item recovery
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 1st Layer - *Undecided*
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	When you find the item ***Undecided*** in a specific section, the next event occurs.
	//*************************************************************************
	void Sub301420_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EnableCollisionFromFindTag(n"EvOverlap_S301420", false, bSetHidden:true);

		// Character loading
		auto Player = Ctrl.SpawnPlayer();

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_S301420_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// Popup: Father's keepsake(Unscratched music box)
		auto Pic2030 = Ctrl.SpawnPicture(2030, true).In();

		Msg(3014011); // [Information] You found the indicated item. Let's go hand it to Kanoa, who requested it, right away.

		Pic2030.Out();

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Add item: music box
		MIAStatus::PlayerAddItem(4914, 1, true);

		SetEvVal(EEventValue::SUB_LOST_AND_FOUND, 3);

		// Update event state
		UpdateEvent();

		// The next event occurs when you go to Kanoa and talk to them.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_036 Character quest arc: Master and Disciple
//*****************************************************************************
	//*************************************************************************
	//	Scenario control: Jiruo evaluates cave raiding
	//
	//	From here on, the protagonist does "mining" or fights "primeval creatures",
	//	By continuing certain actions inside the Abyss, Jiruo's evaluation is decided.
	//	After some cave raiding, the next event occurs.
	//*************************************************************************
	//*************************************************************************
	//	MIA_4_036_20Jiruo evaluates the cave raid
	//
	//	[Condition]: [Red Whistle] (Apprentice) -> Can dive to the 1st Layer
	//			 or
	//			 [Blue Whistle] (full-fledged) -> can dive as far as the 2nd Layer
	//	The following quests are cleared
	//	·DeepArc main <<MIA_2_003_80" Return to the Orphanage
	//	The following quests are not cleared
	//	·DeepArc main <<MIA_2_007_50" Accept the Moon Whistle promotion quest
	//
	//	[Location]: Abyss 1st Layer, *Unspecified*
	//			 or
	//			 Abyss 2nd Layer, *unspecified*
	//	[time]: unspecified
	//	[weather]: unspecified
	//
	//	Note: When the process called Jiruo's evaluation reaches the specified value,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr403620_C001_Seq()
	{
/*
		Msg(4036008); // [Jiruo] ...All right. I mostly understand.
		Msg(4036009); // [Jiruo] I'll change the location a little. Follow me.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4036008, 4036009);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::STOP, true, 1.f, 0.075f);
		Adv.DirectPlaySequence("SEQ_MIA_4_036_20", 403620);

		// After sequence play Chr403620_C005_Adv to
	}
	//-------------------------------------------------------------------------
	//	C005~(ADV)
	//-------------------------------------------------------------------------
	void Chr403620_C005_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent(EnvVolume: 0.075f);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam_C403620_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Jiruo, true);
		Jiruo.LookAt(Player, true);

		// Note: The following process branches by condition and displays only one.

// ToDo Jiruo's evaluation
		int sel = 0;

		// (1) If cave raiding is judged a high evaluation
		if(sel == 0)
		{
			pause(); pause(); Adv.FadeIn(1.5f);

			Msg(4036010); // [Jiruo] I've been studying your cave raiding. You're not that bad.

			Player.Facial("Idle.Happy");
			Jiruo.PlayAnim(8);

			Msg(4036011); // [Jiruo] You seem to have gotten the knack of it in your own way.
		}
		// (2) If cave raiding is judged an average evaluation
		else if(sel == 1)
		{
			pause(); pause(); Adv.FadeIn(1.5f);

			Msg(4036012); // [Jiruo] I was watching your cave raiding, but, well, it's ordinary.
			Msg(4036013); // [Jiruo] I see nothing outstanding, but I can't call it hopeless either.
		}
		// (3) If cave raiding is judged an irredeemable evaluation
		else
		{
			Jiruo.Facial("Idle.Sad");
			pause(); pause(); Adv.FadeIn(1.5f);

			Msg(4036014); // [Jiruo] I've been studying your cave raiding.

			Player.Facial("Idle.Idle.Painful");
			Jiruo.PlayAnim(3).Facial("Idle.Sad_Close").NoLook();

			Msg(4036015); // [Jiruo] Irredeemable!

			Jiruo.PlayAnim(0).Facial("Idle.Normal").LookAt(Player);

			Msg(4036016); // [Jiruo] That one remark says it all. At this rate, we will have you return your whistle.
		}

		// Note: In any of the above cases (1), (2), or (3), join here.
		Player.PlayAnim(0).Facial("Idle.Normal");
		Jiruo.PlayAnim(0).Facial("Idle.Normal");

		Msg(4036017); // [Jiruo] ...As for my evaluation, that's about it.

		// Settle quest: Accompany Jiruo
		Adv.QuestClear(74);

		Adv.OnEndEvent(true, true);

		// C017~(Play sequence)
		Chr403620_C017_Seq();
	}
	//-------------------------------------------------------------------------
	//	C017~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr403620_C017_Seq()
	{
/*
		Msg(4036018); // [Jiruo] I'm going to head back now...
		Msg(4036019); // [Jiruo] Haah!
		Msg(4036020); // [Jiruo] Always keep part of your mind tense. Understood?
		Msg(4036021); // [Jiruo] That's... something my mentor taught me.
		Msg(4036022); // [Jiruo] Who teaches about cave raiding efficiently...
		Msg(4036023); // [Jiruo] ...If only I were a master who could do such things.
		Msg(4036024); // [Jiruo] Even so, how to handle a sudden situation like that was drilled into your body.
		Msg(4036025); // [Jiruo] It's the iron law to survive the Abyss.
		Msg(4036026); // [Jiruo] She really was an irredeemable mentor, but I'm still grateful she made me learn this.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4036018, 4036026);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::STOP, true, -1.f, 0.075f);
		Adv.DirectPlaySequence("SEQ_MIA_4_036_21", 403621);

		// Free play after playing the sequence
	}
	//-------------------------------------------------------------------------
	//	Free play after playing the sequence
	//-------------------------------------------------------------------------
	void Chr403620_FreePlay()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// "Master and Disciple" cleared
		EvCleared(EEventValue::CHR_JIRUO_MASTER);
		EventStatus.EventCleared(140, true);

		// Remove Jiruo from supporters
		Adv.DelEventSupporter();

		// Update event state
		UpdateEvent();

		// Free play
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	Game control: this quest's reward
	//
	//	Currently, no particular reward is set for this quest, so
	//	Depending on the cave raiding evaluation, things like a skill-up, or Jiruo becoming your master
	//	or have him do so, I'd like to add some kind of gameplay effect.
	//*************************************************************************

}; // class DeepEvent05
