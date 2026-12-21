//*****************************************************************************
//	Map08 1st Layer / Jumping Rock
//
//	MIA_2_003 "Deep" arc: Best Friend 2
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent08 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Is Unexplored Area Survey currently accepted?
		if(Adv.HasOrderQuest(34))
		{
			// Random placement prohibited
			Adv.bStopRandomSpawn = true;
		}
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		const int EvNo = GetEventNo();

		// --- Collision control
		// MIA_2_003_20"Encounter with a dangerous primeval creature"
		if(EvNo == 200320) EnableCollisionFromFindTag(n"EvOverlap_D200320", true, EMIACautionEnum::Main);

		// MIA_2_003_50Survival in an unexplored area, part 1
		// MIA_2_003_60Survival in an unexplored area, part 2
		if(EvNo >= 200350 && EvNo <= 200360)
		{
			bool bIsShowA = !BitGetEvVal(EEventValue::DEEP_RESEARCH_EXIT, 0);
			bool bIsShowB = !BitGetEvVal(EEventValue::DEEP_RESEARCH_EXIT, 1);

			EnableCollisionFromFindTag(
				n"EvOverlap_D200350", bIsShowA, EMIACautionEnum::Main, true, EvNo == 200350 ? 35 : 36
			);

			EnableCollisionFromFindTag(
				n"EvOverlap_D200360", bIsShowB, EMIACautionEnum::Main, true, EvNo == 200350 ? 35 : 36
			);
		}

		// --- Map control
		// MIA_2_003_50Survival in an unexplored area, part 1
		// MIA_2_003_60Survival in an unexplored area, part 2
		// MIA_2_003_70Search party arrives at the unexplored area
		Adv.RemoteEvent(EvNo <= 200370 ? n"ShowBlockRock" : n"HideBlockRock");
		if(EvNo >= 200350 && EvNo <= 200370)
		{
			EnableCollisionFromFindTag(
				n"EvOverlap_D200340", true, EMIACautionEnum::Main
			);
			Adv.RemoteEvent(n"HideBlockRock2");
		}
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_2_003_20"Encounter with a dangerous primeval creature"
		if(EvNo == 200320 && CallEvNo == 200320) OnExecEvent(n"Deep200320_Seq");
		// MIA_2_003_40Trapped in the unexplored area
		else if(EvNo >= 200350 && EvNo <= 200370 && CallEvNo == 200340)
		{
			InformationEvent(9001012); // [Information] The horncrier is still outside. You cannot leave here.
			return false;
		}
		// MIA_2_003_50Survival in an unexplored area, part 1
		// MIA_2_003_60Survival in an unexplored area, part 2
		else if(true
			&& (EvNo == 200350 || EvNo == 200360)
			&& (CallEvNo == 200350 || CallEvNo == 200360)
		) {
			if(CallEvNo == 200350)
			{
				BitSetEvVal(EEventValue::DEEP_RESEARCH_EXIT, 0);
			}
			else if(CallEvNo == 200360)
			{
				BitSetEvVal(EEventValue::DEEP_RESEARCH_EXIT, 1);
			}
			OnExecEvent(
				EvNo == 200350 ? n"Deep200350_Adv" : n"Deep200360_Adv"
			);
			return false;
		}

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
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
			// MIA_2_003_70Search party arrives at the unexplored area
			if(!Adv.IsClearedQuest(37) && Adv.CanClearQuest(37))
			{
				OnExecEvent(n"Deep200370_Adv");
				return true;
			}
		}
		// Craft and cooking complete
		else if(EventType == EExEventType::SYNTHESIZED && EvNo == 200370)
		{
			if(MIADatabase::IsCuisineItem( ID ))
			{
				// Quest achieved: Escape from the Unexplored Area 3
				Adv.QuestAchieved(37);
			}
		}

		return false;
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_2_003_20"Encounter with a dangerous primeval creature"
			 if(EvNo == 200320) Deep200330_Seq();
		// MIA_2_003_30Escape from dangerous primeval creatures
		else if(EvNo == 200330) Deep200340_Seq();
		// MIA_2_003_40Trapped in the unexplored area
		else if(EvNo == 200340) Deep200340_FreePlay();
	}
