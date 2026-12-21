//*****************************************************************************
//	Map80 Belchero Orphanage
//
//	MIA_1_001 "Hello" arc: Prologue
//	MIA_1_002 "Hello" arc: Help Nat!
//	MIA_1_003 "Hello" arc: Supreme Treasure of the Abyss
//	MIA_1_004 "HelloArc: Departure
//*****************************************************************************
import Scenario.Hello.HelloEvent80_Com;

class HelloEvent80 : HelloEvent80_COMMON
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	private bool	bIsTravel = false;	// Hello100242_Adv Caller of
	//*************************************************************************
	//	Helloarc start
	//*************************************************************************
	void HelloStart()
	{
	}
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		Super::OnLevelSetup(EvNo);

		// Swap sublevel
		ChangeSubLevel(EvNo);
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// Weather earliest initialization
		Adv.GI.ReinitializeWeatherOnSubLoaded();

		// Allow Belchero's desk to be examined
		if(EvNo >= 100241) ShowEventMakeSure(n"BelcheroDesk");

		if(false
			// MIA_1_002_41Carry Reg to the Belchero Orphanage
			// MIA_1_002_42Report to Jiruo
			// MIA_1_003_10Let's examine Reg
			// MIA_1_003_20Fool Jiruo!
			// MIA_1_003_30Supreme Treasure of the Abyss
			|| (EvNo >= 100241 && EvNo <= 100330)
			// MIA_1_004_40"Reg decides to descend into the Abyss"
			// MIA_1_004_50Departure
			|| (EvNo >= 100440 && EvNo <= 100450)
		) {
			// Change the time to night
			Adv.SetAbyssTimeAndReset(20, 0);
		}

		// MIA_1_001_00Opening movie
		if(EvNo == 100100)
		{
			// Helloarc start
			HelloStart();

			// Play sequence
			OnExecEvent(n"Hello100100_Seq");
			return true;
		}
		// MIA_1_001_10Belchero Orphanage, classroom (part 1)
		else if(EvNo == 100110)
		{
			// C001~C009(Play sequence)
			OnExecEvent(n"Hello100110_C001_Seq");
			return true;
		}
		// MIA_1_002_41Carry Reg to the Belchero Orphanage
		else if(EvNo == 100241)
		{
			OnExecEvent(n"Hello100241_Seq");
			return true;
		}

		// Update event state
		UpdateEvent();

		// When starting from the destination selection
		if(!bIsLoadGame || GetEvFlag(EEventFlag::IS_SELECT_DESTINATION))
		{
			Adv.PlayGameBgm(27);
			Adv.TravelEvent(0);
			return true;
		}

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
		// MIA_1_001_20Belchero Orphanage, classroom, daytime (part 2)
		if(EvNo == 100120) Hello100120_TalkSetup();
		// MIA_1_001_30Let's bring back 10 Relics
		// MIA_1_002_10Help Nat!
		else if(EvNo == 100130 || EvNo == 100210) Common_TalkSetup();
		// MIA_1_002_42Report to Jiruo
		else if(EvNo == 100242) Common_TalkSetup();
		// MIA_1_003_10Let's examine Reg
		else if(EvNo == 100310) Hello100310_TalkSetup();
		// MIA_1_003_20Fool Jiruo!
		// MIA_1_003_30Supreme Treasure of the Abyss
		// MIA_1_004_10Black Whistle Habo's triumphant return
		// MIA_1_004_20Let's ask Jiruo about Lyza
		// MIA_1_004_30"View Lyza's sealed letter"
		// MIA_1_004_40"Reg decides to descend into the Abyss"
		// MIA_1_004_50Departure
		else if(EvNo >= 100320 && EvNo <= 100450) Common_TalkSetup();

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

		// Jiruo's exclamation mark settings
		TalkJiruo.ShowCaution(EventStatus.GetCautionType(80, 140));
		// Reg's exclamation mark settings
		if(TalkRegSit != nullptr) TalkRegSit.ShowCaution(EventStatus.GetCautionType(80, 21));
		if(TalkReg20  != nullptr) TalkReg20 .ShowCaution(EventStatus.GetCautionType(80, 20));
		if(TalkReg22  != nullptr) TalkReg22 .ShowCaution(EventStatus.GetCautionType(80, 22));

		// MIA_1_002_10Help Nat!
		else if(EvNo == 100210) EnableCollisionFromFindTag(n"EvOverlap_H000080", true, EMIACautionEnum::Main);
		// MIA_1_003_20Fool Jiruo!
		if(EvNo == 100320) EnableCollisionFromFindTag(n"EvOverlap_H100320", true, EMIACautionEnum::Main);
	}
	//*************************************************************************
	//	Swap sublevel
	//*************************************************************************
	void ChangeSubLevel(const int EvNo)
	{
		FString BasePath = "/Game/MadeInAbyss/Maps";

		SubLevelList.Empty();

		// room(Dorothea's room is not needed)
		TArray<FString> Rooms;
		Rooms.Add(BasePath + "/82/M82_Room");
		Rooms.Add(BasePath + "/89/M89_Orphanage_Room");
		Rooms.Add(BasePath + "/83/M83_Office_Orphanage");

		// appearance
		TArray<FString> Appearance;
		Appearance.Add(BasePath + "/80/M80_Appearance");
		Appearance.Add(BasePath + "/80/M80_BG");
		Appearance.Add(BasePath + "/80/M80_FT01");
		Appearance.Add(BasePath + "/80/M80_FT02");
		Appearance.Add(BasePath + "/80/M80_FT03");
		Appearance.Add(BasePath + "/80/M80_Ground_FT01");
		Appearance.Add(BasePath + "/80/M80_Ground_FT02");
		Appearance.Add(BasePath + "/80/M80_Ground_FT03");
		Appearance.Add(BasePath + "/80/M80_Ground_FT04");
		Appearance.Add(BasePath + "/80/M80_Tree");

		Adv.LoadSubLevels(SubLevelList);

		// MIA_1_001_10"Belchero Orphanage, Classroom (Part 1) until
		if(EvNo <= 100110)
		{
			// appearance
			Adv.LoadSubLevels(Appearance);
		}
		// MIA_1_001_20Belchero Orphanage, classroom, daytime (part 2) onward
		else
		{
			// Delete appearance
			Adv.UnloadSubLevels(Appearance);
			// room
			Adv.LoadSubLevels(Rooms);
		}
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_1_003_20Fool Jiruo!
		if(EvNo == 100320) OnExecEvent(n"Hello100320_TravelEvent");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Character conversation event
	//*************************************************************************
	bool CharaTalkEvent(const int EvNo, const int CharaID) override
	{
		// MIA_1_001_20Belchero Orphanage, classroom, daytime (part 2)
			 if(EvNo == 100120) return Hello100120_TalkEvent(CharaID);
		// MIA_1_001_30Let's bring back 10 Relics
		else if(EvNo == 100130) return Hello100130_TalkEvent(CharaID);
		// MIA_1_002_10Help Nat!
		else if(EvNo == 100210) return Common_TalkEvent(CharaID);
		// MIA_1_002_42Report to Jiruo
		else if(EvNo == 100242) return Hello100242_TalkEvent(CharaID);
		// MIA_1_003_10Let's examine Reg
		else if(EvNo == 100310) return Hello100310_TalkEvent(CharaID);
		// MIA_1_003_20Fool Jiruo!
		else if(EvNo == 100320) return Common_TalkEvent(CharaID);
		// MIA_1_003_30Supreme Treasure of the Abyss
		else if(EvNo == 100330) return Hello100330_TalkEvent(CharaID);
		// MIA_1_003_31Accept 2 quests
		else if(EvNo == 100331) return Hello100331_TalkEvent(CharaID);
		// MIA_1_003_32"Settle 2 quests"
		else if(EvNo == 100332) return Hello100332_TalkEvent(CharaID);
		// MIA_1_004_10Black Whistle Habo's triumphant return
		else if(EvNo == 100410) return Common_TalkEvent(CharaID);
		// MIA_1_004_20Let's ask Jiruo about Lyza
		else if(EvNo == 100420) return Hello100420_TalkEvent(CharaID);
		// MIA_1_004_30"View Lyza's sealed letter"
		else if(EvNo == 100430) return Common_TalkEvent(CharaID);
		// MIA_1_004_40"Reg decides to descend into the Abyss"
		else if(EvNo == 100440) return Hello100440_TalkEvent(CharaID);
		// MIA_1_004_50Departure
		else if(EvNo == 100450) return Common_TalkEvent(CharaID);

		return false;
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_1_001_20Belchero Orphanage, classroom, daytime (part 2)
		if(EvNo == 100120)
		{
			OnExecEvent(n"Hello100120_TravelEvent");
		}
		// MIA_1_004_10Black Whistle Habo's triumphant return
		else if(EvNo == 100410 && MapNo == 6000)
		{
			OnExecEvent(n"Hello100410_TravelEvent");
		}
		// MIA_1_004_30"View Lyza's sealed letter"
		else if(EvNo == 100430 && MapNo == 6000)
		{
// ToDo Actually the Cave Raider Guild headquarters
			OnExecEvent(n"Hello100430_TravelEvent");
		}
		// MIA_1_004_40"Reg decides to descend into the Abyss"
		else if(EvNo == 100440 && MapNo == 6000)
		{
			OnExecEvent(n"Hello100440_TravelEvent");
		}
		// MIA_1_002_42Report to Jiruo
		else if(EvNo == 100242)
		{
			bIsTravel = true;
			OnExecEvent(n"Hello100242_Adv");
		}
		else return false;

		return true;
	}
	//*************************************************************************
	//	Research event
	//*************************************************************************
	bool ResearchEvent(AMIAEventTalkableActor Target) override
	{
		// Belchero's desk
		if(Target.UUID == 130)
		{
			return CharaTalkEvent(GetEventNo(), 130);
		}
		return false;
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_1_001_00Opening movie
			 if(EvNo == 100100) Hello100110_C001_Seq();
		// MIA_1_001_10Belchero Orphanage, classroom (part 1)
		else if(EvNo == 100110) Hello100110_C010_Adv();
		// MIA_1_002_41Carry Reg to the Belchero Orphanage
		else if(EvNo == 100241) Hello100241_FreePlay();
		// MIA_1_003_10Let's examine Reg
		else if(EvNo == 100310) Hello100310_C020_Adv();
	}
//*****************************************************************************
//	MIA_1_001 "Hello" arc: Prologue
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_001_00Opening movie
	//
	//	The first movie when Story Mode is started right after the game begins.
	//	Below, text is displayed as white subtitles on a solid black screen.
	//*************************************************************************
	void Hello100100_Seq()
	{
/*
		Msg(1001001); // [Narration] About 1900 years ago...
		Msg(1001002); // [Narration] A giant vertical hole was discovered on a remote island in the southern sea of Beoluska.
		Msg(1001003); // [Narration] About 1000 meters in diameter. Even now, the depth is unknown.
		Msg(1001004); // [Narration] No one has yet seen the bottom of that great pit.
		Msg(1001005); // [Narration] The name of the Great Pit is the "Abyss."
		Msg(1001006); // [Narration] It is the one and only final Abyss of this fully explored world.
		Msg(1001007); // [Narration] The great pit had a magic that captured people and would not let them go.
		Msg(1001008); // [Narration] Valuable and dangerous primeval creatures. Mysterious Relics beyond comprehension. A city of gold said to rest in the far reaches of the Abyss.
		Msg(1001009); // [Narration] All of those things have lured and driven people on, from 1900 years ago until now.
		Msg(1001010); // [Narration] With a spirit of adventure for the unknown and countless legends luring them on, the Abyss has swallowed up enough lives to be worthy of its name.
		Msg(1001011); // [Narration] The peculiar force field in the Abyss prevents its observation from above ground. Therefore, surveying is carried out in person.
		Msg(1001012); // [Narration] Various adventurers seeking to get rich quick flew Mail Balloons from the depths of the Abyss and delivered the state of the great pit to the surface.
		Msg(1001013); // [Narration] Around the time those who challenged the great pit came to be called Cave Raiders...
		Msg(1001014); // [Narration] The bases on the surface had grown large enough to surround the pit.
		Msg(1001015); // [Narration] The town that eventually formed is said to be the prototype of the Orth where people live today.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1001001, 1001004);
		Adv.AddSequenceBacklogs(1001006, 1001015);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::STOP, true, -1.f);
		Adv.DirectPlaySequence("SEQ_MIA_1_001_00");

		// After sequence play Hello100110_C001_Seq to
	}
	//*************************************************************************
	//	MIA_1_001_10Belchero Orphanage, classroom (part 1)
	//
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: It continues directly from the opening movie.
	//	 Player control is not available yet.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~C009(Play sequence)
	//-------------------------------------------------------------------------
	void Hello100110_C001_Seq()
	{
		// MIA_1_001_10 to
		SetEventNo(100110);

		TalkNat   .PlayAnim(30, 0.f).Teleport(n"EvPos09").Show();
		TalkShiggy.PlayAnim(30, 0.f).Teleport(n"EvPos11").Show();

		TalkNat   .bSkipHide = true;
		TalkShiggy.bSkipHide = true;

		// C001~C009(Play sequence)
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_1_001_10");

		// After sequence play Hello100110_C010_Adv to
	}
	//-------------------------------------------------------------------------
	//	C010~C032(ADV)
	//-------------------------------------------------------------------------
	void Hello100110_C010_Adv()
	{
		Adv.PlayBgm(7, 0.3f);	//Music playing in the sequence(Lowered volume)
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Riko   = Ctrl.SpawnActor( 10, "0011Riko"  , true);
		auto Nat    = Ctrl.SpawnActor(160, "0161Nat"   , true,  -1.f);
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy", true,   1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo");
		auto JiruoB = Ctrl.SpawnActor(141, "0140Jiruo",  false, -1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale_Dark);
		Jiruo.SetLightScale(RoomDayTimeScale);
		JiruoB.SetLightScale(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam10_C1");
		Ctrl.CreateSwitcher(2, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(3, 10, n"EvCam10_C2");

		// Bind to camera
		Ctrl.BindSwitcher(3, Riko);
		Ctrl.BindSwitcher(1, Nat);
		Ctrl.BindSwitcher(1, Shiggy);
		Ctrl.BindSwitcher(2, Jiruo);
		Ctrl.BindSwitcher(2, JiruoB);

		// C010 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3, false);
		pause(); pause(); Adv.FadeIn();

		Riko.Facial("Idle.SmugFace").PlayAnim(2);

		Msg(1001016); // [Riko] On this cave raiding, the girl who discovered an incredible special-grade Relic began climbing the stairs to White Whistle all at once!
		Msg(1001017); // [Riko] ...And so, people of later generations will surely pass down this cave raiding in that way.

		// C011 ---------------------------------------------------------------
		Nat.Facial("Idle.Amazed").PlayAnim(1);
		Shiggy.Facial("Idle.Amazed").PlayAnim(1);
		Ctrl.SwitchCamera(1, false);

		Msg(1001018); // [Nat] This again?
		Msg(1001019); // [Shiggy] There she goes...

		// C012 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3, false);
		Riko.PlayAnim(6);

		Msg(1001020); // [Riko] That's right! It's already begun!
		Msg(1001021); // [Riko] The adventures of the legendary Cave Raider Riko!

		// C013 ---------------------------------------------------------------
		Shiggy.Hide();
		Riko.SetPos(1.f).Hide();
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.SwitchCamera(1, false);
		Riko.PlayAnim(0);

		Msg(1001022); // [Nat] No, no, no. You're still just a Red Whistle. Legendary Cave Raider is going too far.

		// C014 ---------------------------------------------------------------
		Riko.Facial("Idle.Happy_EyeOpen");
		Ctrl.ExecSeq(SeqIn(Riko));

		Msg(1001023); // [Riko] Huh? Are you sure about that?
		Msg(1001024); // [Riko] Any White Whistle started cave raiding from a Red Whistle.
		Msg(1001025); // [Riko] Then me being a legendary Cave Raider isn't strange at all, right?

		// C015 ---------------------------------------------------------------
		Shiggy.Facial("Idle.Normal").PlayAnim(0, 0.f).SetPos(-1.f);
		Ctrl.ExecSeq(SeqOut(Nat), SeqIn(Shiggy, Riko), SeqLookAt(Riko, Shiggy));

		Msg(1001026); // [Shiggy] Well, you do admire White Whistles. They're heroes the country recognizes.
		Msg(1001027); // [Shiggy] But admiring them and wanting to become one might be different things.

		// C016 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");

		Msg(1001028); // [Riko] Huh, why!?\nThere's no depth limit!

		Riko.Facial("Idle.SmugFace").PlayAnim(2);

		Msg(1001029); // [Riko] They're truly the best of the best among us Cave Raiders!

		// C017 ---------------------------------------------------------------
		Msg(1001030); // [Shiggy] I don't want it to be too tough... But you're aiming for White Whistle, right, Riko?

		// C018 ---------------------------------------------------------------
		Riko.PlayAnim(27);

		Msg(1001031); // [Riko] That's right! The day they make me a White Whistle, countless legends...
		Msg(1001032); // [Riko] ...and make a ton of legends!

		// C019 ---------------------------------------------------------------
		Riko.PlayAnim(1);

		Msg(1001033); // [Riko] Because we can dive deeper on this cave raiding than last time, right?

		Riko.Facial("Idle.SmugFace_Close").PlayAnim(7);

		Msg(1001034); // [Riko] If I keep going even deeper next, don't you think it's only a matter of time before I become a White Whistle!

		// C020 ---------------------------------------------------------------
		Shiggy.Facial("Idle.Surprise_One");

		Msg_(1001035); // [Shiggy] (Just the time...?)

		// C021 ---------------------------------------------------------------
		Nat.Facial("Idle.Happy_EyeOpen");
		Ctrl.ExecSeq(SeqOut(Shiggy), SeqIn(Nat, Riko));
		Nat.Facial("Idle.Happy_EyeOpen").PlayAnim(6);

		Msg(1001036); // [Nat] White Whistle aside, I want to graduate from Red Whistle and become a Blue Whistle soon too.
		Msg(1001037); // [Nat] And then, my goal is to become a Moon Whistle!

		// C022 ---------------------------------------------------------------
		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(0).LookAt(Nat);

		Msg(1001038); // [Riko] Yeah, yeah. Once you officially become a Moon Whistle, of course you'll aim for the higher Black Whistle, right?

		// C023 ---------------------------------------------------------------
		Nat.PlayAnim(7);

		Msg(1001039); // [Nat] No. I probably won't aim as far as Black Whistle.

		// C024 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal").PlayAnim(2);

		Msg(1001040); // [Riko] Huh!? But you can't become a top-rank White Whistle without becoming a Black Whistle!

		// C025 ---------------------------------------------------------------
		Nat.Facial("Idle.Sleep");

		Msg(1001041); // [Nat] It's fine. I've got something I want to do before becoming a Black Whistle.

		// C026 ---------------------------------------------------------------
		Riko.PlayAnim(9);

		Msg(1001042); // [Riko] Something you want to do?

		// C027 ---------------------------------------------------------------
		Msg(1001043); // [???] ...You three over there! Are you listening properly?

		// C028 ---------------------------------------------------------------
		Riko.Facial("Idle.Surprise_One").PlayAnim(8, 0.3f);
		Nat.Facial("Idle.Surprise_One").PlayAnim(2, 0.3f).NoLook();

		Msg(1001044); // [Riko] Eeeek!?

		// C029 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		Riko.Hide();

		// C030 ---------------------------------------------------------------
		Ctrl.BindSwitcher(2, Riko);
		Ctrl.SwitchCamera(2, false);
		Riko.LookAt(JiruoB);
		pause(); pause(); Adv.FadeIn();

		Jiruo.Facial("Idle.Angry");

		Msg(1001045); // [Jiruo] What's wrong? Were you listening properly?

		// C031 ---------------------------------------------------------------
		// Character brightness scale
		Riko.SetLightScale(RoomDayTimeScale);

		Ctrl.ExecSeq(SeqOut(Jiruo));
		Ctrl.ExecSeq(SeqIn(Riko, JiruoB), SeqIn(JiruoB, Riko));
		Riko.Facial("Idle.BitterSmile").PlayAnim(8, 0.1f);

		Msg(1001046); // [Riko] O-o-of course! I was listening with all my might!

		// C032 ---------------------------------------------------------------
		Msg(1001047, 141); // [Jiruo] ...Oh? Then come over here a moment, Riko!

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_001_20 to
		SetEventNo(100120);

		// Swap sublevel
		ChangeSubLevel(100120);
		Adv.WaitSubLevelLoading();

		// Weather reinitialization
		Adv.GI.ReinitializeWeatherOnSubLoaded();

		Adv.WarpPlayer(n"EvPos03");

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	Note: At this point, the one in the classroom you can talk to is Jiruo
	//	 Assume the 3, Nat and Shiggy. Belchero and
	//	 "Kiyui," the two of them are not present.
	//*************************************************************************
	//*************************************************************************
	//	MIA_1_001_20Belchero Orphanage, classroom, daytime (part 2)
	//
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	When you talk to Jiruo, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Setup character for conversation
	//-------------------------------------------------------------------------
	void Hello100120_TalkSetup()
	{
		TalkNat   .PlayAnim(0, 0.f).Teleport(n"EvPos05");
		TalkShiggy.PlayAnim(0, 0.f).Teleport(n"EvPos06");

		// Setup character for conversation
		Common_TalkSetup();
	}
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Hello100120_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Hello100120_Adv");
		// Generic character conversation event
		else return Common_TalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Try to leave through the classroom entrance
	//
	//	At this point, if you try to leave through the classroom entrance,
	//	The following scenario occurs.
	//-------------------------------------------------------------------------
	void Hello100120_TravelEvent()
	{
		auto Ctrl = Adv.OnBeginEvent(true, false, true);

		// Character loading
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo");

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Jiruo.SetLightScale(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Jiruo.Facial("Idle.Angry").PlayAnim(7, 0.f);
		pause(); pause(); Adv.FadeIn();

		Msg(1001048); // [Jiruo] Where are you going, Riko! I told you to come here.

		Adv.OnEndEvent();
		Adv.GimmickReOverlaped();
	}
	//-------------------------------------------------------------------------
	//	Jiruo conversation
	//
	//	MIA_1_001_20_01 / C001~C013(ADV)
	//	MIA_1_001_20_02 / C001~C036(ADV)
	//	MIA_1_001_20_11 / C001~C019(ADV)
	//-------------------------------------------------------------------------
	void Hello100120_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Jiruo     = Ctrl.SpawnActor(140, "0140Jiruo");
		auto Belchero  = Ctrl.SpawnActor(130, "0130Belchero", false);
		auto Nat       = Ctrl.SpawnActor(160, "0161Nat"     , true,  -1.f);
		auto Shiggy    = Ctrl.SpawnActor(150, "0151Shiggy"  , true,   1.f);
		auto Riko      = Ctrl.SpawnActor( 10, "0011Riko"    , false);
		auto BelcheroB = Ctrl.SpawnActor(131, "0130Belchero", false, -1.f);
		Belchero.PlayAnimNo = 0;
		Riko.PlayAnimNo = 0;
		BelcheroB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);
		Nat.SetLightScale(RoomDayTimeScale_Dark);
		Shiggy.SetLightScale(RoomDayTimeScale_Dark);
		Riko.SetLightScale(RoomDayTimeScale_Dark);

		///====================================================================
		//	MIA_1_001_20_01
		///====================================================================
		// C001 ---------------------------------------------------------------
		// C002 ---------------------------------------------------------------

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam05_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(1, Belchero);
		Ctrl.BindSwitcher(2, Nat);
		Ctrl.BindSwitcher(2, Shiggy);
		Ctrl.BindSwitcher(2, Riko);
		Ctrl.BindSwitcher(1, BelcheroB);

		// C003 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Jiruo.Facial("Idle.Angry");
		pause(); pause(); Adv.FadeIn();

		Msg(1001054); // [Jiruo] If you were really listening to me, you should be able to answer my question.

		// C004 ---------------------------------------------------------------
		Msg(1001055); // [Riko] Y-Yes...

		// C005 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Normal");

		Msg(1001056); // [Jiruo] Now then, a question. Why do Cave Raiders who dive deep into the Abyss not return?

		while(true)
		{
			// C006 -----------------------------------------------------------
			int sel = Choice(
				// [Choice 1] Deadly Creatures
				1001057,
				// [Choice 2] The Curse of the Abyss
				1001058
			);

			// [Choice 1] Deadly Creatures
			if(sel == 0)
			{
				// C007 -------------------------------------------------------
				Msg(1001059); // [Riko] Th-that's... because you are certain to encounter a fatal creature.

				// C008 ---------------------------------------------------
				Jiruo.Facial("Idle.Sleep").PlayAnim(5, 0.5f, false);

				Msg(1001060); // [Jiruo] That is not enough, Riko. A Cave Raider pays no mind to Deadly Creatures.

				Jiruo.Facial("Idle.Normal");

				Msg(1001061); // [Jiruo] I'll give you one more chance to answer. Why don't Cave Raiders return?

				// C009 -------------------------------------------------------
				// ** Here, loop to the selection process.
				// No matter how many times you select Choice 1 here, it keeps looping.
			}
			// [Choice 2] The Curse of the Abyss
			else break;
		}

		// C010 ---------------------------------------------------------------
		Msg(1001062); // [Riko] Th-That's... because on the way back from the Abyss, you receive the Curse of the Abyss.

		// C011 -----------------------------------------------------------
		Jiruo.Facial("Idle.Normal").PlayAnim(4, 0.5f, false);

		Msg(1001063); // [Jiruo] That's right. We were just reviewing the Curse. This time, listen carefully.
		Msg(1001064); // [Jiruo] As long as we are human, there is no way to avoid the Curse of the Abyss.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Jiruo.Hide().StopAnim(0.f);
		///====================================================================
		//	MIA_1_001_20_02
		///====================================================================
		// C001 ---------------------------------------------------------------
		// C002 ---------------------------------------------------------------
		// Abyss cross-section
		auto Pic3001 = Ctrl.SpawnPicture(3001, true);
		Pic3001.PlayAnim(0);

		Adv.PlayBgm(32); // Mysterious
		pause(); pause(); Adv.FadeIn();

		// C003 ---------------------------------------------------------------
		Msg(1001065); // [Jiruo] On the way back from the Abyss, various abnormalities occur in a Cave Raider's body. This is called the Curse.
		Msg(1001066); // [Jiruo] This mysterious phenomenon of unknown cause is also called the Curse of the Abyss, and the deeper one returns from, the heavier and more violent the Curse becomes.
		Adv.MsgClose();

		// C004 ---------------------------------------------------------------
		// Close-up of the 1st Layer
		Pic3001.PlayAnim(1);
		Adv.Wait(1.f);

		// C005 ---------------------------------------------------------------
		// C006 ---------------------------------------------------------------
		// From the 1st Layer, surround the 1st Layer with ~
		// With surface ~, blink an arrow upward from the 1st Layer
		Pic3001.PlayAnim(9);

		Msg(1001067); // [Jiruo] The strain when heading for the surface from the 1st Layer is mild nausea and dizziness.
		Adv.MsgClose();

		// C007 ---------------------------------------------------------------
		// C008 ---------------------------------------------------------------
		// Camera scroll from the 1st Layer to the 2nd Layer
		Pic3001.PlayAnim( 2);
		Pic3001.PlayAnim(11);
		Adv.Wait(1.f);

		// C009 ---------------------------------------------------------------
		// C010 ---------------------------------------------------------------
		// Surround the 2nd Layer with 2nd Layer~
		// The Curse toward the 1st Layer is an arrow animation with ~
		Pic3001.PlayAnim(9);

		Msg(1001068); // [Jiruo] The strain from the 2nd Layer to the 1st Layer is severe nausea, headaches, numbness in the extremities, and so on.
		Adv.MsgClose();

		// C011 ---------------------------------------------------------------
		// C012 ---------------------------------------------------------------
		// Camera scroll from the 2nd Layer to the 3rd Layer
		Pic3001.PlayAnim( 3);
		Pic3001.PlayAnim(11);
		Adv.Wait(1.f);

		// C013 ---------------------------------------------------------------
		// C014 ---------------------------------------------------------------
		// From the 3rd Layer, surround the 3rd Layer with ~
		// In addition to the 2nd Layer Curse, arrow animation with ~
		Pic3001.PlayAnim(9);

		Msg(1001069); // [Jiruo] From the 3rd Layer, in addition to the 2nd Layer's strain, balance disorders and visual and auditory hallucinations occur.
		Adv.MsgClose();

		// C015 ---------------------------------------------------------------
		// C016 ---------------------------------------------------------------
		// Camera scroll from the 3rd Layer to the 4th Layer
		Pic3001.PlayAnim( 4);
		Pic3001.PlayAnim(11);
		Adv.Wait(1.f);

		// C017 ---------------------------------------------------------------
		// C018 ---------------------------------------------------------------
		// On the 4th Layer, surround the 4th Layer with ~
		// Arrow animation with the whole body~
		Pic3001.PlayAnim(9);

		Msg(1001070); // [Jiruo] On the 4th Layer, severe pain all over the body and bleeding from every orifice...
		Adv.MsgClose();

		// C019 ---------------------------------------------------------------
		// C020 ---------------------------------------------------------------
		// Camera scroll from the 4th Layer to the 5th Layer
		Pic3001.PlayAnim( 5);
		Pic3001.PlayAnim(11);
		Adv.Wait(1.f);

		// C021 ---------------------------------------------------------------
		// C022 ---------------------------------------------------------------
		// On the 5th Layer, surround with ~
		// Arrow animation with loss of all senses~
		Pic3001.PlayAnim(9);

		Msg(1001071); // [Jiruo] On the 5th Layer, loss of all senses, and with it, clouded consciousness and self-harm.
		Adv.MsgClose();

		// C023 ---------------------------------------------------------------
		// C024 ---------------------------------------------------------------
		// Camera scroll from the 5th Layer to the 6th Layer
		Pic3001.PlayAnim( 6);
		Pic3001.PlayAnim(11);
		Adv.Wait(1.f);

		// C025 ---------------------------------------------------------------
		// C026 ---------------------------------------------------------------
		// From the 6th Layer, surround with ~
		// Arrow animation with humanity~
		Pic3001.PlayAnim(9);

		Msg(1001072); // [Jiruo] From the 6th Layer onward, it leads to loss of humanity, or death...
		Adv.MsgClose();

		// C027 ---------------------------------------------------------------
		// C028 ---------------------------------------------------------------
		// Camera scroll from the 6th Layer to the 7th Layer
		Pic3001.PlayAnim( 7);
		Pic3001.PlayAnim(11);
		Adv.Wait(1.f);

		// C029 ---------------------------------------------------------------
		// C030 ---------------------------------------------------------------
		// From the 7th Layer, surround with ~
		// Finally, arrow animation with ~
		Pic3001.PlayAnim(9);

		Msg(1001073); // [Jiruo] From the 7th Layer, it finally becomes certain death...
		Adv.MsgClose();

		Pic3001.PlayAnim(11);
		Adv.Wait(1.f);

		// C031 ---------------------------------------------------------------
		// C032 ---------------------------------------------------------------
		// Camera scroll from the 7th Layer to the 1st Layer
		Pic3001.PlayAnim( 8);
		Adv.Wait(1.f);

		// C033 ---------------------------------------------------------------
		// C034 ---------------------------------------------------------------
		// But don't worry. Surround with ~
		// Here, arrow animation with ~
		Pic3001.PlayAnim(9);

		Msg(1001074); // [Jiruo] But don't worry. You Red Whistles will descend up to 400 meters. In other words, only as far as the 1st Layer.
		Msg(1001075); // [Jiruo] The Curse here only causes slight dizziness and nausea. Get used to it, and you stop feeling it.
		Adv.MsgClose();

		Pic3001.PlayAnim(11);
		Adv.Wait(0.5f);

		// C035 ---------------------------------------------------------------
		// C036 ---------------------------------------------------------------
		Adv.StopBgm(1.5f);
		Adv.BlackFadeOut(1.5f);

		Ctrl.DestroyPicture(Pic3001);

		//=====================================================================
		//	MIA_1_001_20_11
		//=====================================================================
		// C001 ---------------------------------------------------------------
		// C002 ---------------------------------------------------------------
		Jiruo.Show();
		Nat.LookAt(Shiggy, true);
		Shiggy.LookAt(Nat, true);

		Adv.PlayBgm(27);	// Belchero Orphanage
		pause(); pause(); Adv.FadeIn(1.f);

		// C003 ---------------------------------------------------------------
		Msg(1001076); // [Jiruo] Now then... For this cave raid, I've assigned each of you an objective.
		Msg(1001077); // [Jiruo] Falls and primeval creatures pose little danger, but just in case, do not neglect upkeep of your whistle and smoke screen.
		Msg(1001078); // [Jiruo] That's all. Any questions?

		// C004 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Jiruo));

		Msg(1001079); // [???] Well then, let me have my say too.

		// C005 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Belchero));

		Msg(1001080); // [Belchero] Ahem...
		Msg_(1001081);// [Belchero] ...
		Msg(1001082); // [Belchero] There's only one thing I want to say.
		Msg(1001083); // [Belchero] Those who carry a whistle should drop the Apprentice spirit.
		Msg(1001084); // [Belchero] Bear in mind that you are a student of the Cave Raider Guild orphanage, and earn properly.
		Msg(1001085); // [Belchero] Don't bring shame on the parents who fell with pride, either...

		// C006 ---------------------------------------------------------------
		Belchero.Facial("Idle.Sleep").PlayAnim(4, 0.5f, false).WaitAnime();

		// C007 ---------------------------------------------------------------
		Belchero.Facial("Idle.Normal");

		Msg(1001086); // [Belchero] Oh, there is one more thing.

		// C008 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg_(1001087); // [Nat] (That makes two things...)
		Msg_(1001088); // [Shiggy] (It's the second one...)

		// C009 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");
		Ctrl.ExecSeq(SeqOut(Nat), SeqOut(Shiggy), SeqIn(Riko));

		Msg_(1001089); // [Riko] (That's two things...)

		// C010 ---------------------------------------------------------------
		Riko.SetPos(1.f).Hide();
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.SwitchCamera(1);
		Riko.LookAt(BelcheroB);
		BelcheroB.LookAt(Riko);

		Msg(1001090); // [Belchero] Swiping Relics is strictly forbidden. Relics are the orphanage's precious income.

		// C011 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Belchero));
		Riko.SetLightScale(RoomDayTimeScale);
		Ctrl.ExecSeq(SeqIn(Riko, BelcheroB), SeqIn(BelcheroB, Riko));

		// #2206 Slow the blend a little as a workaround
		Riko.Facial("Idle.Surprise_One").PlayAnim(8, 0.2f);

		Msg(1001091, 131); // [Belchero] To think you'd take that thing in...
		Msg(1001092, 131); // [Belchero] Whatever's done to me...
		Msg(1001093, 131); // [Belchero] ...I don't want to hear any complaints.

		// C012 ---------------------------------------------------------------
		Riko.Facial("Idle.Sad").PlayAnim(10);

		Msg_(1001094); // [Riko] (She knows it was me?!)
		Msg_(1001095); // [Riko] (The Star Compass? The Scaled Umbrella? Or the Sun Sphere!?)

		// C013 ---------------------------------------------------------------
		BelcheroB.Facial("Idle.Sleep").PlayAnim(4, 0.5f, false).WaitAnime();
		BelcheroB.PlayAnim(4, 0.5f, false).WaitAnime();

		// C014 ---------------------------------------------------------------
		BelcheroB.Facial("Idle.Normal");

		Msg(1001096, 131); // [Belchero] Next time, being strung up naked won't be enough. Keep that in mind.

		// C015 ---------------------------------------------------------------
		Riko.Facial("Idle.Sad_Close").PlayAnim(11);

		Msg_(1001097); // [Riko] (Good. They didn't notice.)
		Msg(1001098); // [Riko] Whew!

		// C016 ---------------------------------------------------------------
		BelcheroB.PlayAnim(2);

		Msg(1001099, 131); // [Belchero] Hm? What is it?

		// C017 ---------------------------------------------------------------
		Riko.Facial("Idle.Surprise_One").PlayAnim(8, 0.1f);

		Msg(1001100); // [Riko] N-n-n-n-nothing at all!

		// C018 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Riko), SeqOut(BelcheroB), SeqIn(Jiruo));

		Msg(1001101); // [Jiruo] Well then, I will tell each of you your objective mission individually.
		Msg(1001102); // [Jiruo] As soon as you are ready, come ask me.

		// C019 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_001_30to
		SetEventNo(100130);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_001_30Let's bring back 10 Relics
	//
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	When you talk to Jiruo, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Hello100130_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Hello100130_Adv");
		// Generic character conversation event
		else return Common_TalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Try to leave through the classroom entrance
	//
	//	If you do not want free movement at this point, at some
	//	Restrict movement at the entrance/exit. Like not being able to leave Belchero Orphanage?
	//	If not needed for the game, delete this control.
	//-------------------------------------------------------------------------
// Cut because going outside became impossible
/*
	void Hello100130_TravelEvent()
	{
		Adv.OnBeginEvent(false, false, true);

		Msg(1001103); // [Riko] Oh no!
		Msg(1001104); // [Riko] Instead of coming all the way out here, I have to go ask the Leader about the cave raiding quota.

		Adv.OnEndEvent(false);
	}
*/
	//-------------------------------------------------------------------------
	//	C001~C013(ADV)
	//-------------------------------------------------------------------------
	void Hello100130_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo", true, -1.f);
		auto Riko  = Ctrl.SpawnActor( 10, "0011Riko" , true,  1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// C001 -----------------------------------------------------------
		// C002 -----------------------------------------------------------
		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(1, Riko);

		// C003 -----------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Jiruo.LookAt(Riko, true);
		Riko.LookAt(Jiruo).Facial("Idle.Sad_Close").PlayAnim(3);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(1001114); // [Jiruo] Now then... This time the cave raiding is solo, but the depth is 150 meters, the same as last time.

		// C004 -----------------------------------------------------------
		Msg_(1001115);// [Riko] ......

		Riko.Facial("Idle.Angry").PlayAnim(2, 0.4f);

		Msg(1001116); // [Riko] ...Leader!

		// C005 -----------------------------------------------------------
		Msg(1001117); // [Jiruo] Yes, Riko. What is it?

		// C006 -----------------------------------------------------------
		Riko.Facial("Idle.Sad").PlayAnim(3);

		Msg(1001118); // [Riko] Uh, uhmm...

		Riko.Facial("Idle.Angry_Close").PlayAnim(12, 0.4f);
		Riko.NoLook();

		Msg(1001119); // [Riko] Please change my assignment to somewhere deeper! Please!

		// C007 -----------------------------------------------------------
		Jiruo.Facial("Idle.Angry").PlayAnim(7);

		Msg_(1001120);// [Jiruo] ......
		Msg(1001121); // [Jiruo] Don't be impudent. What are you cave raiding for?

		// C008 -----------------------------------------------------------
		Riko.Facial("Idle.Sad").PlayAnim(13);
		Riko.LookAt(Jiruo);

		Msg(1001122); // [Riko] Oh, uhmm...
		Msg(1001123); // [Riko] Because there's a pit out there?

		// C009 -----------------------------------------------------------
		Jiruo.Facial("Idle.Sleep");

		Msg(1001124); // [Jiruo] ...It's so you can do your work. That's why your bedwetting won't go away either.

		Jiruo.Facial("Idle.Normal").PlayAnim(0);

		Msg(1001125); // [Jiruo] At about 400 meters down, with your legs, all you can do is go and come back.
		Msg(1001126); // [Jiruo] Compared to that, in this sector you should be able to cave raid efficiently. Am I wrong?

		// C010 -----------------------------------------------------------
		Riko.Facial("Idle.Angry").PlayAnim(2);

		Msg(1001127); // [Riko] W-Well...
		Msg(1001128); // [Riko] I want to gain experience in the Depths quickly.
		Msg(1001129); // [Riko] To become a White Whistle as soon as I can and then...
		Msg(1001130); // [Riko] I want to catch up to my mother!
		Msg(1001131); // [Riko] I'll go as far as where Mom dove... and then...

		// C011 -----------------------------------------------------------
		Jiruo.PlayAnim(7);

		Msg(1001132); // [Jiruo] Not this time. But...
		Msg(1001133); // [Jiruo] All right. I'll judge your resolve. If, across this series of cave raids, you post the highest appraisal value among the Red Whistles...
		Msg(1001134); // [Jiruo] I'll consider it next time.

		// C012 -----------------------------------------------------------
		Riko.Facial("Idle.Sad").PlayAnim(3);

		Msg(1001135); // [Riko] Understood.

		// C013 -----------------------------------------------------------
		// Popup: Grade-4 Relic image, Sun Sphere(3001)
		auto Pic2001 = Ctrl.SpawnPicture(2001, true).In();

		Riko.Facial("Idle.Normal").PlayAnim(0);
		Jiruo.PlayAnim(0);

		Msg(1001136); // [Jiruo] Well then... Survey the designated section and bring back 5 Relics.

		Pic2001.Out().WaitAnime();
		Ctrl.DestroyPicture(Pic2001);

		// Accept quest: Assignment from Jiruo
		Adv.QuestOrders(1);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_002_10 to
		SetEventNo(100210);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_002_41Carry Reg to the Belchero Orphanage
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Hello100241_Seq()
	{
/*
		Msg(1002108); // [Riko] All right. First, I need to examine this robot boy in detail.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1002108, 1002108);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_1_002_41");

		// After sequence play Hello100241_FreePlay to
	}
	//-------------------------------------------------------------------------
	//	Free play after playing the sequence
	//-------------------------------------------------------------------------
	void Hello100241_FreePlay()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// MIA_1_002_42 to
		SetEventNo(100242);

		// Update event state
		UpdateEvent();

		Adv.WarpPlayer(n"FromSt00_1");

		// Free play
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_002_42Report to Jiruo
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Hello100242_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Hello100242_Adv");
		// Generic character conversation event
		else return Common_TalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Jiruo conversation
	//-------------------------------------------------------------------------
	void Hello100242_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent(true, false, true);

		// Character loading
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo");

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomNightScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);

		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(1002109); // [Jiruo] You seem to have returned safely. How were the results of the cave raid?
		Msg(1002110); // [Riko] Umm...about that...

		// Settle quest: Assignment from Jiruo
		Adv.QuestClear(1);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_003_10 to
		SetEventNo(100310);

		// Update event state
		UpdateEvent();

		// Free play
		Adv.OnSaveAndEndEvent();
		if(bIsTravel) Adv.GimmickReOverlaped();
	}
//*****************************************************************************
//	MIA_1_003 "Hello" arc: Supreme Treasure of the Abyss
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_003_10Let's examine Reg
	//
	//	[Location]: Belchero Orphanage, Riko's room
	//	[Time]: Night
	//	[Weather]: unspecified (sunny)
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Setup character for conversation
	//-------------------------------------------------------------------------
	void Hello100310_TalkSetup()
	{
		Common_TalkSetup();

		TalkRegSit.Facial("Idle.Sleep").PlayAnim(6, 0.f).Show();
	}
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Hello100310_TalkEvent(const int id)
	{
		// Reg
		if(id == 20)
		{
			// MIA_1_003_10To "Supreme Treasure of the Abyss"
			SetEventNo(100310);

			OnExecEvent(n"Hello100310_C001_Seq");
		}
		// Generic character conversation event
		else return Common_TalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Hello100310_C001_Seq()
	{
/*
		Msg(1003001); // [Riko] ...I need to examine this robot boy right away.
		Msg(1003002); // [Riko] Gonna call Nat and Shiggy to help me out.
		Msg(1003003); // [Riko] Well? How's that?
		Msg(1003004); // [Shiggy] Huh? I think maybe he moved a little.
		Msg(1003005); // [Riko] Really!?
		Msg(1003006); // [???] Is someone there.
		Msg(1003007); // [Nat] Why not try it a little stronger?
		Msg(1003008); // [???] Children's voices?
		Msg(1003009); // [???] Whatever...
		Msg(1003010); // [???] I think I'll sleep a bit longer.
		Msg(1003011); // [Shiggy] ...Riko. Set the dial to 2.
		Msg(1003012); // [Riko] On it!
		Msg(1003013); // [Nat] ...Riko. Then that's 20, isn't it?
		Msg(1003014); // [Riko] Huh?
		Msg(1003015); // [Robot Boy] Gyaaaaaaaah!!!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1003003, 1003015);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::KEEP, FadeOutSpeed:1.f);
		Adv.BlackFadeOut(1.f);

		// Seated Reg is not needed from here on
		Adv.DestroyPreloadActor(TalkRegSit);
		TalkRegSit = nullptr;

		Adv.DirectPlaySequence("SEQ_MIA_1_003_10");

		// After sequence play Hello100310_C020_Adv to
	}
	//-------------------------------------------------------------------------
	//	C020~(ADV)
	//-------------------------------------------------------------------------
	void Hello100310_C020_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// C020 ---------------------------------------------------------------
		auto Riko   = Ctrl.SpawnActor( 10, "0011Riko"  , true,  0.f);
		auto Reg    = Ctrl.SpawnActor( 20, "0020Reg"   , true,  0.f);
		auto Nat    = Ctrl.SpawnActor(160, "0161Nat"   , true,  1.f);
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy", true, -1.f);
		auto Kiyui  = Ctrl.SpawnActor(170, "0170Kiyui" , true,  0.f);
		Riko.PlayAnimNo = 1;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomNightScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam21_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam22_C1");
		Ctrl.CreateSwitcher(3, 10, n"EvCam23_C1");
		Ctrl.CreateSwitcher(4, 10, n"EvCam25_C1");
		Ctrl.CreateSwitcher(5, 10, n"EvCam26_C1");

		// Bind to camera
		Ctrl.BindSwitcher(2, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(2, Nat);
		Ctrl.BindSwitcher(2, Shiggy);
		Ctrl.BindSwitcher(3, Kiyui);

		// Switcher-only look-at
		auto LookTarget2 = Ctrl.LookAtCamera(2, 1);
		auto LookTarget5 = Ctrl.LookAtCamera(5, 1);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Reg.Facial("Idle.Surprise_One");
		Nat.LookAt(LookTarget2, true);
		Riko.Facial("Idle.Happy_EyeOpen");
		Shiggy.LookAt(LookTarget2, true);

		pause(); pause(); Adv.FadeIn();

		Reg.Facial("Idle.Surprise_One");

		Msg(1003016); // [Riko] He woke up!

		// C020 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Adv.PlayBgm(30);	// Daily Life 3

		Msg(1003017); // [Riko] See! See! Just like I said, electricity was the right choice!

		Nat.Facial("Idle.Surprise_One").PlayAnim(2, 0.2f);

		Msg(1003018); // [Nat] Seriously?!

		// C022 ---------------------------------------------------------------
		Shiggy.Facial("Idle.Normal").PlayAnim(8);

		Msg(1003019); // [Shiggy] I’m surprised he’s alive...

		// C023 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

//ToDo Coughing expression, smoke effect
		Reg.Facial("Idle.Angry_Close").PlayAnim(7, 0.1f, false);

		Msg(1003020); // [Robot Boy] *cough*

		// C024 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);	//Kiyui

		Kiyui.Facial("Idle.Normal").PlayAnim(6);
		Riko.SetPos(-1.f);
		Reg.SetPos(1.f);
		Ctrl.BindSwitcher(1, Riko);
		Riko.LookAt(Reg).PlayAnim(1);
		Reg.StopAnim(0.f);

		Msg(1003021); // [Kiyui] Are you okay?

		// C025 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);	//Riko and Reg

		Reg.LookAt(Riko).Facial("Idle.Normal").PlayAnim(0);

		Msg(1003022); // [Robot Boy] Wh... what happened...!?

		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(2);

		Msg(1003023); // [Riko] Hey, hey robot boy!
		Msg(1003024); // [Riko] Do you get it? You're the one who saved me!

		Riko.Facial("Idle.Happy");

		Msg(1003025); // [Riko] My name is Riko! You can call me big sister too!
		Msg(1003026); // [Riko] So, what's your name? Tell me, robot boy!
		Msg_(1003027);// [Robot Boy] ...
		Msg(1003028); // [Robot Boy] Sorry to answer a question with a question, but there's something I want to ask...

		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(1);

		Msg(1003029); // [Riko] He spoke! How cute!

		Riko.PlayAnim(2);

		Msg(1003030); // [Riko] Questions? What, what? Ask me anything!
		Adv.MsgClose();

		Reg.PlayAnim(8, 0.1f, false).NoLook().WaitAnime().LookAt(Riko);

		Msg(1003031); // [Robot Boy] Where...is this place?
		Msg(1003032); // [Riko] Here? This is my room!
		Msg(1003033); // [Robot Boy] Ominous tools... and that pain from earlier...
		Msg(1003034); // [Robot Boy] Is torture your job?

		Riko.Facial("Idle.Normal").PlayAnim(9);

		Msg(1003035); // [Riko] Hweh?

		// C033 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);	//Shiggy and Nat

		Nat.Facial("Idle.Happy_EyeOpen").PlayAnim(6);

		Msg(1003036); // [Nat] Here... Riko's room used to be the punishment room.
		Msg(1003037); // [Nat] She was moved here for pranking too much.

		// C034 ---------------------------------------------------------------
		Shiggy.Facial("Idle.Happy_EyeOpen").PlayAnim(1);

		Msg(1003038); // [Shiggy] And then, our job is being Cave Raiders.

		// C035 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);	//Riko and Reg

		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(2);
		Shiggy.PlayAnim(0, 0.f);

		Msg(1003039); // [Riko] Hey, hey robot boy! This time, tell me about you!
		Msg(1003040); // [Riko] What's your name? What kind of functions do you have? Who made you?
		Msg(1003041); // [Robot Boy] It's been on my mind since earlier... I...
		Msg(1003042); // [Robot Boy] ...really a robot?

		Riko.Facial("Idle.Happy");

		Msg(1003043); // [Riko] You bet you are!
		Msg(1003044); // [Riko] It ran on electricity! It was strong against fire too! And not a single scratch on its skin!
		Msg_(1003045);// [Robot Boy] ...

		Riko.Facial("Idle.Normal").PlayAnim(0);

		Msg(1003046); // [Riko] ...Wait, huh? You don't even remember that you're a robot?

		// C040 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);	//Shiggy and Nat

		Msg(1003047); // [Nat] That electricity just now was way too strong. Your memory's gone, right?

		// C041 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);	//Riko and Reg

		Riko.Facial("Idle.Sad");

		Msg(1003048); // [Riko] O-Oh no...

		Riko.Facial("Idle.Normal");

		// C042 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);	//Jiruo(Voice only)

		Msg(1003049); // [Jiruo] ...Hey, Riko! What did you do!
		Msg(1003050); // [Jiruo] All the lights in the orphanage have gone out!

		// C044 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);	//Riko and Reg

		Riko.Facial("Idle.Surprise_One").PlayAnim(8, 0.1f);

		//Standing positions of the 3 relative to the camera
		Nat.SetPos(-1.f);
		Shiggy.SetPos(1.f);
		Kiyui.SetPos(0.f);

		// Bind to camera
		Ctrl.BindSwitcher(5, Nat);
		Ctrl.BindSwitcher(5, Shiggy);
		Ctrl.BindSwitcher(5, Kiyui);

		Nat.LookAt(LookTarget5, true).Facial("Idle.Angry");
		Shiggy.LookAt(LookTarget5, true);

		Msg(1003051); // [Riko] Ehhh!?

		// C045 ---------------------------------------------------------------
		Ctrl.SwitchCamera(5);	//Escape window

		Shiggy.Facial("Idle.BitterSmile");

		Msg(1003052); // [Shiggy] Full output might have been overdoing it...

		// C046 ---------------------------------------------------------------
		Nat.PlayAnim(2, 0.2f);
		Riko.NoLook();

		Msg(1003053); // [Nat] Hey, Riko! I'm leaving this to you! Somehow cover it up!

		// C047 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);	//Riko and Reg

		Nat.PlayAnim(0, 0.f);

		Msg(1003054); // [Riko] Me!? I-I can't!

		// C048 ---------------------------------------------------------------
		Ctrl.SwitchCamera(5);	//Escape window

		Nat.LookAt(Shiggy).PlayAnim(2);
		Riko.LookAt(Reg);

		Msg(1003055); // [Nat] We're escaping through the window. Come on, Shiggy! Kiyui!

		Kiyui.PlayAnim(0).Facial("Idle.Normal").PlayAnim(4, 0.5f, false);

		Msg(1003056); // [Kiyui] Yeah

		Adv.MsgClose();
		Ctrl.ExecSeq(SeqOut(Nat), SeqOut(Kiyui), SeqOut(Shiggy));

		// C050 ---------------------------------------------------------------
		Adv.Wait(0.5f);

		// C051 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);	//Riko and Reg

		Riko.Facial("Idle.Angry").PlayAnim(2);

		Msg(1003057); // [Riko] Listen, robot boy! Stay hidden well. Okay?
		Msg(1003058); // [Riko] If you're found, you'll be put through something terrible!

		Reg.Facial("Idle.Surprise_One").PlayAnim(2, 0.1f);

		Msg_(1003059);// [Robot Boy] Huh!
		Msg(1003060); // [Robot Boy] Even more than that pain from earlier!?
		Msg(1003061); // [Jiruo] Hey, Riko! Open up!

		Riko.Facial("Idle.Surprise_One").PlayAnim(8, 0.1f).NoLook();

		Msg(1003062); // [Riko] Y-Yes. I'm home...!

		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		// MIA_1_003_20to
		SetEventNo(100320);

		Adv.WarpPlayer(n"EvPos24");

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_003_20Fool Jiruo!
	//
	//	[Location]: Belchero Orphanage, hallway
	//	[Time]: Night
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Next, examine the door of Riko's room, or
	//	 If you try to leave the room, the main scenario advances.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Examine the door of Riko's room
	//-------------------------------------------------------------------------
	void Hello100320_TravelEvent()	
	{
		auto Ctrl = Adv.OnBeginEvent(true, false, true);

		// Character loading
		auto Riko  = Ctrl.SpawnActor( 10, "0011Riko"  , true , -1.f);
		auto Reg   = Ctrl.SpawnActor( 20, "0024Reg"   , true , -1.f);	//Left arm extended
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo" , true ,  1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomNightScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam25_C1");
		Ctrl.CreateSwitcher(2, 11, n"EvCam21_C1");
		Ctrl.CreateSwitcher(3, 02, n"EvCam21_C2");
		Ctrl.CreateSwitcher(4, 10, n"EvCam10_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(3, Reg);

		// C004 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.LookAt(Jiruo).Facial("Idle.Sad");
		Jiruo.LookAt(Riko, true).Facial("Idle.Angry");
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(1003065); // [Jiruo] So, what the heck did you do this time?

		Riko.Facial("Idle.Sad").PlayAnim(8, 0.3f);

		Msg(1003066); // [Riko] Eh... It's nothing... Nothing serious...
		Msg(1003067); // [Riko] Th-That aside, I-I bumped my knee... at a good angle...
		Msg_(1003068);// [Jiruo] ......

		Jiruo.PlayAnim(0, 0.5f).PlayAnim(7);

		Msg(1003069); // [Jiruo] Let me look at your room.

		Riko.Facial("Idle.Sad").PlayAnim(10, 0.2f);

		Msg(1003070); // [Riko] I-It really hurts...! The angle was just right, so my knee...
		Msg(1003071); // [Jiruo] Enough, show me inside the room!

		Riko.Facial("Idle.Surprise_One").PlayAnim(14, 0.2f);

		Msg(1003072); // [Riko] Wai--

		// C010 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		Riko.Hide();
		Jiruo.Hide();

		Ctrl.BindSwitcher(2, Jiruo);
		Ctrl.BindSwitcher(2, Riko);
		Ctrl.SwitchCamera(2, false);
		Riko.PlayAnim(0).NoLook();
		Jiruo.PlayAnim(7, 0.f).NoLook(true);
		pause(); pause(); Adv.FadeIn();

		Msg(1003073); // [Riko] AAAHHH!
		Msg(1003074); // [Riko] ...Aeh!?

		// C011 ---------------------------------------------------------------
		// C012 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Riko), SeqIn(Jiruo));

		Jiruo.Facial("Idle.Normal").PlayAnim(0);

		Msg(1003075); // [Jiruo] It seems nothing unusual has turned up, but...

		Riko.Facial("Idle.Normal").PlayAnim(0);

		Msg_(1003076); // [Riko] (Robot boy is gone...)

		Riko.LookAt(Jiruo);
		Jiruo.LookAt(Riko);

		Msg(1003077); // [Jiruo] Hey. Do you have anything to say for yourself?

		Riko.Facial("Idle.Sad_Close").PlayAnim(3);

		Msg(1003078); // [Riko] S-Sorry. I won’t do it again.

		Jiruo.Facial("Idle.Sleep").PlayAnim(1);

		Msg(1003079); // [Jiruo] I also understand that smoldering feeling, since the recent cave raid did not go well...

		Jiruo.Facial("Idle.Normal").PlayAnim(2);

		Msg(1003080); // [Jiruo] Even so, there is absolutely no justification for causing a blackout at the orphanage.

		Jiruo.Facial("Idle.Normal").PlayAnim(0);

		Msg(1003081); // [Jiruo] As punishment, I'll have you clean the whole orphanage and write a reflection and a severe reflection.
		Msg(1003082); // [Jiruo] Come on, now.

		Riko.Facial("Idle.Surprise_One").PlayAnim(8, 0.2f);

		Msg(1003083); // [Riko] Oww! I’m sorrrrry!
		Adv.MsgClose();

		// C018 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Riko), SeqOut(Jiruo));

		Reg.PlayAnim(9, 0.f);
		Adv.Wait(1.f);

		// C020 ---------------------------------------------------------------
		Msg_(1003084);// [Robot Boy] ...
		Msg(1003085); // [Robot Boy] Are they gone?

		// C021 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Msg(1003086); // [Robot Boy] I see. Get caught by that... and you won't get off lightly.
		Msg(1003087); // [Robot Boy] I stretched my arm on reflex, hid in the attic, and got through it, but...
		Msg(1003088); // [Robot Boy] Still, to think my arm stretches. What am I?
		Msg(1003089); // [Robot Boy] So, just as that girl said earlier, am I a robot?

		// C023 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);

		// Cxxx ---------------------------------------------------------------
		Riko.SetPos(0.f).Show();
		Riko.Facial("Idle.Sad_Close").PlayAnim(3).NoLook();

		Ctrl.BindSwitcher(4, Riko);
		Ctrl.SwitchCamera(4, false);

		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(1003090); // [Riko] ...Phew. I finally finished the essay.
		Msg(1003091); // [Riko] But...

		Riko.Facial("Idle.SmugFace").PlayAnim(2);

		Msg(1003092); // [Riko] Way to go, me! Fastest submission record update!
		Msg(1003093); // [Riko] Then I have to hurry back to my room and do something about robot boy...!

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.WarpPlayer(n"EvPlayer_S100320");
//		Adv.WarpPlayer(n"FromSt00_1");

		// MIA_1_003_30to
		SetEventNo(100330);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_003_30Supreme Treasure of the Abyss
	//
	//	[Location]: Belchero Orphanage, Riko's room
	//	[Time]: Night
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you examine Reg standing in Riko's room.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Hello100330_TalkEvent(const int id)
	{
		// Reg
		if(id == 20) OnExecEvent(n"Hello100330_Adv");
		// Generic character conversation event
		else return Common_TalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	ADV
	//-------------------------------------------------------------------------
	void Hello100330_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Riko   = Ctrl.SpawnActor( 10, "0011Riko"  , true, -1.f);
		auto Reg    = Ctrl.SpawnActor( 20, "0020Reg"   , true,  1.f);
		auto Nat    = Ctrl.SpawnActor(160, "0161Nat"   , true,  1.f);
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy", true, -1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomNightScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam21_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam22_C1");
		Ctrl.CreateSwitcher(3, 10, n"EvCam26_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(3, Nat);
		Ctrl.BindSwitcher(3, Shiggy);

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);
		auto LookTarget3 = Ctrl.LookAtCamera(3, 1);

		// C003 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.LookAt(Reg);
		Reg.LookAt(Riko, true);
		Nat.LookAt(LookTarget3, true);
		Shiggy.LookAt(LookTarget3, true);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(1003101); // [Riko] ...Hey, hey, robot boy. Can't you remember your own name?

		Reg.PlayAnim(4, 0.1f, false);

		Msg(1003102); // [Robot Boy] Indeed. I searched all over my body, but I couldn't find anything like a name at all.
		Msg(1003103); // [Riko] It's inconvenient without a name, so can I give you one?
		Msg(1003104); // [Riko] How about Reg?
		Msg(1003105); // [Robot Boy] Reg?
		Msg(1003106); // [Riko] Do you like it?
		Msg(1003107); // [Robot Boy] Yeah. If I had to say yes or no, then yeah, I do.

		Riko.Facial("Idle.Happy").PlayAnim(1);

		Msg(1003108); // [Riko] Then... from now on, you're Reg!
		Msg(1003109); // [Reg] Sure. Call me that.
		Msg(1003110); // [Reg] ...By the way, where did the name come from?
		Msg(1003111); // [Riko] That's the name of a dog I used to have!

		Reg.Facial("Idle.Sad_Close").StopAnim().PlayAnim(3);

		Msg_(1003112);// [Reg] ......
		Msg_(1003113); // [Reg] (...A dog... Irredeemable...)

		// C013 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Msg(1003114); // [Nat] So... what are you gonna do now?
		Msg(1003115); // [Nat] This guy... no, Reg is a Relic, right? How long do you plan to keep it hidden?

		// C014 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(2);

		Msg(1003116); // [Riko] Forever! I'll keep you secretly in my room! Okay?

		// C015 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Nat.Facial("Idle.Sad").PlayAnim(6);

		Msg(1003117); // [Nat] No way. Even a dog got found out.

		// C016 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Reg.Facial("Idle.Amazed");
		Nat.Facial("Idle.Normal").PlayAnim(0, 0.f);

		Msg_(1003118); // [Reg] (Being treated like a dog, as I expected...)

		Reg.Facial("Idle.Normal");

		// C017 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Shiggy.Facial("Idle.Angry").PlayAnim(1);

		Msg(1003119); // [Shiggy] About that, everyone. There's something I want to discuss about Reg.
		Msg(1003120); // [Shiggy] I looked all through the compilation of Recorded Relics.
		Msg(1003121); // [Reg] Recorded Relics?
		Msg(1003122); // [Shiggy] It's a so-called field guide of the main Relics excavated so far.

		// C020 ---------------------------------------------------------------
		Adv.PlayBgm(28); // Daily life 1
		Ctrl.SwitchCamera(1);	//Riko and Reg
		Riko.Facial("Idle.Happy_EyeOpen");

		Msg(1003123); // [Riko] Relics have Grades. They're classified by value and listed in the Compilation of Recorded Relics.
		Msg(1003124); // [Reg] Okay. I get it now.

		auto Pic2001 = Ctrl.SpawnPicture(2001, true).In();

		Msg(1003125); // [Riko] Grade-4 Relics are insignificant, or of unknown use. They are hard to use in place of existing tools.

		Pic2001.Out();

		auto Pic2002 = Ctrl.SpawnPicture(2002, true).In();

		Msg(1003126); // [Riko] Grade-3 Relics show high value or practicality. They are useful when cave raiding.

		Pic2002.Out();

		Msg(1003127); // [Riko] Grade-2 Relics introduce entirely new concepts and can change people's way of life. In addition, they are very useful when cave raiding.

		auto Pic2004 = Ctrl.SpawnPicture(2004, true).In();

		Riko.Facial("Idle.SmugFace").PlayAnim(2);

		Msg(1003128); // [Riko] And! Grade-1 Relics!
		Msg(1003129); // [Riko] This is something that could change the balance of power between nations!
		Msg(1003130); // [Riko] Objects that are extremely useful when cave raiding in the deeper levels.

		Pic2004.Out();

		auto Pic2005 = Ctrl.SpawnPicture(2005, true).In();

		Riko.Facial("Idle.SmugFace").PlayAnim(27);

		Msg(1003131); // [Riko] ...And then! And then! The most amazing Special Grade Relic!
		Msg(1003132); // [Riko] A Special Grade Relic is something that could change many nations, and even the world!

		Pic2005.Out();

		Msg(1003133); // [Riko] *huff huff*...

		// C027 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);
		Shiggy.Facial("Idle.Happy_EyeOpen");
		Riko.PlayAnim(0, 0.1f);

		Msg(1003134); // [Shiggy] Yeah. In the latest classification, that's how it is.

		// C028 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(1);
		Shiggy.PlayAnim(0, 0.f);

		Msg(1003135); // [Riko] Hey, Reg. The special-grade Relic, the Unheard Bell, was discovered by my mom!

		// C029 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Msg(1003136); // [Nat] Riko's mother is a legendary White Whistle... called Sovereign of Annihilation Lyza.

		// C030 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

//ToDo Sparkling eyes
		Riko.Facial("Idle.Happy_EyeOpen");

		Msg_(1003137); // [Reg] (What a dangerous name. I wonder what she did...)

		Msg(1003138); // [Riko] My mom is who I aspire to be!

		// C031 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Nat.Facial("Idle.Amazed").LookAt(Shiggy);

		Msg(1003139); // [Nat] Once Riko starts that story it goes on forever, so let's get back to talking about Reg, Shiggy.

		// C032 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Riko.Facial("Idle.Angry").PlayAnim(2).LookAt(LookTarget1);

		Msg(1003140); // [Riko] Boo! Come on!

		// C034 ---------------------------------------------------------------
		Adv.StopBgm(1.5f);
		Ctrl.SwitchCamera(3);

		Shiggy.Facial("Idle.Happy").PlayAnim(1);

		Msg(1003141); // [Shiggy] Hahaha. Sorry, Riko.

		Nat.LookAt(LookTarget3);
		Shiggy.Facial("Idle.Normal").PlayAnim(0);

		Msg(1003142); // [Shiggy] So, from what I saw, Grade-2, Grade-1, and Special Grade in the Relic Catalog... no matter where I looked...
		Msg(1003143); // [Shiggy] A Relic similar to Reg isn't listed.
		Msg(1003144); // [Shiggy] The functions of Reg we've checked so far either aren't in the Relic Catalog, or if they are, they're Grade-1 or above.
		Msg(1003145); // [Shiggy] Reg's body is a mass of Special Grade Relics, and probably one of the most valuable Relics in the history of the Abyss...
		Msg(1003146); // [Shiggy] It might be the Supreme Treasure of the Abyss (Aubade).

		// C035 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Riko.Facial("Idle.Happy").PlayAnim(1);

		Msg(1003147); // [Riko] That's super awesome!
		Msg(1003148); // [Riko] Even Mom hasn't found one of those!

		// C036 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Nat.Facial("Idle.Sad");

		Msg(1003149); // [Nat] ...So that means we "swiped" that Supreme Treasure of the Abyss?

		// C037 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Riko.Facial("Idle.Sad").PlayAnim(0, 0.2f);

		Msg(1003150); // [Riko] Ugh...! Wh-what if we announced the thing about Reg right now?

		// C038 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Shiggy.Facial("Idle.Angry").PlayAnim(1);
		Reg.PlayAnim(0, 0.f).LookAt(LookTarget1, true);

		Msg(1003151); // [Shiggy] They'd probably be taken away at once, their existence hidden as a Supreme Treasure of the Abyss...
		Msg(1003152); // [Shiggy] It'll probably be taken apart piece by piece...

		// C039 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Reg.Facial("Idle.Surprise_One").PlayAnim(2, 0.1f);

		Msg(1003153); // [Reg] What...!

		Reg.Facial("Idle.Sad");

		Msg(1003154); // [Riko] Ha... haaah... uuuh...

		// C041 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Nat.Facial("Idle.Angry").PlayAnim(7).LookAt(Shiggy);

		Msg(1003155); // [Nat] We're in a really bad situation. What shall we do?

		// C042 ---------------------------------------------------------------
		Shiggy.Facial("Idle.Angry").PlayAnim(2);

		Msg(1003156); // [Shiggy] Yeah. So let's just go for it and have the Leader meet Reg as a human!

		// C043 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Riko.Facial("Idle.Surprise_One").PlayAnim(8, 0.1f);

		Msg(1003157); // [Riko] Shiggy!? Seriously?

		// C044 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Riko), SeqOut(Reg));

		Reg.SetPos(0.f);
		Ctrl.ExecSeq(SeqIn(Reg));

		Msg_(1003158);// [Reg] ......
		Msg(1003159); // [Reg] I wonder... whether a plan like that will really work...

		// C045 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).Show();

		pause(); pause(); Adv.FadeIn();

		// C046 ---------------------------------------------------------------
		Msg(1003160); // [Reg] ...That worry of mine turned out to be unfounded.
		Msg(1003161); // [Reg] Though Leader Jiruo made a loaded remark, he accepted me.
		Msg(1003162); // [Reg] And so I became a student of Belchero Orphanage, and came to aim to be a Cave Raider...

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.WarpPlayer(n"FromSt00_5");

		// Change time to noon
		Adv.SetAbyssTimeAndReset(12, 0);
		Ctrl.SetLightScaleToAllActor(0.30f);

		SetEventNo(100331);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_003_31Accept 2 quests
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Hello100331_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Hello100331_Quest");
		// Generic character conversation event
		else return Common_TalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Accept quest
	//-------------------------------------------------------------------------
	void Hello100331_Quest()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo");

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);

		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(3021001); // [Jiruo] ...Hm?\n{NAME}huh.
		Msg(3021002); // [Jiruo] Good timing. I have a small favor to ask.

		// Accept quest: Defeat Man-toyer
		Adv.QuestOrders(2);
		// Accept quest: Eternal Fortunes
		Adv.QuestOrders(3);

		Msg(2006005); // [Jiruo] You can take your time. But don't push yourself.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEventNo(100332);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_003_32"Settle 2 quests"
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Hello100332_TalkEvent(const int id)
	{
		if(true
			// Jiruo
			&& id == 140
			// Quest clear? Defeat Man-toyer
			&& Adv.CanClearQuest(2)
			// Quest clear? Eternal Fortunes
			&& Adv.CanClearQuest(3)
		) OnExecEvent(n"Hello100332_Adv");
		// Generic character conversation event
		else return Common_TalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	ADV
	//-------------------------------------------------------------------------
	void Hello100332_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo");
		auto Riko  = Ctrl.SpawnActor( 10, "0011Riko", false, -1.f);
		auto Reg   = Ctrl.SpawnActor( 20, "0022Reg");
		auto RegB  = Ctrl.SpawnActor( 21, "0022Reg",  false,  1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam21_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(2, Riko);
		Ctrl.BindSwitcher(2, Reg);
		Ctrl.BindSwitcher(2, RegB);

		// Settle ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(2007063); // [Jiruo] ...You're back. It seems you completed the request.
		Msg(3017017); // [Jiruo] Let me get you the reward.

		// Settle quest: Defeat Man-toyer
		Adv.QuestClear(2);
		// Settle quest: Eternal Fortunes
		Adv.QuestClear(3);

		Adv.MsgClose();
		Adv.BlackFadeOut();
		Adv.Wait(2.f);

		// C047 ---------------------------------------------------------------
		Adv.PlayBgm(28); // Daily life 1

		Ctrl.SwitchCamera(2, false);
		Riko.LookAt(RegB);
		pause(); pause(); Adv.FadeIn();

		Msg_(1003163); // [Reg] Even so...
		Msg_(1003164); // [Reg] ...two months had passed.
		Msg_(1003165); // [Reg] I fit in surprisingly easily...

		Ctrl.ExecSeq(SeqOut(Reg));
		Riko.Facial("Idle.Happy_EyeOpen");
		Ctrl.ExecSeq(SeqIn(Riko, RegB), SeqIn(RegB, Riko));

		Msg(1003166); // [Riko] Ah! There you are, Reg!
		Msg(1003167); // [Riko] From here, we'll go to the Grand Pier together!

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_004_10to
		SetEventNo(100410);

		// Update event state
		UpdateEvent();

		Adv.WarpPlayer(n"FromSt00_2");

		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_1_004 "HelloArc: Departure
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_004_10Black Whistle Habo's triumphant return
	//
	//	[Location]: City of Orth, Grand Pier
	//	[Time]: day
	//	[Weather]: sunny
	//
	//	Note: When you move to the Grand Pier map, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Move to Orth
	//-------------------------------------------------------------------------
	void Hello100410_TravelEvent()
	{
		Adv.StopBgm(1.5f);			//BGMStop
		auto Ctrl = Adv.OnBeginEvent(true, false, true);

//Riko has moved from the orphanage, so orphanage clothes
//In the anime, just back from cave raiding in cave raiding clothes; in the original, orphanage clothes.

		// Character loading
		auto Riko     = Ctrl.SpawnActor( 10, "0011Riko",     true, -1.f);
		auto Reg      = Ctrl.SpawnActor( 20, "0022Reg",      true,  1.f);
		auto Habolg   = Ctrl.SpawnActor(100, "0100Habolg",   true,  1.f);
		auto RikoB    = Ctrl.SpawnActor( 11, "0011Riko",     true,  1.f);
		auto Jiruo    = Ctrl.SpawnActor(140, "0140Jiruo",    true,  0.f);
		auto Belchero = Ctrl.SpawnActor(130, "0130Belchero", false);
		auto HabolgB  = Ctrl.SpawnActor(101, "0100Habolg",   true, -1.f);
		Riko.PlayAnimNo = 0;
		Habolg.PlayAnimNo = 0;
		RikoB.PlayAnimNo = 15;
		Jiruo.PlayAnimNo = 0;
		Belchero.PlayAnimNo = 20;
		HabolgB.PlayAnimNo = 1;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvPos99");
		Ctrl.CreateSwitcher(2, 12, n"EvPos99");
		Ctrl.CreateSwitcher(3, 12, n"EvCam05_C1");
		Ctrl.CreateSwitcher(4, 10, n"EvCam05_C1");
		Ctrl.CreateSwitcher(5, 10, n"EvCam21_C1");
		Ctrl.CreateSwitcher(6, 61, n"EvCam40_C3");		//Director's office
		Ctrl.CreateSwitcher(7, 64, n"EvCam40_C4");		//Because the interior is too narrow to use12ofFOVChange
		Ctrl.CreateSwitcher(8, 65, n"EvCam40_C3");		//Director's office_Reg close-up
		
		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(2, Habolg);
		Ctrl.BindSwitcher(7, RikoB);
		Ctrl.BindSwitcher(7, HabolgB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.LookAt(Reg);
		Reg.LookAt(Riko, true);

		// Event background: Grand Pier
		auto Pic3007a = Ctrl.SpawnPicture(3007).Show();
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		// C001 ---------------------------------------------------------------
		Msg(1004001); // [Reg] So this is the Grand Pier.
		Msg(1004002); // [Reg] I suppose it's a splendid mechanical pier, but...
		Msg(1004003); // [Reg] But spanning this great pit, how thin and unreliable it is.

		Adv.PlayBgm(7); //city of Orth

		Reg.PlayAnim(8, 0.1f, false).NoLook();

		Msg(1004004); // [Reg] Even so, quite a lot of people have gathered.

		Reg.StopAnim().LookAt(Riko);
		Riko.Facial("Idle.Happy_EyeOpen");

		Msg(1004005); // [Riko] Of course. Uncle Habo's team came back! It's a triumphant return!
		Msg(1004006); // [Reg] Uncle Habo?
		Msg(1004007); // [Riko] He's the mister at Auntie's place!
		Msg(1004008); // [Reg] Ah, the spice shop's... Laffi's husband, huh.

		Riko.Facial("Idle.Happy").PlayAnim(1);

		Msg(1004009); // [Riko] I went all the way to the Inverted Forest, Habo!
		Msg(1004010); // [Riko] I'll ask just how upside-down it was!

		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(2);

		Msg(1004011); // [Riko] Oh, it’s Uncle Habo. Uncle Habo!

		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);
		Ctrl.DestroyPicture(Pic3007a);

		// C009 ---------------------------------------------------------------
		Riko.SetPos(-1.4f);
		Reg.SetPos(-1.f, false);

		Ctrl.BindSwitcher(2, Riko);
		Ctrl.BindSwitcher(2, Reg);
		Ctrl.SwitchCamera(2, false);

		Riko.LookAt(Habolg).PlayAnim(0);
		Reg.LookAt(Habolg, true);
		Habolg.LookAt(Riko, true);

		// Event background: Grand Pier
		auto Pic3007b = Ctrl.SpawnPicture(3007).Show();
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Habolg.Facial("Idle.Happy_EyeOpen");

		Msg(1004012); // [Habo] Oh, Riko. I just got back.
		Msg(1004013); // [Riko] Hey, Habo! Did you bring back any amazing Relics?

		Habolg.PlayAnim(4, 0.1f, false);

		Msg(1004014); // [Habo] Of course! Though it isn't a "Relic".
		Msg(1004015); // [Habo] ...Riko. It's something that concerns you.

		Adv.StopBgm(1.5f);			//BGMStop
		Riko.Facial("Idle.Normal");

		Msg(1004016); // [Riko] Huh!? To me?

		Habolg.StopAnim().PlayAnim(2);

		Msg(1004017); // [Habo] Yeah. Look at this.

		Adv.PlayBgm(32); // Mysterious

		// Popup: Lyza's White Whistle
		auto Pic2006 = Ctrl.SpawnPicture(2006, true).In();

		Msg(1004018); // [Riko] A White Whistle? This is...

		Habolg.Facial("Idle.Normal").PlayAnim(0);

		Msg(1004019); // [Habo] That... is the White Whistle of the Annihilator.
		Msg(1004020); // [Riko] Huh...!?
		Msg(1004021); // [Habo] It's Lyza's... the White Whistle of Lyza the Annihilator.

		Pic2006.Out();

		Msg(1004022); // [Reg] Lyza? That's...
		Msg(1004023); // [Riko] Yes. My mom's name...
		Msg(1004024); // [Habo] The White Whistle that is Lyza's soul crossed 10 years and returned to the city of Orth.
		Msg(1004025); // [Riko] Mom's White Whistle.

		// C024 ---------------------------------------------------------------
		Adv.StopBgm(1.5f);
		Adv.MsgClose();
		Adv.BlackFadeOut(2.f);

		Ctrl.DestroyPicture(Pic2006);
		Ctrl.DestroyPicture(Pic3007b);

		// C025 ---------------------------------------------------------------
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		Habolg.SetPos(1.f, true).Show();
		Reg.SetPos(-1.f, false).Show();
		Jiruo.SetPos(1.f, false).Show();
		Belchero.SetPos(-1.f, true).Show();
		Ctrl.BindSwitcher(7, Riko);
		Ctrl.BindSwitcher(6, Reg);
		Ctrl.BindSwitcher(6, Habolg);
		Ctrl.BindSwitcher(6, Jiruo);
		Ctrl.BindSwitcher(6, Belchero);

		Ctrl.SwitchCamera(6, false);		//Director's office from here
		Reg.NoLook();
		RikoB.LookAt(HabolgB).Facial("Idle.Sad").PlayAnim(15);
		HabolgB.LookAt(RikoB).Facial("Idle.Happy_EyeOpen");
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(2.f);

		Msg(1004026); // [Riko] Is it...really okay for me to keep this?
		Msg(1004027); // [Habo] Yeah, no problem.

		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.SwitchCamera(7, false);		//Director's office_Reverse shot
		Adv.Wait(0.5f);
		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn();

		Msg(1004028, 11); // [Riko] Even if I'm just a Red Whistle?


		Msg(1004029, 101); // [Habo] Yeah, it's all right. Unlike the other whistles, a White Whistle can only be used by its owner.
		Msg(1004030, 101); // [Habo] On top of all of them having unique designs... they're made by processing Relics.
		Msg(1004031, 101); // [Habo] With the hidden crest, they can't be forged either.
		Msg(1004032, 11); // [Riko] Umm...that's not really what I meant. Isn't there someone more worthy of it than me? Like a former member of my mother's squad or something?

		HabolgB.PlayAnim(0);

		Msg(1004033, 101); // [Habo] Whoa... don't be shy. It's customary for a relative to receive a White Whistle. Everyone's fine with it.
		Msg(1004034, 101); // [Habo] If the burden is too heavy... you can also leave it to the Cave Raider Guild.

		RikoB.NoLook();

		Msg_(1004035);// [Riko] ......

		// C036 ---------------------------------------------------------------
		Reg.SetPos(-1.f, false).Show();
		Jiruo.SetPos(1.f, false).Show();
		Belchero.SetPos(-1.f, true).Show();
		Ctrl.BindSwitcher(8, Reg);
		Ctrl.BindSwitcher(8, Jiruo);
		Ctrl.BindSwitcher(8, Belchero);
		Ctrl.SwitchCamera(8, false);		//Director's office from here
		Reg.NoLook();

		Msg(1004036); // [Reg] ...Riko...

		// C037 ---------------------------------------------------------------
		Ctrl.SwitchCamera(7, false);		//Director's office_Reverse shot
		RikoB.Facial("Idle.Normal").LookAt(Habolg);

		Msg(1004037, 11); // [Riko] I... I'll take it.

		Habolg.PlayAnim(4, 0.5f, false);

		Msg(1004038, 101); // [Habo] Yeah, that's good.

		Reg.LookAt(Habolg);

		Msg(1004039, 101); // [Habo] And another thing. There's also a sealed letter Lyza supposedly had.

		RikoB.PlayAnim(0);

		Msg(1004040, 11); // [Riko] A sealed envelope?
		Msg(1004041, 101); // [Habo] Yeah. It's something I received from the guardian of Seeker Camp, along with that White Whistle.
		Msg(1004042, 101); // [Habo] Since it belonged to a White Whistle, it's being examined... but Riko should be able to see it soon too.

		RikoB.Facial("Idle.Surprise_One").PlayAnim(2);

		Msg(1004043, 11); // [Riko] A sealed envelope from my mom. Are you saying it's a letter?

		Habolg.Facial("Idle.Happy").StopAnim().PlayAnim(1);

		Msg(1004044, 101); // [Habo] Hahahaha! I see! That's right!
		Msg(1004045, 101); // [Habo] No doubt it's a letter addressed to Riko!

		Habolg.Facial("Idle.Happy_EyeOpen").PlayAnim(0);

		Msg(1004046, 101); // [Habo] ...See you, Riko. Once the sealed letter can be viewed, I'll contact you.

		// C039 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(2.f);
		Reg.Hide();

		// C040 ---------------------------------------------------------------
		Riko.SetPos(1.f);

		Ctrl.BindSwitcher(5, Riko);
		Ctrl.BindSwitcher(5, Reg);
		Ctrl.SwitchCamera(5, false);
		Riko.Facial("Idle.Sad_Close").PlayAnim(15).NoLook();
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(2.f);

		Msg_(1004047);// [Riko] ......

		// Popup: Lyza's White Whistle
		Pic2006 = Ctrl.SpawnPicture(2006, true).In();

		Msg(1004048); // [Riko] Mom...

		Pic2006.Out();

		// C041 ---------------------------------------------------------------
		Reg.SetPos(-1.f);
		Ctrl.ExecSeq(SeqIn(Reg, Riko));

		Msg(1004049); // [Reg] ...So this is where you were, Riko. The Leader is calling you.

		Riko.Facial("Idle.Sad").LookAt(Reg);

		Msg(1004050); // [Riko] ...Ah, Reg.

		Reg.Facial("Idle.Sad");

		Msg(1004051); // [Reg] ...? Are you all right? You look gloomy.

		Riko.NoLook();

		Msg_(1004052);// [Riko] ......

		Riko.LookAt(Reg);

		Msg(1004053); // [Riko] Yeah. I was thinking about Mom a little.
		Msg(1004054); // [Riko] Listen. I told you I admire my mother, right?
		Msg(1004055); // [Riko] But... when my mother set out on her Last Dive, I was 2 years old.

		Reg.Facial("Idle.Normal");

		Msg(1004056); // [Reg] Last Dive?
		Msg(1004057); // [Riko] It's a White Whistle descending to the 6th Layer. Once they do, they can never come back again.

		Reg.Facial("Idle.Surprise_One").PlayAnim(2);

		Msg(1004058); // [Reg] What...!
		Msg(1004059); // [Riko] So I hardly remember anything about my mother...

		Reg.Facial("Idle.Normal").PlayAnim(0);

		Msg(1004060); // [Reg] Isn't there anyone who knows Lyza well?

		Riko.Facial("Idle.Normal");

		Msg(1004061); // [Riko] The Leader... was my mom's disciple, they said.
		Msg(1004062); // [Reg] Leader?

//		Reg.Facial("Idle.Happy_EyeOpen");

		Msg(1004063); // [Reg] Then this is perfect. Since we were called, how about asking about Lyza?

		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(0).PlayAnim(4, 0.5f, false);

		Msg(1004064); // [Riko] Yeah... Okay, let's do that.

		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic2006);

		// MIA_1_004_20to
		SetEventNo(100420);

		// Update event state
		UpdateEvent();

		Adv.WarpPlayer(n"EvPos24");

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_004_20Let's ask Jiruo about Lyza
	//
	//	[Location]: Belchero Orphanage, classroom (= Jiruo's usual placement location)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you talk to Jiruo.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Hello100420_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Hello100420_Adv");
		// Generic character conversation event
		else return Common_TalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	ADV
	//-------------------------------------------------------------------------
	void Hello100420_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Riko  = Ctrl.SpawnActor( 10, "0011Riko" , true,  1.f);
		auto Reg   = Ctrl.SpawnActor( 20, "0022Reg"  , true, -1.f);
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo", true,  0.f, false);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam01_C2");
		Ctrl.CreateSwitcher(3, 21, n"EvCam01_C3");
		Ctrl.CreateSwitcher(4, 22, n"EvCam01_C4");

		// Bind to camera
		Ctrl.BindSwitcher(2, Riko);
		Ctrl.BindSwitcher(2, Reg);
		Ctrl.BindSwitcher(1, Jiruo);

		// Switcher-only look-at
		auto LookTarget2 = Ctrl.LookAtCamera(2, 1);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.LookAt(LookTarget2).Facial("Idle.Sad");
		Reg.LookAt(LookTarget2, true);
		pause(); pause(); Adv.FadeIn();

		Msg(1004066); // [Jiruo] ...You came, Riko.

		// C002 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Riko.Facial("Idle.Sad").PlayAnim(2, 0.2f);

		Msg(1004067); // [Riko] H-Hey, Leader!

		// C003 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Msg(1004068); // [Jiruo] What is it?

		// C004 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg(1004069); // [Riko] What kind of person was my mother?

		Riko.PlayAnim(0);

		Msg(1004070); // [Riko] Despite being one of the White Whistles I admire so much, I can't even remember her face. I'm not exactly sad...

		Riko.PlayAnim(2);

		Msg(1004071); // [Riko] But I feel like the person I was aiming for suddenly disappeared...

		// C007 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Jiruo.PlayAnim(7);

		Msg(1004072); // [Jiruo] As a Cave Raider, Lyza is the legendary White Whistle everyone says she is.
		Msg(1004073); // [Jiruo] That said... I've almost never gone along on a cave raid myself.

		Jiruo.PlayAnim(3, 0.75f);

		Msg(1004074); // [Jiruo] I only really know Lyza as she was on the surface: arrogant and mischievous.

		Jiruo.Facial("Idle.Painful");

		Msg(1004075); // [Jiruo] A heavy drinker and quick to fight, his pranks go too far, and you can never tell how much of what he says is a lie.

		Jiruo.Facial("Idle.Problem");

		Msg(1004076); // [Jiruo] On top of that, a terrible picky eater... If she weren't a White Whistle, she'd just be a weirdo.

		// C012 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Riko.Facial("Idle.Normal").PlayAnim(3);
		Reg.Facial("Idle.Amazed").PlayAnim(3);

		Msg_(1004077);// [Riko] ......
		Msg(1004078); // [Reg] They seem... like an irredeemable person.

		// C014 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Jiruo.Facial("Idle.Problem").PlayAnim(0, 0.75f);
		Riko.PlayAnim(0, 0.1f);
		Reg.Facial("Idle.Normal").PlayAnim(0, 0.f);

		Msg(1004079); // [Jiruo] Yeah. Absolutely right. She really was an outrageous person.

		// C015 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Riko.PlayAnim(2);

		Msg_(1004080);// [Riko] ......

		// C016 ---------------------------------------------------------------
		Adv.PlayBgm(29); // Daily life 2
		Ctrl.SwitchCamera(1);

		Jiruo.Facial("Idle.Normal").PlayAnim(6);

		Msg(1004081); // [Jiruo] That was already 12 years ago... No, maybe a little longer.

		Jiruo.PlayAnim(2);

		Msg(1004082); // [Jiruo] At that time, Lyza, who had only just become pregnant with you...
		Msg(1004083); // [Jiruo] Even while with child, she ended up diving with the survey team as far as the 4th Layer.

		// C019 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Riko.Facial("Idle.Surprise_One").PlayAnim(0);

		Msg(1004084); // [Riko] Eh...? Why would it come to that...?

		// C020 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Riko.NoLook().Facial("Idle.Sad");
		Reg.NoLook(true).Facial("Idle.Surprise_One").PlayAnim(2, 0.f);

		Msg(1004085); // [Jiruo] It was a special order from the country. A White Whistle has no choice but to obey.

		Ctrl.ExecSeq(SeqOut(Jiruo));
		Jiruo.SetPos(1.f);
		Ctrl.ExecSeq(SeqIn(Jiruo));

		// Unheard Bell
		auto Pic2005 = Ctrl.SpawnPicture(2005, true).In();

		Msg(1004086); // [Jiruo] It was to retrieve the Time-Stopping Bell (Unheard Bell), a special-grade Relic found in the depths.

		Jiruo.Facial("Idle.Angry");

		Msg(1004087); // [Jiruo] This cave raiding was harsh and lasted ten months. Clashes with foreign Cave Raiders happened often, and the survey team was nearly wiped out.

		Pic2005.Hide();

		// C023 ---------------------------------------------------------------
		Jiruo.SetPos(0.f, false);	//true_front row false_back row

		Ctrl.BindSwitcher(3, Riko);
		Ctrl.BindSwitcher(3, Reg);
		Ctrl.BindSwitcher(3, Jiruo);
		Ctrl.SwitchCamera(3);

		Jiruo.Facial("Idle.Normal");

		Msg(1004088); // [Jiruo] Your father, Black Whistle Torka, also lost his life. You were born in the midst of that.

		Riko.Facial("Idle.Surprise_One").PlayAnim(2);

		Msg(1004089); // [Riko] Huh?
		Msg(1004090); // [Reg] Then, was Riko born in the Abyss?
		Msg(1004091); // [Jiruo] Right. So Riko was born in the depths of the Abyss.

		// C027 ---------------------------------------------------------------
		Ctrl.BindSwitcher(4, Riko);
		Ctrl.BindSwitcher(4, Reg);
		Ctrl.BindSwitcher(4, Jiruo);
		Ctrl.SwitchCamera(4);

		Riko.PlayAnim(13, 0.2f);

		Msg(1004092); // [Riko] ...Huh!?
		Msg(1004093); // [Riko] From a place that deep, how did I manage to come back to the surface...?

		// C029 ---------------------------------------------------------------
		Jiruo.SetPos(1.f);
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.SwitchCamera(1, false);

		Riko.Facial("Idle.Sad").PlayAnim(2).LookAt(LookTarget2);
		Reg.Facial("Idle.Sad").PlayAnim(0, 0.f).LookAt(LookTarget2, true);

		// Curse-warding basket(3017)
		auto Pic2004 = Ctrl.SpawnPicture(2004, true).In();

		Jiruo.Facial("Idle.Normal").PlayAnim(7);

		Msg(1004094); // [Jiruo] It's thanks to the Curse-warding basket that Lyza brought.
		Msg(1004095); // [Jiruo] But to bring you back, box and all, Lyza gave up the Unheard Bell.

		Pic2004.Out();

		Ctrl.ExecSeq(SeqOut(Jiruo));
		Jiruo.SetPos(0.f);
		Jiruo.Facial("Idle.Angry").PlayAnim(2);
		Ctrl.ExecSeq(SeqIn(Jiruo));

		Msg(1004096); // [Jiruo] Don't think it's only natural just because she's your mother.
		Msg(1004097); // [Jiruo] A Special Grade Relic is something that could even change the balance between nations. Bring one back, and the city prospers, and the team's future is assured.

		Jiruo.Facial("Idle.Normal").PlayAnim(0);

		Msg(1004098); // [Jiruo] Far too heavy to weigh. Even so, Lyza chose you.

		Jiruo.PlayAnim(2);

		Msg(1004099); // [Jiruo] Prestige and riches, her comrades and their trust, you were so important to her that she was willing to give up all of that.

		// C035 ---------------------------------------------------------------
		Ctrl.BindSwitcher(2, Riko);
		Ctrl.BindSwitcher(2, Reg);
		Ctrl.SwitchCamera(2);

		Msg(1004100); // [Riko] Mom...

		// C036 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Jiruo.PlayAnim(0);
		Ctrl.BindSwitcher(3, Riko);
		Ctrl.BindSwitcher(3, Reg);
		Riko.NoLook().PlayAnim(0);
		Reg.NoLook(true).PlayAnim(2, 0.f);

		Msg(1004101); // [Jiruo] Riko... you are choosing your own path, undaunted by the pressure of your great mother.
		Msg(1004102); // [Jiruo] What Lyza risked her life to protect is still going strong to this day.

		// C037 ---------------------------------------------------------------
		Jiruo.SetPos(0.f, false);	//true_front row false_back row
		Ctrl.BindSwitcher(3, Jiruo);
		Ctrl.SwitchCamera(3);

		Riko.PlayAnim(15);

		Msg_(1004103);// [Riko] ......

		Riko.LookAt(Jiruo).Facial("Idle.Normal").PlayAnim(2);
		Reg.PlayAnim(0);

		Msg(1004104); // [Riko] I'll do my best, Leader!

		Riko.Facial("Idle.Happy");
		Reg.Facial("Idle.Normal");

		Msg(1004105); // [Riko] Mom... I'm going after White Whistle Lyza!

		// C040 ---------------------------------------------------------------
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.SwitchCamera(1);

		Ctrl.BindSwitcher(2, Riko);
		Ctrl.BindSwitcher(2, Reg);
		Riko.Facial("Idle.Normal").PlayAnim(0).LookAt(LookTarget2);
		Reg.LookAt(LookTarget2, true);

		Msg_(1004106);// [Jiruo] ......

		Jiruo.PlayAnim(7);

		Msg(1004107); // [Jiruo] ...I received a message from the Cave Raider Headquarters.
		Msg(1004108); // [Jiruo] Permission to view Lyza's sealed letter has been granted. Go.

		// C043 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg(1004109); // [Riko] Understood! The Cave Raider Guild Headquarters, right?

		// C044 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Msg(1004110); // [Jiruo] Reg! You go along too. Riko on her own is too risky. I can't stand to watch.

		// C045 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Reg.PlayAnim(10, 0.5f, false);

		Msg(1004111); // [Reg] Roger.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_004_30to
		SetEventNo(100430);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_004_30"View Lyza's sealed letter"
	//
	//	Place: Orth East District, Cave Raider Guild Headquarters
	//	[Time]: Evening (= not a requirement, but if following the original comic)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Move to the Cave Raider Guild headquarters, or the Cave Raider Guild's
	//	 When you talk to a mob character, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Move to Orth
	//-------------------------------------------------------------------------
	void Hello100430_TravelEvent()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent(true, false, true);

		// Character loading
		auto Union = Ctrl.SpawnActor(300, "0300UnionMember", true);
		auto Reg   = Ctrl.SpawnActor( 20, "0022Reg"		   , true, -1.f);
		auto Riko  = Ctrl.SpawnActor( 10, "0011Riko"	   , true,  1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Cannot set the time in Orth
//		Adv.SetAbyssTimeAndReset(16, 0);

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");
		Ctrl.CreateSwitcher(2, 10, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(2, Riko);
		Ctrl.BindSwitcher(2, Reg);
		Ctrl.BindSwitcher(1, Union);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		// Event background: Cave Raider Guild Headquarters
		auto Pic1003 = Ctrl.SpawnPicture(1003).Show();

		pause(); pause(); Adv.FadeIn();

		Msg(1004116); // [Cave Raider Guild Member] ...I've been waiting for you.

		Union.PlayAnim(1);

		Msg(1004117); // [Cave Raider Guild Member] I shall disclose the sealed letter of Lyza the Annihilator.
		Msg(1004118); // [Cave Raider Guild Member] I will be present, but please do not touch it...

		// C004 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		Ctrl.DestroyActor(Union);

		// C005 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious
		Ctrl.SwitchCamera(2, false);
		pause(); pause(); Adv.FadeIn();

		// Popup: Letter on the desk
		auto Pic2007 = Ctrl.SpawnPicture(2007, true).In();

		Msg(1004119); // [Riko] What is all this?
		Msg(1004120); // [Riko] Even though Mom dove 10 years ago...
		Msg(1004121); // [Riko] Not one of these is in the Recorded Relics field guide... I've never even seen any of them before...

		Riko.PlayAnim(2, 0.2f);

		Msg(1004122); // [Riko] Th-This is!

		Pic2007.Out();

		// C006 ---------------------------------------------------------------
		// Popup: Letter that looks like Reg
		auto Pic2008 = Ctrl.SpawnPicture(2008, true).In();

		Msg(1004123); // [Reg] That looks like me.
		Msg(1004124); // [Riko] Yeah... It's different in places, but...

		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);
		Ctrl.DestroyPicture(Pic2007);

		Pic1003.Hide();
		Riko.Hide();
		Reg .Hide();

		auto Pic1012 = Ctrl.SpawnPicture(1012).Show();

		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(1004125); // [Sealed Letter] Human-shaped shadow. Identity unknown. Encountered where the 7th Layer was close at hand.
		Msg(1004126); // [Letter] It has been watching me intently for some time. Fool. You are being watched by me as well.
		Msg(1004127); // [Sealed Letter] About the size of a human child. It looks as if it is wrapped in rags.
		Msg(1004128); // [Sealed Letter] Disproportionately large limbs and head. Perhaps it is armor, or something.
		Msg(1004129); // [Sealed Letter] It has a different air from a Narehate, but...
		Msg(1004130); // [Sealed Letter] I tried calling out, but it fled. With astonishing leaping power, "upward."
		Msg(1004131); // [Sealed Letter] To climb from this depth without difficulty... Could it be that it is not human? Where did it come from in the first place?

		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);
		Ctrl.DestroyPicture(Pic2008);

		// C009 ---------------------------------------------------------------
		Pic1012.Hide();

		Pic1003.Show();
		Riko.Show();
		Reg .Show();

		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.f);

		Msg_(1004132);// [Reg] ......

		Adv.StopBgm();
		Riko.PlayAnim(0).LookAt(Reg);

		Msg(1004133); // [Riko] ...Reg...
		Msg(1004134); // [Reg] ...Riko. Next to it is a paper with nothing but writing. For a letter... it's short.

		// C012 ---------------------------------------------------------------
		// Popup: Letter (Waiting at the bottom of the Abyss)
		auto Pic2009 = Ctrl.SpawnPicture(2009, true).In();

		Riko.PlayAnim(0).NoLook();

		Msg(1004135); // [Riko] Umm... Let's see.
		Msg(1004136); // [Riko] "At the Abyss's..."
		Msg(1004137); // [Riko] At the bottom of the Abyss, I'll be waiting...

		Pic2009.Out();

		// C013 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);

		Ctrl.DestroyPicture(Pic2009);
		Ctrl.DestroyPicture(Pic1003);

		Ctrl.DestroyActor(Reg);

		// Event background: Belchero Orphanage
		auto Pic1009 = Ctrl.SpawnPicture(1009, true).Show();

		pause(); pause(); Adv.FadeIn(1.5f);

		Adv.Wait(0.5f);

		Adv.BlackFadeOut(1.5f);
		Ctrl.DestroyPicture(Pic1009);

		// C015 ---------------------------------------------------------------
		//	[Location]: Belchero Orphanage classroom
		//	[Time]: Night
		//	[Weather]: unspecified (sunny)

		// Character loading
		auto Nat    = Ctrl.SpawnActor(160, "0161Nat"   , true, -1.f);
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy", true, -1.f, false);

		// Wait for loading
		Ctrl.WaitLoading();

		// Change the time to night
		Adv.SetAbyssTimeAndReset(20, 0);

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomNightScale);

		// Create switcher
		Ctrl.CreateSwitcher(2, 10, n"EvCam51_C1");

		// Bind to camera
		Ctrl.BindSwitcher(2, Riko);
		Ctrl.BindSwitcher(2, Nat);
		Ctrl.BindSwitcher(2, Shiggy);

		// C016 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2, false);
		Riko.LookAt(Nat);
		Nat.LookAt(Riko, true);
		Shiggy.LookAt(Riko, true);

		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.5f);

		Msg(1004138); // [Shiggy] This, see... A paper scrap of Waiting at the Bottom of the Abyss.
	
		Shiggy.Facial("Idle.Sad").PlayAnim(3);
	
		Msg(1004139); // [Shiggy] Why do you end up swiping things...

		Riko.Facial("Idle.Angry").PlayAnim(2, 0.2f);

		Msg(1004140); // [Riko] Well, 'cause my mother wrote that letter to me...
		Msg(1004141); // [Riko] So it's mine!

		// C018 ---------------------------------------------------------------
		Nat.Facial("Idle.Sad").PlayAnim(1);
		Shiggy.PlayAnim(0);

		Msg(1004142); // [Nat] So... what are you planning to do, Riko?

		Riko.PlayAnim(0);

		Msg(1004143); // [Riko] I'm aiming for the bottom of the Abyss, where Mom is waiting.

		Nat.Facial("Idle.Surprise_One").PlayAnim(0);
		Shiggy.Facial("Idle.Surprise_One");

		Msg(1004144); // [Nat] Hey now, are you serious?!

		Riko.PlayAnim(4, 0.5f, false);

		Msg(1004145); // [Riko] Yes. That’s why I want your help!

		Nat.Facial("Idle.Angry");
		Shiggy.Facial("Idle.Normal");
		Adv.PlayBgm(29); // Daily life 2

		Msg(1004146); // [Nat] ...I'm against it.
		Msg(1004147); // [Nat] You say the bottom of the Abyss so lightly...
		Msg(1004148); // [Nat] If you go, you'll never come back!!?

		Riko.StopAnim().PlayAnim(2);

		Msg(1004149); // [Riko] What, now of all times? I'm aiming to be a White Whistle!
		Msg(1004150); // [Riko] Of course I'm prepared for that!

		Nat.Facial("Idle.Sleep").PlayAnim(5, 0.1f, false);

		Msg(1004151); // [Nat] No, Riko doesn't get it.

		Nat.Facial("Idle.Angry");

		Msg(1004152); // [Nat] You'll never be able to see everyone here again.

		Riko.NoLook().PlayAnim(3);

		Msg(1004153); // [Riko] That's right.

		Nat.NoLook().StopAnim().PlayAnim(8, 0.3f);

		Msg(1004154); // [Nat] Going to hang out at Auntie's, or getting taught by the Leader...
		Msg(1004155); // [Nat] You won't be able to play with us anymore...!

//ToDo Crying face
		Riko.Facial("Idle.Sad");
		Nat.LookAt(Riko).PlayAnim(2, 0.3f);

		Msg(1004156); // [Riko] That's right!
		Msg(1004157); // [Riko] That's why... uh...

		Riko.LookAt(Nat).PlayAnim(16);

		Msg(1004158); // [Riko] Come on! I-I'm saying I get it!
		Msg_(1004159);// [Nat] ......

		Adv.StopBgm();
		Shiggy.Facial("Idle.Sad").LookAt(Nat);

		Msg(1004160); // [Shiggy] Hey, Nat. Riko's resolve seems firm, and pushing any further would only hurt her.
		Msg_(1004161);// [Nat] ......

		Nat.PlayAnim(0).LookAt(Riko);

		Msg(1004162); // [Nat] Fine. Whatever.

		Shiggy.LookAt(Riko);

		Msg(1004163); // [Nat] But, Riko. Are you taking Reg along too?
		Msg(1004164); // [Nat] You're thinking it'll work out somehow just because Reg is there, aren't you.

		Riko.NoLook().Facial("Idle.Sad").PlayAnim(3);

		Msg(1004165); // [Riko] I... haven't said a single word to Reg telling him to come along.
		Msg(1004166); // [Nat] ...Huh!?
		Msg(1004167); // [Riko] Keeping Reg all to myself feels kind of wrong.
		Msg(1004168); // [Riko] Besides, Reg... if you went while your memories still haven't returned, it would be really dangerous.
		Msg(1004169); // [Shiggy] So, Riko, are you going to leave Reg behind?
		Msg(1004170); // [Riko] I-I don't know, but...

		Nat.Facial("Idle.Angry").NoLook().PlayAnim(8, 0.2f);

		Msg(1004171); // [Nat] Ah, geez! Hurry up and go check how Reg feels!

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.WarpPlayer(n"FromSt00_5");

		// MIA_1_004_40to
		SetEventNo(100440);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_004_40"Reg decides to descend into the Abyss"
	//
	//	[Location]: Belchero Orphanage, Riko's room
	//	[Time]: Night
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you talk to Reg in Riko's room.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Hello100440_TalkEvent(const int id)
	{
		// Reg
		if(id == 22) OnExecEvent(n"Hello100440_Adv");
		// Generic character conversation event
		else return Common_TalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Confine to the Belchero Orphanage
	//-------------------------------------------------------------------------
	void Hello100440_TravelEvent()
	{
		auto Ctrl = Adv.OnBeginEvent(false, false, true);

		Msg(1004172); // [Riko] I have to go see Reg. I'll tell him my resolve properly.

		Adv.OnEndEvent(false);
	}
	//-------------------------------------------------------------------------
	//	ADV
	//-------------------------------------------------------------------------
	void Hello100440_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Reg    = Ctrl.SpawnActor( 20, "0022Reg"   , false,  1.f);
		auto Riko   = Ctrl.SpawnActor( 10, "0011Riko"  , false, -1.f);
		auto Nat    = Ctrl.SpawnActor(160, "0161Nat"   , true , -1.f);
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy", true , -1.f, false);
		auto RikoB  = Ctrl.SpawnActor( 11, "0011Riko"  , true ,  1.f);
		auto RegB   = Ctrl.SpawnActor( 21, "0022Reg");
		Riko.PlayAnimNo = 0;
		RikoB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomNightScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam20_C1");
		Ctrl.CreateSwitcher(2, 36, n"EvCam20_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(2, Nat);
		Ctrl.BindSwitcher(2, Shiggy);
		Ctrl.BindSwitcher(2, RikoB);
		Ctrl.BindSwitcher(1, RegB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		RegB.Facial("Idle.Sleep").PlayAnim(3, 0.f);
		Riko.LookAt(RegB);
		RikoB.LookAt(Nat).Facial("Idle.Happy_EyeOpen");
		pause(); pause(); Adv.FadeIn();

		Msg(1004178, 21); // [Reg] So I am, without a doubt, a robot?
		Msg(1004179, 21); // [Reg] Then, is the figure in Lyza's sealed letter me from before I lost my memory? What in the world was I made for?
		Msg(1004180, 21); // [Reg] Shiggy called it the Supreme Treasure of the Abyss... Am I a Relic too?

		Adv.PlayBgm(28); // Daily life 1

		RegB.Facial("Idle.Angry").PlayAnim(2);

		Msg(1004181, 21); // [Reg] I want to know.
		Msg(1004182, 21); // [Reg] I want to know what I really am!

		RegB.PlayAnim(0);

		Msg(1004183, 21); // [Reg] Life here is fun, and parting from them is painful too...
		Msg(1004184, 21); // [Reg] But...

		RegB.Facial("Idle.Angry").PlayAnim(4, 0.2f, false);

		Msg(1004185, 21); // [Reg] I want to confirm what I am.
		Msg(1004186); // [Riko] Really?

		// C006 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(RegB));
		Reg.Facial("Idle.Angry");
		Ctrl.ExecSeq(SeqIn(Riko, Reg), SeqIn(Reg, Riko));

		Msg(1004187); // [Riko] Is that... how you really feel, Reg?
		Msg(1004188); // [Reg] That's right. There's... only one clue.
		Msg(1004189); // [Reg] It's the one that says the answer is at the bottom of the Abyss.
		Msg(1004190); // [Reg] Maybe why I was made, and the reason I came to Orth, too...
		Msg(1004191); // [Reg] If we reach the bottom of the Abyss, maybe all of those will be found...

		Reg.PlayAnim(2);

		Msg(1004192); // [Reg] I have a feeling that's it. So I think I'll aim for the bottom of the Abyss.
		Msg(1004193); // [Reg] Even if Riko refuses, I intend to follow.

		Riko.PlayAnim(5, 0.5f, false);

		Msg(1004194); // [Riko] I wouldn't do that. I just can't bring myself to say it... I want to go see Mom, though.

		Reg.Facial("Idle.Happy_EyeOpen");

		Msg(1004195); // [Reg] I understood how Riko felt. I will protect you to the bottom of the Abyss.

//Todo Crying face
		Adv.StopBgm();
		Riko.Facial("Idle.Sad").StopAnim().PlayAnim(1);

		Msg(1004196); // [Riko] Reg~~! Ah, ah, thank you~~! Let's go together~~!

		Reg.PlayAnim(0).PlayAnim(4, 0.2f, false);

		Msg(1004197); // [Reg] Of course.
		Msg(1004198); // [Shiggy] I think we are set.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C006 ---------------------------------------------------------------
		Reg.SetPos(1.f, false);
		Ctrl.BindSwitcher(2, Reg);
		Ctrl.SwitchCamera(2, false);

		Reg .LookAt(Nat, true).StopAnim(0.f);
		Nat .LookAt(RikoB, true);
		Shiggy.LookAt(RikoB, true);

		pause(); pause(); Adv.FadeIn();

		RikoB.Facial("Idle.Happy").PlayAnim(4, 0.5f, false);
		Shiggy.Facial("Idle.Happy_EyeOpen");

		Msg(1004199, 11); // [Riko] Yeah!

		RikoB.Facial("Idle.Normal");
		Reg.Facial("Idle.Normal");
		Nat.Facial("Idle.Angry");
		Shiggy.Facial("Idle.Normal");

		Msg(1004200); // [Nat] ...Hey, Riko.
		Msg(1004201); // [Nat] Sorry to burst your bubble, but let me say this anyway.
		Msg(1004202); // [Nat] You... Are you really going to go see your mom?
		Msg(1004203, 11); // [Riko] That's right. Mom said she's waiting at the bottom of the Abyss.

		Nat.NoLook().PlayAnim(8, 0.3f);

		Msg(1004204); // [Nat] You think someone could live 10 years in a place like that?!?

		Adv.PlayBgm(29); // Daily life 2

		RikoB.Facial("Idle.Sad").StopAnim().PlayAnim(8, 0.2f);

		Msg(1004205, 11); // [Riko] Wh-What are--
		Msg(1004206); // [Nat] Don't you get it! Why was the whistle brought up!
		Msg(1004207); // [Nat] Your mom... has been dead for a long time!!!

		RikoB.Facial("Idle.Angry").PlayAnim(16, 0.2f);

		Msg(1004208, 11); // [Riko] Th-That's not true!
		Msg(1004209); // [Nat] It could be!
		Msg(1004210, 11); // [Riko] Ughhh!

//		RikoB.NoLook();

		Msg(1004211, 11); // [Riko] Even if... what Nat says is true...
		Msg(1004212, 11); // [Riko] I'm still going!

//		RikoB.LookAt(Nat);

		Msg(1004213, 11); // [Riko] I'll confirm that with my own eyes!
		Msg(1004214, 11); // [Riko] That's what a Cave Raider does!

		Nat.LookAt(RikoB).Facial("Idle.Sad").PlayAnim(2, 0.2f);

		Msg_(1004215);// [Nat] *gasp*
		Msg(1004216); // [Reg] Right. No matter what, you have to see it with your own eyes.

		Nat.NoLook().Facial("Idle.Angry").PlayAnim(3);

		Msg_(1004217);// [Nat] ......

		Nat.PlayAnim(8, 0.3f);

		Msg(1004218); // [Nat] ...Then I don't care anymore!

		Nat.PlayAnim(9);

		Msg(1004219); // [Nat] Just do whatever you guys want!

		Adv.StopBgm();
		RikoB.Facial("Idle.Sad").PlayAnim(0);

		Msg(1004220, 11); // [Riko] Nat...
		Msg(1004221); // [Nat] If it had been just Riko, I was going to stop her no matter what it took...
		Msg(1004222); // [Nat] Reg! Take care of Riko!

		Reg.Facial("Idle.Happy_EyeOpen").PlayAnim(4, 0.1f, false);

		Msg(1004223); // [Reg] Yes. Roger!
		Msg(1004224); // [Shiggy] So... when are you leaving?

		RikoB.Facial("Idle.Normal");

		Msg(1004225, 11); // [Riko] I'm going to wait for dawn and dive into the Abyss!

		Shiggy.Facial("Idle.Happy_EyeOpen");

		Msg(1004226); // [Shiggy] Then it might be best to descend from the Wharf Quarter in the slums.

		Shiggy.LookAt(Nat);

		Msg(1004227); // [Shiggy] ...Why don't you show them around, Nat.
		Msg(1004228); // [Nat] Why me?!
		Msg(1004229); // [Shiggy] Because you know a lot, right? About the Wharf Quarter.
		Msg_(1004230);// [Nat] ......

//		Nat.Facial("Idle.Angry_Close").PlayAnim(10);
		Nat.Facial("Idle.Sleep").PlayAnim(10);

		Msg(1004231); // [Nat] ...Fine! I just have to guide you, right?!
		Msg(1004232); // [Nat] There's a good spot for going down into the Abyss. Follow me.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_004_50to
		SetEventNo(100450);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}

}; // class HelloEvent80
