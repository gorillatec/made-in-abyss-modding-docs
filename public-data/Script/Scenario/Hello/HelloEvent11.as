//*****************************************************************************
//	Map11 2nd Layer / Corpse-Weeper Den
//
//	MIA_1_007 "Hello" arc: Incinerator
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent11 : HelloEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Random placement prohibited
		Adv.bStopRandomSpawn = true;

		// Sublevel loading
		SubLevelList.Add(
			EvNo < 100730
				? "/Game/MadeInAbyss/Maps/11/MIA_1_007"
				: "/Game/MadeInAbyss/Maps/11/M11_BurntTree"
		);
		Adv.LoadSubLevels(SubLevelList);
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// MIA_1_007_20Run from the Corpse-weeper!
		if(EvNo == 100720 && !Adv.IsClearedQuest(8))
		{
			OnExecEvent(n"Hello100720_Quest");
			return true;
		}
		// MIA_1_007_30Incinerator
		else if(EvNo == 100730)
		{
			Hello100730_Seq(true);
			return true;
		}

		// Update event state
		UpdateEvent();

		return false;
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		const int EvNo = GetEventNo();

		// MIA_1_007_20Run from the Corpse-weeper!
			 if(EvNo == 100720) EnableCollisionFromFindTag(n"EvOverlap_H100720", true, EMIACautionEnum::Main);
		// MIA_1_008_00Arrive at the Inverted Forest
		else if(EvNo == 100800) EnableCollisionFromFindTag(n"EvOverlap_H000012", true, EMIACautionEnum::Main);

		// Pass-through prevention collision
		EnableCollisionFromFindTag(
			n"Blocking_NakikabaneEvent", EvNo == 100720, bSetHidden:true
		);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_1_007_20Run from the Corpse-weeper!
		if(EvNo == 100720) OnExecEvent(n"Hello100720_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		if(false
			// MIA_1_007_20Run from the Corpse-weeper!
			|| EvNo == 100720
			// MIA_1_008_00Arrive at the Inverted Forest
			|| (EvNo == 100800 && MapNo != 1200)
		) {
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
		// MIA_1_007_20Run from the Corpse-weeper!
			 if(EvNo == 100721) Hello100730_Seq(false);
		// MIA_1_007_30Incinerator
		else if(EvNo == 100730) Hello100730_Adv();
	}