//*****************************************************************************
//	MIA_2_003 "Deep" arc: Best Friend 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_003_20"Encounter with a dangerous primeval creature"
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer, somewhere (near the unexplored area)
	//	[Time]: day
	//	[Weather]: unspecified (sunny). Fog or something might be interesting?
	//
	//	Note: When you arrive near the unexplored area, this event occurs.
	//	 MAP_08 2fIn front of the large triangular cave
	//*************************************************************************
	void Deep200320_Seq()
	{
		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_2_003_20");

		// After sequence play Deep200330_Seq to
	}
	//*************************************************************************
	//	MIA_2_003_30Escape from dangerous primeval creatures
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer, somewhere (near the unexplored area)
	//	[Time]: day
	//	[Weather]: unspecified (sunny). Fog or something might be interesting?
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 When the PC is moved under player control, this event
	//	 It is assumed that it will occur.
	//*************************************************************************
	void Deep200330_Seq()
	{
		// MIA_2_003_30 to
		SetEventNo(200330);
/*
		// MIA_2_003_30Escape from dangerous primeval creatures
		Msg(2003040); // [???] ...over here,{NAME}!
		Msg(2003041); // [Tiare] We can escape from here...!
		Msg(2003042); // [Tiare] ...Follow me!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2003040, 2003042);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_2_003_30");

		// After sequence play Deep200340_Seq to
	}
	//*************************************************************************
	//	MIA_2_003_40Trapped in the unexplored area
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer, somewhere (near the unexplored area)
	//	[Time]: day
	//	[Weather]: unspecified (sunny). Fog or something might be interesting?
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 When the PC is moved under player control, this event
	//	 It is assumed that it will occur.
	//*************************************************************************
	void Deep200340_Seq()
	{
		// MIA_2_003_40 to
		SetEventNo(200340);
/*
		Msg(2003043); // [Tiare] That was close! We were lucky...!
		Msg(2003044); // [Tiare] But this place... where is it?
		Msg(2003045); // [Tiare] Anyway, shall we look for an exit?
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2003043, 2003045);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::KEEP);
		Adv.DirectPlaySequence("SEQ_MIA_2_003_40");

		// After sequence play Deep200340_FreePlay to
	}
	//*************************************************************************
	//	Scenario control: confine to the unexplored area map
	//
	//	This "unexplored area" map, at this point, nowhere
	//	Keep it so one cannot get out. When the rescue event occurs,
	//	During the event, you will be forced outside the map.
	//	However, if possible, after the rescue they can move under player control
	//	want to set it up so.
	//	-> After the series of events, a new exit hole
	//	is created, or at a place that could not be climbed until then
	//	a rope ladder is hung, or what was blocking
	//	A barricade (like plants or rocks) is removed, for example.
	//*************************************************************************
	void Deep200340_FreePlay()
	{
		auto Ctrl = Adv.OnBeginEvent();

		Adv.WarpPlayer(n"EvPos_D200350");

		// Make Tiare a supporter
		Adv.AddEventSupporter(9);

		// MIA_2_003_50 to
		SetEventNo(200350);

		// Update event state
		UpdateEvent();

		Adv.PlayGameBgm();
		// Show the player and supporter
		Adv.ShowParty(true);
		pause(); pause(); Adv.FadeIn();

		// Accept quest: Escape from the Unexplored Area 1
		Adv.QuestOrders(35);

		// Free play
		Adv.OnSaveAndEndEvent(false);
	}
	//*************************************************************************
	//	Game control: become a 2-person party with best friend
	//
	//	From this point, assumed to become a 2-person party of the protagonist and Tiare.
	//*************************************************************************
	//*************************************************************************
	//	MIA_2_003_50Survival in an unexplored area, part 1
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer, unexplored area
	//	[Time]: Night
	//	[Weather]: unspecified (sunny)
	//
	//	Note: It is assumed this event occurs when time passes and it becomes night.
	//*************************************************************************
	void Deep200350_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Tiare  = Ctrl.SpawnActor(380, "0381Tiare", true , 1.f);
		Tiare.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_D200350_C1");
		Ctrl.CreateSwitcher(
			2,  0, !BitGetEvVal(EEventValue::DEEP_RESEARCH_EXIT, 1)
				? n"EvResearch_D200350" : n"EvResearch_D200360"
		);
		Ctrl.CreateSwitcher(3, 20, n"EvCam_D200350_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Tiare);

		// C000 ---------------------------------------------------------------
		// set to night
		Adv.SetAbyssTimeAndReset(20, 0);

		// Character brightness scale(in the cave/night)
		Ctrl.SetLightScaleToAllActor(0.5f);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Tiare, true).Facial("Idle.Sad");
		Tiare.LookAt(Player).Facial("Idle.Sad");
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();
		Adv.PlayBgm(32); // Mysterious
		Tiare.PlayAnim(5, 0.4f, bLoop: false);

		Msg(2003046); // [Tiare] ...It's night now, but we didn't find the exit.

		// C002 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Tiare.StopAnim().PlayAnim(15,0.4f).NoLook();

		Msg_(2003047);// [Tiare] ...

		// C003 ---------------------------------------------------------------
		Tiare.PlayAnim(0,0.4f).PlayAnim(11,0.4f, bLoop: false).Facial("Idle.Normal");

		Msg(2003048); // [Tiare] Today... I think we have no choice but to camp here.

		// C004 ---------------------------------------------------------------
		Tiare.StopAnim().LookAt(Player);
		Adv.StopBgm(2.0f);

		Msg(2003049); // [Tiare] For dinner, shall we make do with portable rations and nap in turns while keeping watch?

		// C005 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(1.f);

		// Settle quest: Escape from the Unexplored Area 1
		Adv.QuestClear(35);

		// C006 ---------------------------------------------------------------
//		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C007 ---------------------------------------------------------------
		// Bind to camera
		Player.SetPos(1.f);
		Tiare.SetPos(-1.f);
		Ctrl.BindSwitcher(3, Player);
		Ctrl.BindSwitcher(3, Tiare);
		Adv.PlayBgm(35); // sadness
		Ctrl.SwitchCamera(3, false);
		Tiare.StopAnim().PlayAnim(18).Facial("Idle.Happy").NoLook();
		Player.StopAnim(0.f).PlayAnim(24, 0.0f, bLoop: true).Facial("Idle.Sad_Close").NoLook(true);
		Adv.Wait(2.f);
		pause(); pause(); Adv.FadeIn();

		Msg(2003050); // [Tiare] I still can't believe it.
		Msg(2003051); // [Tiare] To think I'm really cave raiding in the Abyss...

		Adv.StopBgm(1.5f);
		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut(1.5f);

		// C008 ---------------------------------------------------------------
		// Bind to camera
		Player.SetPos(-1.f);
		Tiare.SetPos(1.f);
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Tiare);
		Ctrl.SwitchCamera(1, false);
		Tiare.LookAt(Player).PlayAnim(0).Facial("Idle.Normal");
		Player.LookAt(Tiare, true).PlayAnim(0,0.0f).Facial("Idle.Normal");
		Adv.PlayBgm(111); // sleep
		Adv.Wait(4.f);
		Adv.StopBgm(1.5f);
		Adv.ResumeEnvSound();
		pause(); pause(); Adv.FadeIn(2.f);

		Msg(2003052); // [Tiare] You're up already?
		Adv.PlayBgm(15);	// 1st Layer 3
		Msg(2003053); // [Tiare] I think it's still early for the shift change, though...

		// C009 ---------------------------------------------------------------
		Tiare.Facial("Idle.Normal");

		// Protagonist shakes head left and right
		Adv.MsgClose();
		Player.PlayAnim(5, bLoop: false).WaitAnime();

		// C010 ---------------------------------------------------------------
		Tiare.PlayAnim(11, bLoop: false).NoLook();

		Msg(2003054); // [Tiare] I see... You can't sleep well in a situation like this, can you...

		// C011 ---------------------------------------------------------------
		Tiare.StopAnim().PlayAnim(15);

		Msg_(2003055);// [Tiare] ...

		// C012 ---------------------------------------------------------------
		Tiare.PlayAnim(0).Facial("Idle.Angry").LookAt(Player);

		Msg(2003056); // [Tiare] Even after going through this, do you still mean to continue as a Cave Raider?

		// C013 ---------------------------------------------------------------
		Tiare.Facial("Idle.Normal");

		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C014 ---------------------------------------------------------------
		Tiare.PlayAnim(15);

		Msg(2003057); // [Tiare] Hmm... Why is that?

		// C015 ---------------------------------------------------------------
		// Protagonist, pondering

		int sel = Choice(
			// [Choice 1] I want to become a White Whistle!
			2003058,
			// [Choice 2] I want to reach the bottom of the Abyss!
			2003059
		);

		// C016 ---------------------------------------------------------------
		// [Choice 1] I want to become a White Whistle!
		if(sel == 0)
		{
			Adv.PlayBgm(31); // Heroic
			Player.Facial("Idle.Angry");
			Tiare.PlayAnim(6).Facial("Idle.Surprise_One");

			Msg(2003060); // [Tiare] I want to become a White Whistle...!?

			// C017 -----------------------------------------------------------
			Tiare.PlayAnim(0).Facial("Idle.Angry");

			Msg(2003061); // [Tiare] Does that mean you intend to aim for the bottom of the Abyss...?
		}
		// C018 ---------------------------------------------------------------
		// [Choice 2] I want to reach the bottom of the Abyss!
		else
		{
			Adv.PlayBgm(31); // Heroic
			Player.Facial("Idle.Angry");
			Tiare.PlayAnim(6).Facial("Idle.Surprise_One");

			Msg(2003062); // [Tiare] You wish to reach the bottom of the Abyss...!?

			// C019 -----------------------------------------------------------
			Tiare.PlayAnim(0).Facial("Idle.Angry");

			Msg(2003063); // [Tiare] Does that mean you want to become a White Whistle...?
		}

		// C020 ---------------------------------------------------------------
		Tiare.Facial("Idle.Normal");

		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C021 ---------------------------------------------------------------
		Tiare.PlayAnim(15).Facial("Idle.Angry").NoLook();

		Msg_(2003064);// [Tiare] ...

		// C022 ---------------------------------------------------------------
		Tiare.PlayAnim(0).LookAt(Player);

		Msg(2003065); // [Tiare] I see... Even though you're still a Red Whistle, you had a goal that big.

		// C023 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");

		Msg(2003066); // [Tiare] I didn't know. You're just like a girl named Riko.

		// C024 ---------------------------------------------------------------
		Player.PlayAnim(26, bLoop: false).Facial("Idle.Normal");
		Adv.Wait(2.f);
		Tiare.PlayAnim(4, bLoop: false).Facial("Idle.Normal");

		Msg(2003067); // [Tiare] Yeah, that's right. It's Senior Riko, the one Dorothea looks up to.
		Msg(2003068); // [Tiare] I heard that she used to be at our orphanage.

		// C026 ---------------------------------------------------------------
		Tiare.Facial("Idle.Happy");

		Msg(2003069); // [Tiare] I heard they set out for the bottom of the Abyss, taking only an amazing partner with them.

		// C027 ---------------------------------------------------------------
		Tiare.StopAnim().PlayAnim(15).Facial("Idle.Normal").NoLook();

		Msg(2003070); // [Tiare] Senior Riko left a little before we came to the orphanage, so...

		// C028 ---------------------------------------------------------------
		Tiare.PlayAnim(0).PlayAnim(5, bLoop: false).LookAt(Player);

		Msg(2003071); // [Tiare] It's a shame, but I haven't met them either.

		// C029 ---------------------------------------------------------------
		Tiare.Facial("Idle.Angry");

		Msg(2003072); // [Tiare] I've never told anyone until now, but...

		// C030 ---------------------------------------------------------------
		Tiare.PlayAnim(16, bLoop: false);

		Msg(2003073); // [Tiare] My goal is the same as yours.
		Msg(2003074); // [Tiare] I'll become a White Whistle and aim for the bottom of the Abyss...

		// C032 ---------------------------------------------------------------
		Tiare.Facial("Idle.Normal");

		Msg(2003075); // [Tiare] That is my wish.

		// C033 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);
		Adv.SetAbyssTimeAndReset(11, 0);

		// Character brightness scale(in the cave/daytime)
		Ctrl.SetLightScaleToAllActor(0.26f);

		// C034 ---------------------------------------------------------------
		Tiare.StopAnim();
		Adv.PlayBgm(15); // 1st Layer 3
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(2003076); // [Tiare] ...Good morning,{NAME}.
		Msg(2003077); // [Tiare] I've thought about all sorts of things for the future.

		// C036 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C037 ---------------------------------------------------------------
		Tiare.PlayAnim(15).NoLook();

		Msg(2003078); // [Tiare] We didn't come back for a whole night, so I think we're being treated as missing.

		// C038 ---------------------------------------------------------------
		Tiare.Facial("Idle.Angry");

		Msg(2003079); // [Tiare] But the Leader knows we were cave raiding around here, right? Thinking about that...

		// C039 ---------------------------------------------------------------
		Tiare.PlayAnim(0).PlayAnim(4, bLoop: false).LookAt(Player);

		Msg(2003080); // [Tiare] Surely, there's a high chance a search party will come this far.

		// C040 ---------------------------------------------------------------
		Tiare.PlayAnim(16, bLoop: false);

		Msg(2003081); // [Tiare] So until then, why don't the two of us work together and try to survive here?

		// C041 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Angry").WaitAnime();

		// C042 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Tiare.PlayAnim(4, bLoop: false).Facial("Idle.Happy");

		Msg(2003082); // [Tiare] Then let's do our best, trusting a search party will come,\n{NAME}.

		// Accept quest: Escape from the Unexplored Area 2
		Adv.QuestOrders(36);

		// MIA_2_003_60 to
		SetEventNo(200360);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_003_60Survival in an unexplored area, part 2
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer, unexplored area
	//	[Time]: Night
	//	[Weather]: unspecified (sunny)
	//
	//	Note: It is assumed this event occurs when time passes and it becomes night.
	//*************************************************************************
	void Deep200360_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent(false);
		Adv.Widget.EventBeltIn();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Tiare  = Ctrl.SpawnActor(380, "0381Tiare", true, 1.f);
		auto TiareB = Ctrl.SpawnActor(381, "0381Tiare", false);
		Tiare.PlayAnimNo = 0;
		TiareB.PlayAnimNo = 22;

		Adv.BlackFadeOut();
		Adv.Wait(1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_D200350_C1");
		Ctrl.CreateSwitcher(2, 11, n"EvPos99");
		Ctrl.CreateSwitcher(
			3,  0, !BitGetEvVal(EEventValue::DEEP_RESEARCH_EXIT, 1)
				? n"EvResearch_D200350" : n"EvResearch_D200360"
		);

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Tiare);
		Ctrl.BindSwitcher(1, TiareB);

		// C000 ---------------------------------------------------------------
		// set to night
		Adv.SetAbyssTimeAndReset(20, 0);

		// Character brightness scale(in the cave/night)
		Ctrl.SetLightScaleToAllActor(0.26f);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Tiare, true);
		Tiare.LookAt(Player, true);
		pause(); pause(); Adv.FadeIn();

		Msg(2003083); // [Tiare] It’s now the nightfall of our second day.
		Msg(2003084); // [Tiare] There probably won't be a search at night, so let's hope the rescue comes tomorrow.

		// C002 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C003 ---------------------------------------------------------------
		Tiare.Facial("Idle.Happy");

		Msg(2003085); // [Tiare] Then we have to prepare for camp.

		// Settle quest: Escape from the Unexplored Area 2
		Adv.QuestClear(36);

		// C004 ---------------------------------------------------------------
		Adv.StopBgm(1.5f);
		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);

		// C005 ---------------------------------------------------------------
		Tiare.Facial("Idle.Normal");
//		Adv.TimeElapsed();

		Adv.Wait(1.f);
		Adv.PlayBgm(29);	// Daily life 2
		pause(); pause(); Adv.FadeIn(1.f);

		Tiare.PlayAnim(4, bLoop: false);

		Msg(2003086); // [Tiare] ...Whenever I see you, you really look like you're enjoying cave raiding.

		// C006 ---------------------------------------------------------------
		Tiare.StopAnim().Facial("Idle.Angry");

		Msg(2003087); // [Tiare] Even in this situation, those feelings don't change?

		// C007 ---------------------------------------------------------------
		Tiare.Facial("Idle.Normal");

		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Happy").WaitAnime();

		// C008 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Tiare.Facial("Idle.Happy");

		Msg(2003088); // [Tiare] I guess this dream cannot be stopped.

		// C009 ---------------------------------------------------------------
		Tiare.Facial("Idle.Normal");

		Msg(2003089); // [Tiare] As I thought, you're someone possessed by the charm of the Abyss.

		// C010 ---------------------------------------------------------------
		Tiare.PlayAnim(5, bLoop: false);

		Msg(2003090); // [Tiare] But I... might be a little different from you.
		Msg(2003091); // [Tiare] Even while cave raiding like this, it still feels like I'm in a dream.

		// C012 ---------------------------------------------------------------
		Tiare.StopAnim().PlayAnim(18);

		Msg(2003092); // [Tiare] I'm worried that when I wake up, I might be in my usual bed...

		// C013 ---------------------------------------------------------------
		Tiare.PlayAnim(0).PlayAnim(5, bLoop: false).Facial("Idle.Happy");

		Msg(2003093); // [Tiare] Haha, isn't it strange?

		// C014 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut(1.5f);

		// C015 ---------------------------------------------------------------
		// The following process occurs only from the 2nd playthrough onward.
		// Merge into the 1st playthrough(MIA_Scenario1Playthrough /2Playthrough merge plan_210726.docx)
		// Do not show Detchuanga's form; their identity must be hidden.
		{
			Adv.PlayBgm(32);	// Mysterious
			Ctrl.SwitchCamera(2, false);

			// Set to daytime
			int AbyssTime = GetAbyssTime();
			Adv.SetAbyssTimeAndReset(11, 0);

			// Character brightness scale(in the cave/daytime)
			Ctrl.SetLightScaleToAllActor(0.26f);

			// Event background: black fill
			auto Pic1012 = Ctrl.SpawnPicture(1012, true).Show();
			Adv.TimeElapsed();

			Msg(2003094); // [???] So, Tiare? Do you like it?
			Msg(2003095); // [???] Ah, it's wonderful. How well it suits you.
			Msg(2003096); // [???] From now on, you will become one with the Abyss and create a new story.
			Msg(2003097); // [???] I'll just keep watching until the very end. The moment your life disappears...

			// C019 -----------------------------------------------------------
			Adv.MsgClose();

			// Here, Detchuanga's character is displayed. An evil smile?
			// I'd like the background shown in black.

			Adv.BlackFadeOut();
			Ctrl.DestroyPicture(Pic1012);
		}

		// When the blackout clears, it is already morning.
		Adv.SetAbyssTimeAndReset(11, 0);

		// Character brightness scale(in the cave/daytime)
		Ctrl.SetLightScaleToAllActor(0.26f);

		// C021 ---------------------------------------------------------------
		Player.Hide();
		Tiare.Hide();
		Ctrl.SwitchCamera(1, false);
		TiareB.Facial("Idle.Distress");
		Tiare.PlayAnim(0).Facial("Idle.Normal");
		Adv.ResumeEnvSound();
		pause(); pause(); Adv.FadeIn();

		Msg(2003098, 381); // [Tiare] ...Ugh!

		// C022 ---------------------------------------------------------------
		TiareB.Facial("Idle.Surprise_One");

		Msg(2003099, 381); // [Tiare] ...Hah, hah...

		// C023 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(TiareB));
		Player.Facial("Idle.Angry");
		Ctrl.ExecSeq(SeqIn(Player, Tiare), SeqIn(Tiare, Player));

		Msg(2003100); // [Tiare] Ah, sorry. It's all right,{NAME}.

		// C024 ---------------------------------------------------------------
		Tiare.PlayAnim(5, bLoop: false);

		Msg(2003101); // [Tiare] I had some kind of strange dream... It seems I was having a nightmare.
		Msg(2003102); // [Tiare] I can't really remember, but I feel it was something from long ago...

		Tiare.StopAnim().PlayAnim(1);

		Msg(2003103); // [Tiare] Come on, let's do our best today too, trusting a search party will come.

		// Accept quest: Escape from the Unexplored Area 3
		Adv.QuestOrders(37);

		// MIA_2_003_70 to
		SetEventNo(200370);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_003_70Search party arrives at the unexplored area
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer, unexplored area
	//	[Time]: Evening
	//	[Weather]: unspecified (sunny)
	//
	//	Note: It is assumed this event occurs when time passes and it becomes evening.
	//*************************************************************************
	void Deep200370_Adv()
	{
		auto Ctrl  = Adv.OnBeginEvent(false);
		Adv.ShowParty(false);
		GetPlayer().SetDisable(false);
		Adv.Widget.EventBeltIn();
		pause();

		// Settle quest: Escape from the Unexplored Area 3
		Adv.QuestClear(37);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Habolg = Ctrl.SpawnActor(100, "0100Habolg");
		auto Tiare  = Ctrl.SpawnActor(380, "0381Tiare", true, -1.f);
		Habolg.PlayAnimNo = 0;
		Tiare.PlayAnimNo = 3;

		Adv.BlackFadeOut();
		Adv.Wait(1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 12, n"EvCam_D200350_C1");		//Habo
		Ctrl.CreateSwitcher(2, 10, n"EvCam_D200350_C3");		//Tiare
		Ctrl.CreateSwitcher(3, 12, n"EvCam_D200370_C1");		//Habo
		Ctrl.CreateSwitcher(4, 10, n"EvCam_D200370_C2");		//Reverse shot of the protagonist and Tiare

		// Bind to camera
		Ctrl.BindSwitcher(1, Habolg);
		Ctrl.BindSwitcher(2, Tiare);
		Ctrl.BindSwitcher(4, Player);

		// Character brightness scale(in the cave/daytime)
		Ctrl.SetLightScaleToAllActor(0.26f);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Tiare.Facial("Idle.Surprise_One").LookAt(Ctrl.LookAtCamera(Tiare.SwitchNo), true);
		pause(); pause(); Adv.FadeIn();

		Msg(2003104); // [???] ...Oh!!?

		Habolg.PlayAnim(11, bLoop: false);

		Msg(2003105); // [???] Is this a place you haven't been to yet?
		Msg(2003106); // [Habo] Heeey! Is anyone there?!

		// C004 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Tiare.PlayAnim(0);
		Habolg.StopAnim(0.f).Facial("Idle.Happy_EyeOpen").LookAt(Ctrl.LookAtCamera(Habolg.SwitchNo), true);

		Msg(2003107); // [Tiare] ...What! Black Whistle!?

		// C005 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Msg(2003108); // [Habo] Yes, that's right. I am Habo.

		// C006 ---------------------------------------------------------------
		Habolg.Facial("Idle.Normal");

		Msg(2003109); // [Habo] I was asked to "search for a lost child." Are you the only one here?

		// C007 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Tiare.PlayAnim(5, bLoop: false);

		Msg(2003110); // [Tiare] No, one more person...\n{NAME}is here too.

		// C008 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Habolg.Facial("Idle.Happy_EyeOpen");

		Msg(2003111); // [Habo] Great! You two are both safe!

		// C009 ---------------------------------------------------------------
		Habolg.PlayAnim(4, bLoop: false);

		Msg(2003112); // [Habo] ...Then follow me. I'll show you the route out of here.

		// C010 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C011 ---------------------------------------------------------------
		Habolg.SetPos(0.f);
		Tiare.SetPos(1.f);
		Player.SetPos(-1.f);

		// Bind to camera
		Ctrl.BindSwitcher(3, Habolg);
		Ctrl.BindSwitcher(4, Tiare);

		// Set brightness scale according to Abyss time
		SetLightScaleToAbyssTime(Ctrl);

		Adv.StopBgm();
		Ctrl.SwitchCamera(3, false);
		Habolg.StopAnim(0.f).Facial("Idle.Happy_EyeOpen").LookAtCamera(true);
		Player.PlayAnim(2, 0.f).Facial("Idle.Painful").LookAt(Ctrl.LookAtCamera(Player.SwitchNo), true);
		Tiare.StopAnim(0.f).PlayAnim(2, 0.f).Facial("Idle.Painful").LookAt(Ctrl.LookAtCamera(Tiare.SwitchNo), true);

		Adv.TimeElapsed();
		Habolg.PlayAnim(4, bLoop: false).WaitAnime();

		Msg(2003113); // [Habo] ...You two should be able to get back from here, right?
		Msg(2003114); // [Tiare] Yes, we’ll be okay.
		Msg(2003115); // [Habo] Hurry back to the orphanage. Those guys are worried.

		// C013 ---------------------------------------------------------------
		Habolg.PlayAnim(6).Facial("Idle.Normal");

		Msg(2003116); // [Habo] Especially Nat and Shiggy... and then Jiruo...

		// C014 ---------------------------------------------------------------
		Habolg.PlayAnim(0).PlayAnim(5, bLoop: false).Facial("Idle.Happy");

		Msg(2003117); // [Habo] Ah, no. Jiruo was mad.

		// C015 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);
		Habolg.StopAnim(0.f).Facial("Idle.Happy_EyeOpen");

		Msg(2003118); // [Tiare] ...Whoa...

		// C016 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Msg(2003119); // [Habo] Anyway, hurry back so everyone can rest easy! Don't get lost again!

		// C017 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C018 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4, false);

		Player.LookAt(Tiare, true).PlayAnim(0, 0.f).Facial("Idle.Normal");
		Tiare.LookAt(Player, true).PlayAnim(0, 0.f).Facial("Idle.Normal");
		Adv.Wait(1.f);
		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn();

		Tiare.PlayAnim(3);

		Msg(2003120); // [Tiare] ...Looks like we can get back safely.

		// C019 ---------------------------------------------------------------
		Tiare.PlayAnim(0).Facial("Idle.Happy_EyeOpen");

		Msg(2003121); // [Tiare] Hey,{NAME}?

		// C020 ---------------------------------------------------------------
		Tiare.PlayAnim(4, bLoop: false).Facial("Idle.Normal");

		Msg(2003122); // [Tiare] Thanks to getting lost this time, I got to know you, and I think that was a good thing.
		Msg(2003123); // [Tiare] I'm glad to know there's a friend besides me aiming to become a White Whistle.

		// C022 ---------------------------------------------------------------
		Tiare.StopAnim().Facial("Idle.Happy");

		Msg(2003124); // [Tiare] There is still a long way to go, but let's do our best together, the two of us.

		// Quest achieved: Unexplored Area Survey
		Adv.QuestAchieved(34);

		// Encyclopedia Hablog
		ReleaseCharacter(100, 0);

		// Remove Tiare from supporters
		Adv.DelEventSupporter();

		// MIA_2_003_80 to
		SetEventNo(200380);

		// To Belchero Orphanage
		Adv.OnChangeMap(80);
	}
//*************************************************************************
//	Set brightness scale according to Abyss time
//*************************************************************************
	private void SetLightScaleToAbyssTime(UASEventController Ctrl)
	{
		Ctrl.SetLightScaleToAllActor(
			GetAbyssTime() < 2000 ? 0.80f : 0.40f
		);
	}

}; // class DeepEvent08
