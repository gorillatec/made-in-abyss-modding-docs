//*****************************************************************************
//  Map02 1st Layer / Tree/Fossil Abode
//
//	MIA_1_002 "Hello" arc: Help Nat!
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent02 : HelloEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_1_002_10Help Nat!
	// MIA_1_002_20Escape from the Crimson Splitjaw
	// MIA_1_002_30Encounter with Reg
	// MIA_1_002_40Carry Reg to the Belchero Orphanage
	private		UASPreloadActor		TalkNat;
	private		UASPreloadActor		TalkReg;
	private		UASPreloadActor		TalkBeni;
	private		float				BackupHP;
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Random placement prohibited
		Adv.bStopRandomSpawn = true;

		FString BasePath = "/Game/MadeInAbyss/Maps/";

		// Tree before burning with the Incinerator
		if(EvNo <= 100221) SubLevelList.Add(BasePath + "02/M02_Area02_Kasouhou");
		// Tree after burning with the Incinerator
		else SubLevelList.Add(BasePath + "02/M02_Area02_Kasouhou_Scar");

		// MIA_1_002_10Help Nat!
		// MIA_1_002_20Escape from the Crimson Splitjaw
		// MIA_1_002_30Encounter with Reg
		// MIA_1_002_40Carry Reg to the Belchero Orphanage
		if(EvNo >= 100210 && EvNo <= 100240)
		{
			// Level for sequence
			SubLevelList.Add(BasePath + "Sequence/02/Event/MIA_1_002_40/MIA_1_002_40");

			// Smoldering effect
			if(EvNo >= 100230) SubLevelList.Add(BasePath + "02/Event/M02_MIA_1_002_40_AfterEffect");

			// Collapsed Reg
			TalkReg = Adv.PreloadTalkActor("0020Reg", "Down", n"EvPos_H100230_Down", false);
			// Crimson Splitjaw blocking the way
			TalkBeni = Adv.PreloadTalkActor("1110Benikuchinawa", "EV", n"EvPos_H100230_Beni", false);
			// Nat shown later
			TalkNat = Adv.PreloadTalkActor("0162Nat", "EV"  , n"EvPos_H100230_Nat");

			SetEvFlag(EEventFlag::LOAD_ENEMY_LEVEL, false);
		}
		else if(GetEvFlag(EEventFlag::LOAD_ENEMY_LEVEL))
		{
			// Add enemy sublevel loading
			LoadEnemiesLevel("_HD");
		}

		// Sublevel loading
		Adv.LoadSubLevels(SubLevelList);

		// Crimson Splitjaw blocking the way
		if(EvNo == 100221) Adv.RemoteEvent(n"BeniBlockON");
		else               Adv.RemoteEvent(n"BeniBlockOFF");
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// MIA_1_002_21Incinerator
		// MIA_1_002_30Encounter with Reg
		// MIA_1_002_40Carry Reg to the Belchero Orphanage
		if(EvNo >= 100221 && EvNo <= 100240)
		{
			Adv.RemoteEvent(n"OnPutBackpack");
		}
		// MIA_1_002_30Encounter with Reg
		// MIA_1_002_40Carry Reg to the Belchero Orphanage
		if(EvNo >= 100230 && EvNo <= 100240)
		{
			// After the Incinerator
			Adv.RemoteEvent(n"SEQ_MIA_1_002_21_End");
		}

		// MIA_1_002_20Escape from the Crimson Splitjaw
		if(EvNo == 100220)
		{
			Hello100220_Seq(true);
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
		const int EvNo = GetEventNo();
		//---------------------------------------------------------------------
		//	Setup character for conversation
		//---------------------------------------------------------------------
		// MIA_1_002_21Incinerator
			 if(EvNo == 100221) Hello100221_TalkSetup();
		// MIA_1_002_30Encounter with Reg
		else if(EvNo == 100230) Hello100230_TalkSetup();
		// MIA_1_002_40Carry Reg to the Belchero Orphanage
		else if(EvNo == 100240) Hello100240_TalkSetup();

		Adv.StoreTalkActorShowFlag();

		// Update event state
		UpdateEventState();
		// Exclamation mark and collision settings
		UpdateCautionAndCollision();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		const int EvNo = GetEventNo();

		// Reg's exclamation mark settings
		if(TalkReg != nullptr) TalkReg.ShowCaution(EventStatus.GetCautionType(2,  20), false);
		// Nat's exclamation mark settings
		if(TalkNat != nullptr) TalkNat.ShowCaution(EventStatus.GetCautionType(2, 160), false);

		// MIA_1_002_10Help Nat!
		// To the mining point!
		EnableCollisionFromFindTag(
			FName(FString::Printf("EvOverlap_H10021%d", 9)),
			EvNo == 100210 && GetNextMining() == 9,
			EMIACautionEnum::Main, true, 1,
			SubIndex: 1
		);

		// MIA_1_002_20Escape from the Crimson Splitjaw
		EnableCollisionFromFindTag(n"EvOverlap_H100211", EvNo == 100211, EMIACautionEnum::Main);
		// MIA_1_002_21Incinerator bombardment
		EnableCollisionFromFindTag(n"EvOverlap_H100221", EvNo == 100221, EMIACautionEnum::Main);
		// MIA_1_002_30Encounter with Reg
			 if(EvNo == 100230) EnableCollisionFromFindTag(n"EvOverlap_H100230");
		// MIA_1_002_40Carry Reg to the Belchero Orphanage
		else if(EvNo == 100240) EnableCollisionFromFindTag(n"EvOverlap_H100240");
	}
	//*************************************************************************
	//	Character conversation event
	//*************************************************************************
	bool CharaTalkEvent(const int EvNo, const int CharaID) override
	{
		// MIA_1_002_40Carry Reg to the Belchero Orphanage
		if(EvNo == 100240 && CharaID == 160)
		{
			OnExecEvent(n"Hello100240_TalkNat");
			return true;
		}

		return false;
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_1_002_21Incinerator bombardment
			 if(EvNo == 100221) OnExecEvent(n"Hello100221_Seq");
		// MIA_1_002_30Encounter with Reg
		else if(EvNo == 100230) OnExecEvent(n"Hello100230_Seq");
		// MIA_1_002_40Carry Reg to the Belchero Orphanage
		else if(EvNo == 100240) OnExecEvent(n"Hello100240_TalkNat");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Mining event
	//*************************************************************************
	bool OnMiningEvent(const int EvNo, const int32 ItemId, const AActor Actor) override
	{
		// MIA_1_002_10Help Nat!
		if(EvNo == 100210 && ItemId == 4915 && Adv.CanClearQuest(1))
		{
			// Mark the Sun Stone mining point as mined
			SetMined(Actor);

			OnExecEvent(n"Hello100210_Seq");
			return true;
		}
		return false;
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_1_002_10Help Nat!
		if(EvNo == 100210)
		{
			InformationEvent(9001001, Overlaped); // [Information] Find Relics on this map!
			return true;
		}
		// MIA_1_002_30Encounter with Reg
		else if(EvNo == 100230)
		{
			InformationEvent(9001002, Overlaped); // [Information] Let's go to the ! location!
			return true;
		}
		// MIA_1_002_40Carry Reg to the Belchero Orphanage
		else if(EvNo == 100240)
		{
			OnExecEvent(n"Hello100240_TravelEvent");
			return true;
		}
		// MIA_1_003_32"Settle 2 quests"
		else if(EvNo == 100332)
		{
			// Map04Tried to go elsewhere
			if(MapNo != 400)
			{
				InformationEvent(9001003, Overlaped); // [Information] You cannot proceed any further yet!
				return true;
			}
		}

		return false;
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_1_002_10Help Nat!
			 if(EvNo == 100210) Hello100210_RunAway();
		// MIA_1_002_20Escape from the Crimson Splitjaw
		else if(EvNo == 100211) Hello100220_Seq(false);
		else if(EvNo == 100220) Hello100220_FreePlay();
		// MIA_1_002_21Incinerator
		else if(EvNo == 100221) Hello100221_FreePlay();
		// MIA_1_002_30Encounter with Reg
		else if(EvNo == 100230) Hello100230_Adv();
	}
//*****************************************************************************
//	MIA_1_002 "Hello" arc: Help Nat!
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_002_10Help Nat!
	//
	//	[Location]: Abyss 1st Layer (location cannot be specified)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Hello100210_Seq()
	{
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		// HPValue save
		BackupHP = ULibDebug::GetPlayerHp();
/*
		Msg(1002001); // [Riko] ...Alright! With this, I've met the quota.
		Msg(1002002); // [Riko] Time to head home!
		Msg(1002003); // [Riko] Oof. This is super heavy.
		Msg(1002004); // [Riko] *huff...huff* It's super heavy.
		Msg(1002005); // [Riko] ...Oh, yeah. I'll get Nat to help.
		Msg(1002006); // [Riko] Hey, Nat! Nat!
		Msg(1002007); // [Riko] Nat! Where are youuu?
		Msg(1002008); // [???]~~~!
		Msg(1002009); // [Riko] Hey! If you're there, answer me properly!
		Msg(1002010); // [Riko] (A crimson splitjaw! What's it doing up this far in the Abyss?!)
		Msg(1002011); // [Riko] (Nat...)
		Msg(1002012); // [Riko] (...No! That's blood...!?)
		Msg(1002013); // [Riko] (It's going to eat him.)
		Msg(1002014); // [Riko] Ah! Oh Cra--
		Msg(1002015); // [Riko] I-I gotta run!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1002003, 1002007);
		Adv.AddSequenceBacklogs(1002009, 1002015);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_1_002_10");

		// After sequence play Hello100210_RunAway to
	}
	//-------------------------------------------------------------------------
	//	Escape after sequence play
	//-------------------------------------------------------------------------
	void Hello100210_RunAway()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_H100220");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		// MIA_1_002_11 to
		SetEventNo(100211);

		// Update event state
		UpdateEvent();

		// Change Riko's footsteps to a heavy object (#1176)
		Adv.RemoteEvent(n"MIA_1_002_10_RunAway");

		Adv.PlayGameBgm(33); // generic battle

		Adv.bIsPlaySeq = true;
		Adv.OnEndEvent();

		// After contact with the Crimson Splitjaw SEQ_MIA_1_002_20 to
		Adv.PC.bCanOpenMenu = false;
	}
	//*************************************************************************
	//	MIA_1_002_20Escape from the Crimson Splitjaw
	//
	//	[Location]: Abyss 1st Layer
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 When the player moves Riko, this event
	//	 It is assumed that it will occur.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Hello100220_Seq(bool bIsLoaded)
	{
		if(!bIsLoaded)
		{
			// HPRestore value
			ULibDebug::SetPlayerHp(BackupHP);

			// MIA_1_002_20 to
			SetEventNo(100220);

			// Auto-save
			Adv.AutoSave();
		}
/*
		Msg(1002016); // [Riko] WAAH! GAAAHH!

//		Msg(1002017); // [Riko] Ugh... Uuu...
		Msg(1002018); // [Riko] M-My arm is bro--
		Msg(1002019); // [Riko] Bro...ken?
		Msg(1002020); // [Riko] Oh. My arm isn't broken. It moves normally...
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklog(1002016);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::KEEP);
		Adv.DirectPlaySequence("SEQ_MIA_1_002_20");

		// After sequence play Hello100220_FreePlay to
	}
	//-------------------------------------------------------------------------
	//	Free play after playing the sequence
	//-------------------------------------------------------------------------
	void Hello100220_FreePlay()
	{
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1002018, 1002020);
		Adv.ApplySequenceBacklogs();

		auto Ctrl = Adv.OnBeginEvent();

		Adv.PlayGameBgm(36); // Terror

		// MIA_1_002_20 to
		SetEventNo(100221);

		// Update event state
		UpdateEvent();

		Adv.WarpPlayer(n"EvPlayer_H100220");

		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		Adv.OnEndEvent();

		// Player control becomes possible.
		Adv.OnSaveAndEndEvent();
		Adv.PC.bCanOpenMenu = true;
	}
	//*************************************************************************
	//	MIA_1_002_21Before the Incinerator
	//
	//	Note: Crimson Splitjaw's chargeQTEAfter,
	//	 The playerEvOverlap_H100221upon reaching it, the Crimson Splitjaw is repelled by the Incinerator and free movement starts
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Setup character for conversation
	//-------------------------------------------------------------------------
	void Hello100221_TalkSetup()
	{
		//Crimson Splitjaw blocking the way
		Adv.RemoteEvent(n"BeniBlockON");
		TalkBeni.Show(); // The motion isBPof Anim to Play Set by

		// MIA_1_002_30 to
//		SetEventNo(100230);
	}
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Hello100221_Seq()
	{
/*
		Msg(1002021); // [Riko] AAAHHH!!!
		Msg(1002022); // [Riko] (Gah, h-help!!!)
		Msg(1002023); // [Crimson Splitjaw] Vororororororororoooo!
		Msg(1002024); // [Riko] ...!?
		Msg(1002025); // [Riko] Aah! Aaaaaahh!
		Msg(1002026); // [Riko] ......
		Msg(1002027); // [Riko] Whoa... The petrified trees are melted.
		Msg(1002028); // [Riko] I wonder what that light was.
		Msg(1002029); // [Riko] It might just be my imagination, but that something that drove off that snake...
		Msg(1002030); // [Riko] It was like it answered my "help me"...
		Msg(1002031); // [Riko] Maybe something like a prince on a white horse...
		Msg(1002032); // [Riko] I feel like this is something I have to confirm myself.
		Msg(1002033); // [Riko] Let's go on ahead. I have to see it with my own eyes...!
		Msg(1002034); // [Riko] The petrified trees are melted.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1002021, 1002023);
		Adv.AddSequenceBacklogs(1002025, 1002033);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::KEEP);
		Adv.DirectPlaySequence("SEQ_MIA_1_002_21");	//Incinerator

		// After sequence play Hello100221_FreePlay to
	}
	//-------------------------------------------------------------------------
	//	Free play after playing the sequence
	//-------------------------------------------------------------------------
	void Hello100221_FreePlay()
	{
		auto Ctrl = Adv.OnBeginEvent();

		Adv.PlayGameBgm(GetMapBgm());

		// Delete the tree from before the Incinerator burns it
		Adv.UnloadSubLevel(n"/Game/MadeInAbyss/Maps/02/M02_Area02_Kasouhou");

		// Smoldering effect
		SubLevelList.Empty();
		SubLevelList.Add("/Game/MadeInAbyss/Maps/02/Event/M02_MIA_1_002_40_AfterEffect");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();
		ULibLevel::SetSubLevelVisible(n"/Game/MadeInAbyss/Maps/02/M02_Area02_Kasouhou_Scar", true);
		Adv.RemoteEvent(n"SEQ_MIA_1_002_21_End");

		// Crimson Splitjaw blocking the way
		TalkBeni.Hide();
		Adv.RemoteEvent(n"BeniBlockOFF");

		// MIA_1_002_30 to
		SetEventNo(100230);

		// Update event state
		UpdateEvent();

		Adv.WarpPlayer(n"EvPlayer_H100230");

		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		Adv.OnEndEvent();

		// Player control becomes possible.
		Adv.OnSaveAndEndEvent();
		Adv.PC.bCanOpenMenu = true;
	}
	//*************************************************************************
	//	MIA_1_002_30Encounter with Reg
	//
	//	[Location]: Abyss 1st Layer
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Reg is collapsed at the edge of the field, and when you examine that Reg,
	//	 This event is expected to occur.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Setup character for conversation
	//-------------------------------------------------------------------------
	void Hello100230_TalkSetup()
	{
		//(X=0.866,Y=-2433.603,Z=-308.732)
		// Show Reg
		// Lying on their side (Map02Match height with a motion for)
		// Eyes are closed
		TalkReg.Show().PlayAnim(2, 0.f).Facial("Idle.Sleep");
	}
	//-------------------------------------------------------------------------
	//	sequence
	//-------------------------------------------------------------------------
	void Hello100230_Seq()
	{
/*
		Msg(1002035); // [Riko] ...!
		Msg(1002036); // [Riko] (A kid?)
		Msg(1002037); // [Riko] (There wasn't a kid like this among the Red Whistles, right...?)
		Msg(1002038); // [Riko] H-Hello there!
		Msg(1002039); // [Riko] ...H-Huh?
		Msg(1002040); // [Riko] ...!?
		Msg(1002041); // [Riko] No way. He's not breathing...
		Msg(1002042); // [Riko] I have to hurry and resuscitate him!
		Msg(1002043); // [Riko] ...? What's this sensation!?
		Msg(1002044); // [Riko] Huh?!
		Msg(1002045); // [Riko] Th-This... this isn't human!
		Msg(1002046); // [Riko] A m-machine?
		Msg(1002047); // [Riko] W-Wow! This is big!
		Msg(1002048); // [Riko] Never seen anything like this before!
		Msg(1002049); // [Riko] It's still warm... It was moving until just now.
		Msg(1002050); // [Riko] (Fuel... I wonder if food is okay? He's human-shaped, so...)
		Msg(1002051); // [Riko] Hmm?
		Msg(1002052); // [Riko] But still, where did...
		Msg(1002053); // [Riko] ...he come from?
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1002036, 1002053);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::STOP);
		Adv.DirectPlaySequence("SEQ_MIA_1_002_30");

		// After sequence play Hello100230_Adv to
	}
	//-------------------------------------------------------------------------
	//	ADV
	//-------------------------------------------------------------------------
	void Hello100230_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Riko = Ctrl.SpawnActor( 10, "0010Riko", true ,  1.f);
		auto Nat  = Ctrl.SpawnActor(160, "0162Nat" , false, -1.0f);
		Riko.PlayAnimNo = 3;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_H100230");
		Ctrl.CreateSwitcher(2, 01, n"EvCam_H100230");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Nat);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.Facial("Damage.Fallen");

		TalkReg.ShowCaution(EMIACautionEnum::None);
		TalkReg.Show().Teleport(n"EvPos_H100230_Reg");
		TalkReg.PlayAnim(1, 0.f, true).Facial("Idle.Sleep");;
		TalkReg.bSkipHide = true;
		pause(); pause(); Adv.FadeIn();

		// Reg sleeping with eyes closed, and Riko standing nearby
		// Display.

		Msg(1002054); // [Riko] Phew.
		Msg(1002055); // [Riko] I somehow brought you this far, but any further is impossible...

		// Nat's next line becomes an off-screen line.
		Msg(1002056); // [Nat] ...Hey, Riko!

		// Here, Nat runs in from off-screen.
		Nat.Facial("Idle.Surprise_One").PlayAnim(1, 0.f, true);
		Ctrl.ExecSeq(SeqIn(Nat, Riko), SeqLookAt(Riko, Nat));

		Msg(1002057); // [Nat] Riko! Are you okay!? A huge snake didn't come, did it?

		Riko.Facial("Idle.Normal_EyeOpen").PlayAnim(0);

		Msg(1002058); // [Riko] Nat...

		Riko.Facial("Idle.Happy_EyeOpen");

		Msg(1002059); // [Riko] I'm glad... So you were safe...
		Msg(1002060); // [Nat] What's with that look!
		Msg(1002061); // [Nat] Don't tell me you were attacked by that huge snake?!?

		Riko.PlayAnim(4, 0.5f, false);

		Msg(1002062); // [Riko] Yeah... But that snake fled downward, so... I'm probably fine...

		Nat.Facial("Idle.Sad_Close").PlayAnim(3);

		Msg(1002063); // [Nat] I see. That guy wrecked almost all the Relics I collected.
		Msg(1002064); // [Nat] But maybe thanks to that, we got by without being eaten...?

		Riko.Facial("Idle.Amazed").StopAnim().PlayAnim(13).NoLook();

		Msg(1002065); // [Riko] Nat...
		Msg(1002066); // [Riko] You don't remember at all how I saved you when you were in a pinch...

		// Here, Nat does some acting. Like shaking his head left and right?

		Riko.Facial("Idle.Normal").PlayAnim(0).LookAt(Nat);
		Nat.Facial("Idle.Normal").PlayAnim(0, 0.5f);

		Msg(1002067); // [Nat] By the way, Riko.

		// C014 ---------------------------------------------------------------
		// Here, use camera work or the like to show Reg collapsed at their feet.
		Ctrl.BindSwitcher(2, Riko);
		Ctrl.BindSwitcher(2, Nat);

		Ctrl.SwitchCamera(2);

		Msg(1002068); // [Nat] What is this...
		Msg(1002069); // [Nat] Did you... kill them?

		Riko.Facial("Idle.Angry");
		Riko.PlayAnim(2, 0.3f, false);

		Msg(1002070); // [Riko] Geee, no!

		Riko.Facial("Idle.Normal");
		Riko.PlayAnim(0, 0.5f, false);

		Msg(1002071); // [Riko] I found him collapsed and carried him this far, but...
		Msg(1002072); // [Riko] ...it seems he isn't human.

		Nat.Facial("Idle.Surprise_One");
		Nat.PlayAnim(2, 0.3f, true);

		Msg(1002073); // [Nat] S-Seriously...!?

		Riko.Facial("Idle.Happy_EyeOpen");
		Riko.PlayAnim(2, 0.5f, false);

		Msg(1002074); // [Riko] Hey, Nat. Let's take this kid back together. Help me out.
		Msg(1002075); // [Nat] Huh!? Something troublesome again...

		// Nat, some kind of performance. Like shaking his head left and right?
//		Nat.Facial("Idle.Sleep");
//		Nat.PlayAnim(5, 0.5f, false);
//		Nat.WaitAnime();
//		Nat.Facial("Idle.Angry");

		Msg(1002076); // [Nat] Anyway, this guy... who even is he?!?

		Riko.Facial("Idle.Normal");
		Riko.PlayAnim(0, 0.5f, false);

		Msg(1002077); // [Riko] Well, it's kind of a long story...

		// Here, insert a short blackout to show time passing while Riko explained.
		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);

		TalkReg.Hide();

		// C024 ---------------------------------------------------------------
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Nat);

		Ctrl.SwitchCamera(1, false);
		Nat.StopAnim(0.f);
		Riko.StopAnim();
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.5f);

		Msg(1002078); // [Nat] So this guy... a robot? A Relic? Is that it?
		Msg(1002079); // [Nat] I really can't believe it, but...
		Msg(1002080); // [Nat] ...he isn't normal for sure.
		Msg(1002081); // [Nat] Even if Riko says so, he's right here in front of us...

		Riko.Facial("Idle.Angry").PlayAnim(2);

		Msg(1002082); // [Riko] Muuu! Why do you doubt my words like that!

		Nat.Facial("Idle.Sad").PlayAnim(7);

		Msg(1002083); // [Nat] But taking this guy back means keeping it secret from the Leader, right?

		Riko.Facial("Idle.Happy_EyeOpen");

		Msg(1002084); // [Riko] Of course!
		Msg(1002085); // [Nat] If this guy is a Relic, we'll end up swiping him again, you know?

		// Riko nods.

		Nat.Facial("Idle.Sad_Close");

		Msg(1002086); // [Nat] Hrmm...
		Msg(1002087); // [Nat] ...Wait a moment, Riko. Let me think a little.

		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		SetEventNo(100240);

		// Update event state
		UpdateEvent();

		Adv.WarpPlayer(n"EvPlayer_H100240");

		Adv.OnEndEvent(true, true);
		Adv.AutoSave();
		Adv.Wait(1.f);

		Hello100240_TalkNat();
	}
	//*************************************************************************
	//	MIA_1_002_40Carry Reg to the Belchero Orphanage
	//
	//	[Location]: Abyss 1st Layer
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When you talk to Nat (or examine Reg),
	//	 This event is expected to occur.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Setup character for conversation
	//-------------------------------------------------------------------------
	void Hello100240_TalkSetup()
	{
		// Show Nat and Reg for conversation
		TalkNat.Show();
		TalkReg.Show().PlayAnim(1, 0.f, true).Teleport(n"EvPos_H100230_Reg");
	}
	//-------------------------------------------------------------------------
	//	Scenario control: return route
	//
	//	If they can return all the way to Belchero Orphanage there is a problem, so
	//	The assumption is to block the passage just before exiting the Abyss.
	//	If they try to leave the return route, run a stall process with the following lines.
	//-------------------------------------------------------------------------
	void Hello100240_TravelEvent()
	{
		auto Ctrl = Adv.OnBeginEvent(true, false, true);

		// Character loading
		auto Riko = Ctrl.SpawnActor( 10, "0010Riko");
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, Adv.TravelMapNo == 400 ? n"EvCam_H100240" : n"EvCam_H100241");
//		Ctrl.CreateSwitcher(1, 10, n"EvCam_H100240");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.Facial("Idle.Angry");
		pause(); pause(); Adv.FadeIn();

		Msg(1002088); // [Riko] ...Not yet. I can't go back now.
		Msg(1002089); // [Riko] I have to do something about that robot boy.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.WarpPlayer(Adv.TravelMapNo == 400 ? n"FromSt04_0" : n"FromSt06_0");

		Adv.OnEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Nat conversation
	//-------------------------------------------------------------------------
	void Hello100240_TalkNat()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Riko = Ctrl.SpawnActor( 10, "0010Riko", true,  1.f);
		auto Nat  = Ctrl.SpawnActor(160, "0162Nat" , true, -1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_H100230");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Nat);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.LookAt(Nat).Facial("Idle.Normal");
		Nat.LookAt(Riko, true).Facial("Idle.Sleep").PlayAnim(7, 0.f, true);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg_(1002090);// [Nat] ......

		Nat.Facial("Idle.Sad").PlayAnim(1);

		Msg(1002091); // [Nat] ...I thought it over, but you won't quit even if I tell you, right?
		Msg(1002092); // [Nat] Then it can't be helped. I'll help too.

		Nat.Facial("Idle.Normal").PlayAnim(0);

		Msg(1002093); // [Nat] But is it okay to carry it off right now?

		int sel = Choice(
			// [Choice 1] Can you wait a bit?
			1002094,
			// [Choice 2] I have to pee.
			1002095,
			// [Choice 3] Yeah. Let's carry him.
			1002096
		);

		// [Choice 1] Can you wait a bit?
		if(sel == 0)
		{
			Riko.Facial("Idle.Normal");

			Msg(1002097); // [Riko] Wait just a moment. I'll look around here to see if I forgot anything.

			Nat.PlayAnim(4, 0.5f, false);

			Msg(1002098); // [Nat] Got it. Then I'll keep an eye on this one.

			// Here, player control becomes available. The event is not yet
			// Does not clear.

			// When you talk again, from the first line (...All right, Riko)
			// Is displayed.
		}
		// [Choice 2] I have to pee.
		else if(sel == 1)
		{
			Riko.Facial("Idle.Sad");

			Msg(1002099); // [Riko] I have to pee. Nat, wait here.

			Nat.Facial("Idle.Amazed");

			Msg(1002100); // [Nat] W-What... Then go take care of it somewhere farther away.
			Msg(1002101); // [Nat] I'll keep an eye on this one.

			Riko.Facial("Idle.Sad_Close").PlayAnim(2);

			Msg_(1002102); // [Riko] (Muuu! Why did I go and say something about peeing!)
			Msg_(1002103); // [Riko] (I should've used a different excuse, like going to check on something I forgot.)
			Msg_(1002104); // [Riko] (I can't believe I just said that to a boy...)

			Nat.Facial("Idle.Sleep").PlayAnim(3);

			Msg_(1002105); // [Nat] (Maybe I'll clean up my wet pants in the meantime...?)

			// Here, player control becomes available. The event is not yet
			// Does not clear.

			// When you talk again, from the first line (...All right, Riko)
			// Is displayed.
		}
		// [Choice 3] Yeah. Let's carry him.
		else if(sel == 2)
		{
			// ** If this is chosen, pass through and after the selection process
			// It continues. Effectively, it becomes the only choice.

			Riko.Facial("Idle.Happy").PlayAnim(4, 0.5f, false);

			Msg(1002106); // [Riko] Yeah. Let's move it right away. To my room, so no one sees us.

			Riko.Facial("Idle.Happy_EyeOpen");

			Msg(1002107); // [Riko] I'll hold the hands, so Nat, please take the feet.

			// Here, switch the cut. Up to this point, the whole time
			// Assumed the screen layout was ADV-screen style.
		}

		if(sel != 2)
		{
			Adv.MsgClose();
			Adv.BlackFadeOut();

			Adv.WarpPlayer(n"EvPlayer_H100240");

			// Update event state
			UpdateEvent();

			Adv.OnEndEvent();
		}
		else
		{
			// MIA_1_002_41Carry Reg to the Belchero Orphanage
			SetEventNo(100241);

			Adv.OnChangeMap(80);
		}
	}

}; // class HelloEvent02