//*****************************************************************************
//	MIA_1_007 "Hello" arc: Incinerator
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_007_20Run from the Corpse-weeper!
	//
	//	[Location]: Abyss 2nd Layer, Forest of Temptation (near the entrance)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 When you move Riko with player control, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Quest clear
	//-------------------------------------------------------------------------
	void Hello100720_Quest()
	{
		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"SuppoterFromSt10_0_0"));

		auto Ctrl = Adv.OnBeginEvent(false, bSkipMute: true);
		Adv.FadeIn();

		// Settle quest: 2nd Layer Journey 1
		Adv.QuestClear(8);

		// Accept quest: 2nd Layer Journey 2
		Adv.QuestOrders(9);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent(false);

		// place name display
		Adv.PC.OpenMapNamePlate(Adv.PlayMapNo);
	}
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Hello100720_Seq()
	{
		// MIA_1_007_21 to
		SetEventNo(100721);
/*
		Msg(1007027); // [???] Help...
		Msg(1007028); // [Reg] What was that?!
		Msg(1007029); // [Riko] What is it, Reg?
		Msg(1007030); // [Reg] Riko, quiet... someone’s here...
		Msg(1007031); // [???] Ah... ghh... help me...
		Msg(1007032); // [Riko] I hear it! Where is it coming from?!!?
		Msg(1007033); // [Reg] Over there! Someone's crying for help!
//		Msg(1007034); // [???] Ghh... hii... help me...
		Msg(1007035); // [Riko] Down on the ground there... It's a Cave Raider!!!
		Msg(1007036); // [Reg] I'll drive that thing away!
//		Msg(1007037); // [Head-tail] Help me... help... ...gyii...
//		Msg(1007038); // [Reg] ......!?
		Msg(1007039); // [Riko] Reg, wait! Don't lay a hand on it...! It might be a trap!
		Msg(1007040); // [Riko] That one's called a Corpse-Weeper... It mimics the voice of prey calling for help, but...
		Msg(1007041); // [Riko] ...To think it attacks people too...
		Msg(1007042); // [Corpse-Weeper] ...Help me...
		Msg(1007043); // [Riko] That's how they lure them into their own colony... So that person is already...
		Msg(1007044); // [Reg] Irredeemable!
		Msg(1007045); // [Riko] Oh no! It's attacking! Let's run, Reg!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1007027, 1007033);
		Adv.AddSequenceBacklogs(1007035, 1007036);
		Adv.AddSequenceBacklogs(1007039, 1007040);
		Adv.AddSequenceBacklogs(1007043, 1007045);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::STOP, true, 0.5f, 0.f);
		Adv.DirectPlaySequence("SEQ_MIA_1_007_20");

		// After sequence play Hello100730_Seq to
	}
	//*************************************************************************
	//	MIA_1_007_30Incinerator
	//
	//	[Location]: Abyss 2nd Layer, Forest of Temptation (near the entrance)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Hello100730_Seq(bool bIsLoaded)
	{
		if(!bIsLoaded)
		{
			// MIA_1_007_30 to
			SetEventNo(100730);

			// Auto-save
			Adv.AutoSave();
		}

		// Change the map to the state burned by the Incinerator
		Adv.UnloadSubLevel(n"/Game/MadeInAbyss/Maps/11/MIA_1_007");
		SubLevelList.Empty();
		SubLevelList.Add("/Game/MadeInAbyss/Maps/11/M11_BurntTree");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();
/*
		Msg(1007046); // [Riko] ...Reg! Get down!!!
		Msg(1007047); // [Riko] Ugh!
		Msg(1007048); // [Reg] Riko!
		Msg(1007049); // [Reg] Have its companions gathered?!?\n......How careless!!
//		Msg(1007050); // [Riko] ...Argghh...
//		Msg(1007051); // [Reg] Riko!!!
		Msg(1007052); // [Reg] Riko is going to be...
		Msg(1007053); // [Reg] No good!! Please stop!!!
		Msg(1007054); // [Reg] What... what can I possibly do...?

		Msg(1007055); // [Reg] Ah! What is this feeling?!!?
		Msg(1007056); // [Reg] My body remembers!
		Msg(1007057); // [Reg] I've done something like this before!
		Msg(1007058); // [Reg] Riko...!
		Msg(1007059); // [Reg] Thank goodness... you’re safe...
		Msg(1007060); // [Reg] But...
		Msg(1007061); // [Reg] If that had hit Riko...
		Msg(1007062); // [Reg] What is this...? What in the world am I...
//		Msg(1007063); // [Riko] ...Reg...?
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1007046, 1007049);
		Adv.AddSequenceBacklogs(1007052, 1007054);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::KEEP, true, 0.5f, 0.f);
		Adv.DirectPlaySequence("SEQ_MIA_1_007_30");

		// After sequence play Hello100730_Adv to
	}
	//-------------------------------------------------------------------------
	//	ADV
	//-------------------------------------------------------------------------
	void Hello100730_Adv()
	{
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1007055, 1007063);
		Adv.ApplySequenceBacklogs();

		SubLevelList.Add("/Game/MadeInAbyss/Maps/11/M11_BurntTree02");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Riko  = Ctrl.SpawnActor( 10, "0010Riko", false,  1.f);
		auto Reg   = Ctrl.SpawnActor( 20, "0020Reg" , false, -1.f);
		auto RegB  = Ctrl.SpawnActor( 21, "0020Reg");
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_H100730_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(1, RegB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		RegB.Facial("Idle.Sleep").PlayAnim(3, 0.f);
		Riko.Facial("Idle.Happy_EyeOpen").LookAt(Reg);
		pause(); pause(); Adv.FadeIn(1.5f);

		// Stand upSE Grass thicket
		Adv.PlaySe(EEventSE::Standup_Slow);	// rustle(Stand up)

		RegB.Facial("Idle.Surprise_One").PlayAnim(1, 0.2f);

		Msg(1007064, 21); // [Reg] Ah!

		RegB.Facial("Idle.Angry");

		Msg(1007065, 21); // [Reg] Was I...passed out?!!?

		RegB.PlayAnim(8, 0.2f);

		Msg(1007066, 21); // [Reg] Riko... Riko is...!!!

		// C003 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(RegB));
		Reg.PlayAnim(1, 0.f).Facial("Idle.Angry");
		Ctrl.ExecSeq(SeqIn(Riko, Reg), SeqIn(Reg, Riko));

		Msg(1007067); // [Riko] ...Ah, Reg! You woke up!

		Riko.Facial("Idle.Sad");

		Msg(1007068); // [Riko] Hey, hey, are you okay? You won't wake up at all.

		Reg.Facial("Idle.Normal");

		Msg(1007069); // [Reg] I'm fine. More importantly, Riko! Are you okay?

		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(4, 0.5f, false);

		Msg(1007070); // [Riko] Yeah. Thank you, Reg. I vaguely remember you saving me.

		Riko.StopAnim().PlayAnim(1);

		Msg(1007071); // [Riko] And that amazing light was fired by Reg!
		Msg(1007072); // [Reg] Yeah. I kind of lost myself in the moment.
		Msg(1007073); // [Riko] Hey, hey! It really did come from Reg's hand, didn't it!?

		Riko.Facial("Idle.Angry_Close").PlayAnim(13);

		Msg(1007074); // [Riko] What would be a good name...?

		Riko.Facial("Idle.Happy_EyeOpen");

		Msg(1007075); // [Riko] Let's call it the Incinerator!!

		Reg.NoLook().Facial("Idle.Sad").PlayAnim(3);

		Msg(1007076); // [Reg] Riko... I'm really not in that kind of mood...
		Msg(1007077); // [Reg] I almost blew you away along with it...
		Msg(1007078); // [Reg] If that had happened, I...

		Riko.PlayAnim(2);
		Reg.LookAt(Riko);

		Msg(1007079); // [Riko] ...Reg! It's okay!!!!
		Msg(1007080); // [Riko] From here on, even tougher opponents will show up, you know?
		Msg(1007081); // [Riko] Let's think of it as having gained a great power to fight them!
		Msg(1007082); // [Riko] So let's do special training together... and master this power!
		Msg_(1007083);// [Reg] ......

		Reg.Facial("Idle.Normal").PlayAnim(0);

		Msg(1007084); // [Reg] ......Roger.

		Riko.Facial("Idle.Normal").PlayAnim(0);

		Msg(1007085); // [Riko] But maybe Reg didn't wake up because he fired the Incinerator and got tired...?
		Msg(1007086); // [Reg] That might be it.
		Msg_(1007087); // [Reg] (From now on, I have to properly think about when to use it...)

		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(2);

		Msg(1007088); // [Riko] Come on, let's head out. We've only just entered the Forest of Temptation...
		Msg(1007089); // [Riko] Let's head to Seeker Camp!

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_008 "Hello" arc to "Unmovable Sovereign"
		SetEventNo(100800);

		Adv.WarpPlayer(n"EvPos_H100730");

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}

}; // class HelloEvent11
