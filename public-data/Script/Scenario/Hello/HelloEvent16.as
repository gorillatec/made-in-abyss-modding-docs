//*****************************************************************************
//	Map16 2nd Layer / Seeker Camp interior
//
//	MIA_1_008 "Hello" Arc: The Immovable
//	MIA_1_009 "Hello" arc: Survival Training
//	MIA_1_010 "Hello" Arc: Epilogue
//*****************************************************************************
import Scenario.Hello.HelloEvent16_Com;

class HelloEvent16 : HelloEvent16_COMMON
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// Except the Reg battleHUDhide
		Adv.PC.SetHUDControl(false);

		// Curse-warding basket
		Adv.RemoteEvent(
			EvNo > 100850 && EvNo < 100910 ? n"OnOpenBasket" : n"OnCloseBasket"
		);

		// MIA_1_009_41Clear the survival training
		if(EvNo == 100941)
		{
			OnExecEvent(n"Hello100941_Adv");
			return true;
		}

		// Update event state
		UpdateEvent();

		// When starting from the destination selection
		if(!bIsLoadGame || GetEvFlag(EEventFlag::IS_SELECT_DESTINATION))
		{
			Adv.PlayGameBgm(24);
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
		// MIA_1_008_30Conversation with Ozen
			 if(EvNo == 100830) Hello100830_TalkSetup();
		// MIA_1_008_40Conversation with Marulk
		// MIA_1_008_50Riko's upbringing
		// MIA_1_009_10Survival training
		// MIA_1_009_50The truth of the Abyss
		// MIA_1_010_10 Epilogue
		else if(EvNo >= 100840 && EvNo <= 101010) Common_TalkSetup();

		Adv.StoreTalkActorShowFlag();

		// Update event state
		UpdateEventState();
		// Exclamation mark and collision settings
		UpdateCautionAndCollision();

		// Prohibit movement outside
		Adv.bMapChangeBlocked = EvNo < 100910 || EvNo >= 100941;
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// Ozen's exclamation mark settings
		TalkOzen  .ShowCaution(EventStatus.GetCautionType(16,  40));
		// Marulk's exclamation mark settings
		TalkMarulk.ShowCaution(EventStatus.GetCautionType(16, 180));
	}
	//*************************************************************************
	//	Character conversation event
	//*************************************************************************
	bool CharaTalkEvent(const int EvNo, const int CharaID) override
	{
		// MIA_1_008_30Conversation with Ozen
			 if(EvNo == 100830) return Hello100830_TalkEvent(CharaID);
		// MIA_1_008_40Conversation with Marulk
		else if(EvNo == 100840) return Hello100840_TalkEvent(CharaID);
		// MIA_1_008_50Riko's upbringing
		else if(EvNo == 100850) return Hello100850_TalkEvent(CharaID);
		// MIA_1_009_10Survival training
		else if(EvNo == 100910) return Common_TalkEvent(CharaID);
		// MIA_1_009_50The truth of the Abyss
		else if(EvNo == 100950) return Hello100950_TalkEvent(CharaID);
		// MIA_1_010_10 Epilogue
		else if(EvNo == 101010) return Hello101010_TalkEvent(CharaID);

		return false;
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_1_008_50Riko's upbringing
			 if(EvNo == 100850) Hello100850_C030_Adv();
		// MIA_1_008_60After the battle with Ozen
		else if(EvNo == 100860) Hello100860_Adv();
		// MIA_1_009_50The truth of the Abyss
		else if(EvNo == 100950) Hello100950_C026_Adv();
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		OnExecEvent(n"Hello100860_Seq");
	}
	//*************************************************************************
	//	Death
	//*************************************************************************
	bool OnDeathEvent(const int EvNo) override
	{
		if(EvNo == 100851)
		{
			OnExecEvent(n"Hello100860_Seq");
			return true;
		}

		return false;
	}
//*****************************************************************************
//	MIA_1_008 "Hello" Arc: The Immovable
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_008_30Conversation with Ozen
	//
	//	[Location]: Seeker Camp, reception room
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Ozen in the reception room (or the hall?)
	//	 When you talk to them, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Setup character for conversation
	//-------------------------------------------------------------------------
	void Hello100830_TalkSetup()
	{
		// Setup character for conversation
		Common_TalkSetup();

		Adv.WarpPlayer(n"FromSt16_1");
	}
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Hello100830_TalkEvent(const int id)
	{
		// Ozen
		if(id == 40) OnExecEvent(n"Hello100830_Adv");
		// Generic character conversation event
		else return Common_TalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	ADV
	//-------------------------------------------------------------------------
	void Hello100830_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Riko   = Ctrl.SpawnActor( 10, "0010Riko"  , true , -1.4f);
		auto Ozen   = Ctrl.SpawnActor( 40, "0040Ozen"  , true ,  1.f, false);
		auto Reg    = Ctrl.SpawnActor( 20, "0020Reg"   , true,  -1.f, false);
		auto Marulk = Ctrl.SpawnActor(180, "0180Marulk", false, -1.f);
		Ozen.OffsetYaw = 20.f;			//Face the protagonist with the whole body(So the jaw does not move)
		Riko.PlayAnimNo = 0;
		Ozen.PlayAnimNo = 0;
		Marulk.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam10_C1");

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);		//LookAtCamera(Switcher number,Target number )

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Ozen);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(1, Marulk);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.LookAt(Ozen).Facial("Idle.Sad");
		Reg.LookAt(Ozen, true);
		Ozen.LookAt(LookTarget1, true);				// Look at the switcher-only look-at(Exclusive to here)
		Marulk.LookAt(Ozen);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(1008036); // [Riko] ...Ozen!

		Riko.Facial("Idle.Angry_Close").PlayAnim(12);

		Msg(1008037); // [Riko] Ah, um! Thank you for saving me!
		Msg(1008038); // [Unmovable Sovereign Ozen] Hm?

		Riko.Facial("Idle.Angry").PlayAnim(0);

		Msg(1008039); // [Riko] I heard about it! She put me, born in the Abyss, into the Curse-Repelling Vessel...
		Msg(1008040); // [Riko] And then... you carried me to the surface together with Mom...!

		Ozen.Facial("Idle.Happy_EyeOpen").PlayAnim(1);

		Msg(1008041); // [Unmovable Sovereign Ozen] Oh. That, huh?
		Msg(1008042); // [Unmovable Sovereign Ozen] ...It was heavy, you know. More than once, I thought about abandoning it along the way.

		Riko.Facial("Idle.Normal");
//Todo Ozen expressionetc1

		Msg_(1008043);// [Riko] ...!
		Msg(1008044); // [Unmovable Sovereign Ozen] This really takes me back. We even left that precious bell behind. Heh heh heh...

		Ozen.Facial("Idle.Happy_EyeOpen").PlayAnim(0);

		Msg(1008045); // [Unmovable Sovereign Ozen] Hey. You're a Red Whistle, right? You shouldn't have come this far.

		Riko.Facial("Idle.Angry").PlayAnim(2);

		Msg(1008046); // [Riko] Um, um! I... I was called by my mother!
		Msg(1008047); // [Riko] And so... I'm going to the bottom of the Abyss with Reg!

		// C009 ---------------------------------------------------------------
//		Ctrl.ExecSeq(SeqOut(Riko), SeqIn(Reg, Ozen));

		Reg.LookAt(Riko);

		Msg(1008048); // [Reg] ...Riko...

		// C010 ---------------------------------------------------------------
//		Ctrl.ExecSeq(SeqOut(Reg), SeqIn(Riko, Ozen));

		Msg(1008049); // [Riko] Once I just hear about my mother, we'll leave right away... so...

		Reg.Human.RefAnimAI.LookAtInterpSpeed = 2.f;
		Reg.LookAt(Ozen);
		Ozen.Facial("Idle.Normal").PlayAnim(2);

		Msg(1008050); // [Unmovable Sovereign Ozen] Ah, I see. So that's it. Does that give you a reason to come here?

		Riko.Facial("Idle.Sad").PlayAnim(3);

		Msg(1008051); // [Riko] Ugh... I-I'm sorry...

		Ozen.Facial("Idle.Happy_EyeOpen").PlayAnim(0);

		Msg(1008052); // [Unmovable Sovereign Ozen] ...That said, I am interested in how a Red Whistle managed to get this far.
		Msg(1008053); // [Unmovable Sovereign Ozen] ...Marulk.

		// C014 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Riko), SeqOut(Reg), SeqIn(Marulk, Ozen));

		Msg(1008054); // [Marulk] Yes, Master.
		Msg(1008055); // [Unmovable Sovereign Ozen] Hear these kids out.
		Msg(1008056); // [Marulk] You want me to do that?
		Msg(1008057); // [Unmovable Sovereign Ozen] Should be easier for kids to talk to another kid, right?

		// C018 ---------------------------------------------------------------
		Riko.PlayAnim(0);
		Ctrl.ExecSeq(SeqOut(Marulk), SeqIn(Riko, Ozen), SeqIn(Reg, Ozen));
		Marulk.SetPos(1.f);
		Marulk.LookAt(Riko);

		Msg(1008058); // [Riko] Huh?! Uh...

		Ozen.PlayAnim(1);

		Msg(1008059); // [Unmovable Sovereign Ozen] I still have some things to attend to, you see. I'll hear you out tomorrow. Stay the night tonight.
		Msg(1008060); // [Unmovable Sovereign Ozen] And... wash your bodies properly too. Honestly, you reek of vomit. I can't stand it.

		// C020 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Ozen));

		Reg.NoLook();
		Riko.Facial("Idle.Sad_Close").PlayAnim(3).NoLook();

		Msg(1008061); // [Riko] Aaah!

		Ctrl.ExecSeq(SeqIn(Marulk, Riko), SeqLookAt(Reg, Marulk));

		Marulk.Facial("Idle.Happy");

		Msg(1008062); // [Marulk] Well then, I'll go on ahead and wait at the bath.

		// C022 ---------------------------------------------------------------
//		Reg.SetPos(1.f);
//		Ctrl.ExecSeq(SeqOut(Marulk), SeqIn(Reg, Riko));

		Reg.Human.RefAnimAI.LookAtInterpSpeed = 5.f;
		Reg.LookAt(Riko);
		Riko.LookAt(Marulk);
		Riko.Facial("Idle.Angry").PlayAnim(2, 0.2f);

		Msg(1008063); // [Riko] I'm gonna go bathe! Gotta get nice and clean!

		Reg.PlayAnim(4, 0.2f, false);

		Msg(1008064); // [Reg] Roger.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_008_40to
		SetEventNo(100840);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_008_40Conversation with Marulk
	//
	//	[Location]: Seeker Camp, Relic washing area (bath)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: The one in the Relic washing room (or the corridor near the bath)
	//	 When you talk to Marulk, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Hello100840_TalkEvent(const int id)
	{
		// Marulk
		if(id == 180) OnExecEvent(n"Hello100840_Adv");
		// Generic character conversation event
		else return Common_TalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	ADV
	//-------------------------------------------------------------------------
	void Hello100840_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Riko   = Ctrl.SpawnActor( 10, "0010Riko"  , true , -1.f);
		auto Marulk = Ctrl.SpawnActor(180, "0180Marulk", true ,  1.f);
		auto Reg    = Ctrl.SpawnActor( 20, "0020Reg"   , false, -1.f);
		Riko.PlayAnimNo = 0;
		Marulk.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam20_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam20_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Marulk);
		Ctrl.BindSwitcher(1, Reg);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.LookAt(Marulk).Facial("Idle.Sad");
		Marulk.LookAt(Riko).Facial("Idle.Happy_EyeOpen");
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Marulk.PlayAnim(1);

		Msg(1008067); // [Marulk] ...Please use this place. The bath is over there.
		Msg(1008068); // [Marulk] Actually, it's a place for washing Relics, but a mineral spring flows here too...

		Riko.Facial("Idle.Angry").PlayAnim(2, 0.2f);

		Msg(1008069); // [Riko] I'm off! I'll come back all pretty!

		Adv.MsgClose();
		Ctrl.ExecSeq(SeqOut(Riko));
		// RunSE
		auto AudioComp = Adv.PlaySe(EEventSE::Run_WoodenFloor);

		Adv.Wait(1.3f);
		if(AudioComp != nullptr) AudioComp.FadeOut(0.2f, 0.f);

		// C004 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Reg, Marulk), SeqLookAt(Marulk, Reg));

		Marulk.Facial("Idle.Normal");

		Msg(1008070); // [Marulk] ...Even though Reg is a robot, it's mysterious, isn't it.
		Msg(1008071); // [Marulk] Until I heard from Riko, I thought he was human.

		Reg.PlayAnim(3).NoLook();

		Msg(1008072); // [Reg] I can't really think of myself as a robot either... What am I, to begin with...

		Reg.PlayAnim(0).LookAt(Marulk);

		Msg(1008073); // [Reg] By the way, you... is it all right to call you Marulk?

		Marulk.Facial("Idle.Happy_EyeOpen").PlayAnim(0).PlayAnim(4, 0.2f, false);

		Msg(1008074); // [Marulk] Yes!
		Msg(1008075); // [Reg] Actually, there's something I've been wondering about too...
		Msg(1008076); // [Reg] About that outfit of yours...

		Marulk.Facial("Idle.Sad").StopAnim().PlayAnim(6, 0.2f);

		Msg_(1008077);// [Marulk] Oh!
		Msg(1008078); // [Marulk] A-actually, this... is Master's...

		// C009 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		Reg.Facial("Idle.Happy_EyeOpen").PlayAnim(0, 0.f);
		Marulk.Facial("Idle.Happy_EyeOpen").PlayAnim(0);
		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(0).LookAt(Marulk);

		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.f);

		// C010 ---------------------------------------------------------------
		Reg.PlayAnim(1);

		Msg(1008079); // [Reg] I see!
		Msg(1008080); // [Reg] You've got it rough too. Hard times for both of us!

		Marulk.Facial("Idle.Happy").PlayAnim(1);

		Msg(1008081); // [Marulk] Ahahaha! Oh, come on, Reg!
		Msg(1008082); // [Marulk] I haven't had anything like that done to me!

		Marulk.Facial("Idle.Happy_EyeOpen");

		Msg(1008083); // [Riko] ...Oh my. You two are getting along.

		// C013 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Reg));
		Reg.SetPos(-1.f, false);
		Reg.PlayAnim(0, 0.f);

		Ctrl.ExecSeq(SeqIn(Riko, Marulk), SeqIn(Reg, Riko), SeqLookAt(Marulk, Riko));

		Msg(1008084); // [Riko] How is it? I don't smell anymore, right?
		Msg(1008085); // [Marulk] Yes. You are good.

		Riko.PlayAnim(2);
		Reg.Facial("Idle.Normal").LookAt(Marulk);

		Msg(1008086); // [Riko] But Marulk is about the same as me, and already a Blue Whistle.
		Msg(1008087); // [Marulk] Huh? Yeah...
		Msg(1008088); // [Marulk] You can become a Blue Whistle from age 15, but...
		Msg(1008089); // [Marulk] As a White Whistle's direct disciple, it seems to be a "special exception."

		Marulk.Facial("Idle.BitterSmile").PlayAnim(3).NoLook();

		Msg(1008090); // [Marulk] Right after I had an accident and collapsed, Master found me and took me in. I've been here ever since.

		Riko.Facial("Idle.Normal").PlayAnim(0);

		Msg(1008091); // [Riko] Oh? You have no plans to return to the surface?
		Msg(1008092); // [Marulk] I'm weak to sunlight, so I can't live on the surface.
		Msg(1008093); // [Marulk] Master... Ever since she took me in, she has volunteered to be the guardian of Seeker Camp.

		Marulk.Facial("Idle.Happy_EyeOpen").PlayAnim(0).LookAt(Riko);

		Msg(1008094); // [Marulk] "This way, I don't have to return to the surface all the time" is apparently the reason...
		Msg(1008095); // [Marulk] Of course their true feelings are probably part of it too, but they've really been good to me.

		Riko.Facial("Idle.Happy_EyeOpen");

		Msg(1008096); // [Riko] She seemed kind of scary, but... she's a good master!

		Marulk.Facial("Idle.Happy");

		Msg(1008097); // [Marulk] Yes, truly.

		Marulk.Facial("Idle.Happy_EyeOpen").PlayAnim(1);

		Msg(1008098); // [Marulk] ...That's right, Riko, Reg! I'll try asking Master!
		Msg(1008099); // [Marulk] Why not stay here a little longer and do some cave raiding!

		Riko.PlayAnim(1);

		Msg(1008100); // [Riko] Huh! Is it okay?!?
		Msg(1008101); // [Marulk] This is the first time a kid around my age has come here...
		Msg(1008102); // [Marulk] I want to talk more, and work more, together with the two of you...

		Riko.Facial("Idle.Happy");

		Msg(1008103); // [Riko] Me too! I'd also like to do that!!!

		Riko.Facial("Idle.Sad").PlayAnim(0);

		Msg(1008104); // [Riko] Ah! But...

		Riko.PlayAnim(3).NoLook();
		Reg.LookAt(Riko);
		Marulk.Facial("Idle.Normal").PlayAnim(0);

		Msg(1008105); // [Riko] I'm sorry, Marulk.
		Msg(1008106); // [Riko] I still don't know what Mom is like, at the bottom of the Abyss...
		Msg(1008107); // [Riko] So I don't even know if it's okay to hurry...
		Msg(1008108); // [Riko] Because I don't know, I have to hurry.

		Marulk.Facial("Idle.Sad").PlayAnim(3);

		Msg(1008109); // [Marulk] Is that so...?

		Riko.Facial("Idle.Normal").PlayAnim(0).LookAt(Marulk);
		Reg.LookAt(Marulk);
		Marulk.Facial("Idle.Happy").PlayAnim(2);

		Msg(1008110); // [Marulk] Then let's talk a lot today.
		Msg(1008111); // [Marulk] And Master told me to do so!

		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(4, 0.5f, false);

		Msg(1008112); // [Riko] Yeah!

		Reg.Facial("Idle.Happy_EyeOpen").PlayAnim(4, 0.2f, false);

		Msg(1008113); // [Reg] Roger.

		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);

		// C027 ---------------------------------------------------------------
		Riko.SetPos(-1.f);
		Reg.SetPos(1.f);
		Marulk.SetPos(0.f);
		Ctrl.BindSwitcher(2, Riko);
		Ctrl.BindSwitcher(2, Reg);
		Ctrl.SwitchCamera(1, false);
		Marulk.Facial("Idle.Happy_EyeOpen").PlayAnim(0).NoLook();
		Riko.Facial("Idle.Happy").StopAnim().PlayAnim(0).LookAt(Ctrl.LookAtCamera(Riko.SwitchNo));
		Reg.Facial("Idle.Happy_EyeOpen").StopAnim(0.f).PlayAnim(0, 0.f).LookAt(Ctrl.LookAtCamera(Reg.SwitchNo), true);

		Adv.Wait(1.f);

		pause(); pause(); Adv.FadeIn(1.5f);

		// C028 ---------------------------------------------------------------
		Marulk.PlayAnim(1);

		Msg(1008114); // [Marulk] Good morning. I already told Master about yesterday's talk.

		Marulk.PlayAnim(0);

		Msg(1008115); // [Marulk] Then she said she had something to discuss with you two, and wanted you to come to Master's private room.

		// C029 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg(1008116); // [Riko] Got it! Thanks, Marulk!

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Status recovery
		GetPlayer().StatusManager.ForcedRecoveryStatus();

		// MIA_1_008_50to
		SetEventNo(100850);

		Adv.WarpPlayer(n"FromSt16_1");

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_008_50Riko's upbringing
	//
	//	[Location]: Seeker Camp, Ozen's private room
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	From this timeline onward, on the Ozen's private room map
	//	Leave it so it can be entered freely.
	//
	//	Note: Ozen is standing in Ozen's private room, and
	//	 When you talk to them, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Hello100850_TalkEvent(const int id)
	{
		// Ozen
		if(id == 40) OnExecEvent(n"Hello100850_C001_Adv");
		// Generic character conversation event
		else return Common_TalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	C001~C015
	//-------------------------------------------------------------------------
	void Hello100850_C001_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Riko = Ctrl.SpawnActor(10, "0010Riko", true, -1.4f);
		auto Reg  = Ctrl.SpawnActor(20, "0020Reg" , true, -1.f, false);
		auto Ozen = Ctrl.SpawnActor(40, "0040Ozen", true,  1.f, false);
		Ozen.OffsetYaw = 20.f;			//Face the protagonist with the whole body(So the jaw does not move)
		Riko.PlayAnimNo = 0;
		Ozen.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam30_C1");

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);		//LookAtCamera(Switcher number,Target number )

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(1, Ozen);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.LookAt(Ozen);
		Reg.LookAt(Ozen, true);
		Ozen.LookAt(LookTarget1, true);				// Look at the switcher-only look-at(Exclusive to here)
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(1008119); // [Unmovable Sovereign Ozen] ...Hey, you. You wanted to ask all sorts of things, but do you have the resolve to truly accept them?

		int sel = Choice(
			// [Choice 1] Prepared to take it in?
			1008120,
			// [Choice 2] Of course!
			1008121
		);

		// [Choice 1] Prepared to take it in?
		if(sel == 0)
		{
			Riko.Facial("Idle.Sad");

			Msg(1008122); // [Riko] Prepared to take it in...? Um, what do you mean, Ozen?
			Msg(1008123); // [Unmovable Sovereign Ozen] That means exactly what the words say.

			Riko.Facial("Idle.Angry");
			Reg.LookAt(Riko);

			Msg(1008124); // [Reg] ...Riko. I have a bad feeling about this.
			Msg(1008125); // [Reg] Before we hear what Ozen has to say, shouldn't we prepare a few things?

			// Here, player control becomes available. The event is not cleared yet.
			// When you talk again, it is displayed from the first line (...Hey, you).
			Adv.OnEndEvent();
			return;
		}
		// [Choice 2] Of course!
		// ** If this is chosen, pass through and after the selection process
		// It continues. Effectively, it becomes the only choice.

		Riko.Facial("Idle.Angry").PlayAnim(4, 0.5f, false);

		Msg(1008126); // [Riko] Of course! Please tell me about Mom and such...!

		// C001 ---------------------------------------------------------------
		Msg(1008127); // [Unmovable Sovereign Ozen] I heard the gist of your situation from Marulk this morning.
		Msg(1008128); // [Unmovable Sovereign Ozen] I want to confirm. You're tracking Lyza's whereabouts, or something...

		Riko.Facial("Idle.Angry").StopAnim().PlayAnim(2);

		Msg(1008129); // [Riko] Yes...! I was called by Mom.!!

		Ozen.Facial("Idle.Happy_EyeOpen").PlayAnim(1);

		Msg(1008130); // [Unmovable Sovereign Ozen] Lyza's White Whistle was brought up, wasn't it. Lyza is dead.
		Msg(1008131); // [Unmovable Sovereign Ozen] Your journey to chase your mother... ends here.

		Reg.Facial("Idle.Angry");

		Msg(1008132); // [Reg] Ozen...? Why would you do something like that...

		Riko.Facial("Idle.Sad");

		Msg(1008133); // [Riko] But Mother is calling for me...

		Ozen.Facial("Idle.Normal").PlayAnim(0);

		Msg(1008134); // [Unmovable Sovereign Ozen] That letter... isn't in Lyza's handwriting.

		Riko.PlayAnim(0);

		Msg(1008135); // [Riko] Huh!?
		Msg(1008136); // [Unmoveable Sovereign Ozen] I don't know why something like that got mixed in, though.
		Msg(1008137); // [Unmoveable Sovereign Ozen] Even as a prank, Lyza wouldn't write like that...
		Msg(1008138); // [Riko] Uh, um... but...

//Todo Ozen expressionetc1
		Ozen.Facial("Idle.Happy_EyeOpen").PlayAnim(2);

		Msg(1008139); // [Unmovable Sovereign Ozen] ...Huh? What was your reason for aiming for the bottom of the Abyss again?

		Riko.PlayAnim(2);

		Msg(1008140); // [Riko] I-I... I'll go check for myself...

		Riko.PlayAnim(3).NoLook();

		Msg(1008141); // [Riko] A-and also... the mysterious figure in the sealed letter is connected to Reg, too...

		Ozen.Facial("Idle.Happy_EyeOpen").PlayAnim(0);

		Msg(1008142); // [Unmovable Sovereign Ozen] Ho ho! I see.
		Msg(1008143); // [Unmovable Sovereign Ozen] It is not that you have not noticed. Has no one told you anything at all?

		Riko.PlayAnim(0).LookAt(Ozen);

		Msg(1008144); // [Riko] Wh-What are you talking about?
		Msg(1008145); // [Unmovable Sovereign Ozen] Here, look at this.

		Adv.OnEndEvent(true, true);

		// C016~C029(Play sequence)
		Hello100850_C016_Seq();
	}
	//-------------------------------------------------------------------------
	//	C016~C029(Play sequence)
	//-------------------------------------------------------------------------
	void Hello100850_C016_Seq()
	{
/*
		Msg(1008146); // [Riko] A big, white box...
		Msg(1008147); // [Reg] What is this cube thing?
		Msg(1008148); // [Riko] An incredibly complex pattern on the surface... A Grade-2 or higher Relic...?
		Msg(1008149); // [Riko] But in The Compilation of Recorded Relics...
		Msg(1008150); // [Unmovable Sovereign Ozen] Right. It's not listed. Lyza bought it before it could be put up for auction.
		Msg(1008151); // [Unmovable Sovereign Ozen] I'm the one who carried it here though.
		Msg(1008152); // [Riko] ...!
		Msg(1008153); // [Riko] Could this be...the Curse-Repelling Vessel?
		Msg(1008154); // [Unmovable Sovereign Ozen] ...You're half right.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1008146, 1008154);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_1_008_50");

		// After sequence play MIA_1_008_50_C030 to
	}
	//-------------------------------------------------------------------------
	//	C030~C064
	//-------------------------------------------------------------------------
	void Hello100850_C030_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Riko   = Ctrl.SpawnActor( 10, "0010Riko"  , false, -1.4f);
		auto Ozen   = Ctrl.SpawnActor( 40, "0040Ozen"  , true ,  1.f, false);
		auto Reg    = Ctrl.SpawnActor( 20, "0020Reg"   , false, -1.f);
		auto Marulk = Ctrl.SpawnActor(180, "0180Marulk", false, -1.f);
		auto RikoB  = Ctrl.SpawnActor( 11, "0010Riko"  , true , -1.4f);
		Ozen.OffsetYaw = 20.f;			//Face the protagonist with the whole body(So the jaw does not move)
		Riko.PlayAnimNo = 3;
		Ozen.PlayAnimNo = 0;
		Marulk.PlayAnimNo = 6;
		RikoB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Open the Curse-Repelling Vessel
		Adv.RemoteEvent(n"OnOpenBasket");

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam30_C1");

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);		//LookAtCamera(Switcher number,Target number )

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(1, Ozen);
		Ctrl.BindSwitcher(1, Marulk);
		Ctrl.BindSwitcher(1, RikoB);

		// C030 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.Facial("Idle.Surprise_One");
		Ozen.LookAt(LookTarget1, true).Facial("Idle.Happy_EyeOpen");	// Look at the switcher-only look-at(Exclusive to here)
		RikoB.LookAt(Ozen);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(1008155); // [Unmovable Sovereign Ozen] If you put a living creature that cannot make the trip into this and haul it up from the deep layers...
		Msg(1008156); // [Unmovable Sovereign Ozen] They survived without taking the Curse, so it was called the Curse-Repelling Vessel, but...
		Msg(1008157); // [Unmovable Sovereign Ozen] But that's not actually true.
		Msg(1008158, 11); // [Riko] Eh...?

		Ozen.PlayAnim(1);

		Msg(1008159); // [Unmovable Sovereign Ozen] In reality, you take the Curse, and you die too.
		Msg(1008160); // [Unmovable Sovereign Ozen] However, a corpse put inside this... starts to move.
		Msg(1008161); // [Unmoveable Sovereign Ozen] We figured it out thanks to you. You were stillborn.

		RikoB.Facial("Idle.Surprise_One");

		Msg(1008162, 11); // [Riko] Stillborn...?
		Msg(1008163); // [Unmovable Sovereign Ozen] Yes. You were a nuisance, so I shoved your corpse in here, and...
		Msg(1008164); // [Unmovable Sovereign Ozen] And amazingly, it started moving.
		Msg(1008165, 11); // [Riko] Wh-What...

		Ozen.PlayAnim(2);

		Msg(1008166); // [Unmovable Sovereign Ozen] In short, you're a corpse that moves around.
		Msg(1008167); // [Unmovable Sovereign Ozen] So, don't you think it wouldn't be strange if you returned to your original corpse at any moment?

		// C037 ---------------------------------------------------------------
//Todo Not listed in Ozen's special expression list

		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In();

		Msg(1008168); // [Unmovable Sovereign Ozen] ...Hey. I wonder how long you'll "last"?

		Pic1012.WaitAnime().Out();
		RikoB.Hide();
		Riko.Show();
		Marulk.LookAt(Ozen);

//Todo Ozen expressionetc1

		// C040 ---------------------------------------------------------------
		Msg(1008169); // [Riko] Why... would you say something like that...?
		Msg(1008170); // [Unmovable Sovereign Ozen] It's about time you understood. I hate you.

		// C042 ---------------------------------------------------------------
		Reg.Facial("Idle.Angry").PlayAnim(13, 0.f);

		Ctrl.ExecSeq(SeqOut(Riko), SeqIn(Reg, Ozen));

		Msg(1008171); // [Reg] That's enough.

		Ozen.Facial("Idle.Happy_EyeOpen");

		Msg(1008172); // [Unmoveable Sovereign Ozen] ...What is it. The boy of the Treasure of the Abyss, Aubade?

		Reg.Facial("Idle.Angry").PlayAnim(2);

		Msg(1008173); // [Reg] Your story is quite interesting... But don't hurt Riko any more than you already have.
		Msg(1008174); // [Reg] No matter what, that's not very adult of you, Ozen.!!
		Msg(1008175); // [Unmovable Sovereign Ozen] I've been told that a lot.

		Ozen.Facial("Idle.Normal").PlayAnim(0);

		Msg(1008176); // [Unmovable Sovereign Ozen] ...Hey, you. Do you know what a god is?

		Reg.Facial("Idle.Sad");

		Msg(1008177); // [Reg] ......!?\nAh?! What are you talking about all of a sudden?!!?
		Msg(1008178); // [Unmovable Sovereign Ozen] The people here, you see. They don't really believe in gods.

		Ozen.Facial("Idle.Happy_EyeOpen").PlayAnim(1);

		Msg(1008179); // [Unmovable Sovereign Ozen] Do you know what they believe in instead? It's this place...
		Msg(1008180); // [Unmovable Sovereign Ozen] This Great Pit (the Abyss) itself.
		Msg(1008181); // [Unmovable Sovereign Ozen] The bottom of the Abyss can be a god precisely because it is unknown... and because it is feared.

		Reg.Facial("Idle.Angry");
		Riko.SetPos(-1.f, false);
		Riko.Facial("Idle.Sad").PlayAnim(2).LookAt(Ozen);

		Msg(1008182); // [Reg] Ozen...
		Msg(1008183); // [Unmovable Sovereign Ozen] If you could easily go and come back, the value of Relics and faith in the Abyss might be shaken from the ground up.
		Msg(1008184); // [Unmovable Sovereign Ozen] Listen. The reason the Supreme Treasure of the Abyss isn't in the catalog is...
		Msg(1008185); // [Unmovable Sovereign Ozen] It's not because it hasn't been found. It's because it must not exist.

		// C050 ---------------------------------------------------------------
//		Ctrl.ExecSeq(SeqOut(Reg));
		Ctrl.ExecSeq(SeqIn(Riko, Ozen));

		Msg(1008186); // [Riko] Please stop! Ozen!
		Msg(1008187); // [Reg] Riko, stay back.

		// C052 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Riko));

//Todo Ozen expressionetc1
		Ozen.PlayAnim(2);

		Msg(1008188); // [Unmovable Sovereign Ozen] ...Hey, you. I hear you've lost your memory.
		Msg(1008189); // [Unmovable Sovereign Ozen] Ah, that's a real relief. I'll have to dispose of you before you remember.

		// C053 ---------------------------------------------------------------
		Marulk.Facial("Idle.Sad");
		Ctrl.ExecSeq(SeqOut(Reg), SeqIn(Marulk, Ozen));

		Msg(1008190); // [Marulk] M-Master...!?\nWhat... do you intend to do?

		Ozen.Facial("Idle.Normal").PlayAnim(0);

		Msg(1008191); // [Unmovable Sovereign Ozen] ...Oh my, Marulk. Since when did you pick up a habit like eavesdropping?

		Marulk.PlayAnim(3).NoLook();

		Msg(1008192); // [Marulk] I-I...
		Msg(1008193); // [Marulk] I'm sorry... I'll go check the telescope...

		Ozen.Facial("Idle.Happy_EyeOpen");

		Msg(1008194); // [Unmovable Sovereign Ozen] ...Marulk, don't move.
		Msg_(1008195);// [Marulk] ......
		Msg(1008196); // [Unmoveable Sovereign Ozen] At least be there for your friend's final moments. How cold.

		Marulk.PlayAnim(2, 0.2f).LookAt(Ozen);

		Msg(1008197); // [Marulk] W-Why...? Master...

		// C060 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Marulk), SeqIn(Reg, Ozen));

		Reg.Facial("Idle.Angry").PlayAnim(1, 0.2f);

		Msg(1008198); // [Reg] Th-This is no joke!!
		Msg(1008199); // [Reg] As if I'd let things end in a place like this!!!
		Msg(1008200); // [Reg] I'll make you let us go, even if I have to use brute force!!!

		Ozen.PlayAnim(3);

		Msg(1008201); // [Unmovable Sovereign Ozen] ...I'll let you go. After you've stopped moving, that is.

		// C062 ---------------------------------------------------------------
		Msg(1008202); // [Reg] There's no choice...I have to fight!
//		SCCut by request(8/27 14:00)
//		Msg(1008203); // [Riko] Yeah, Reg! Me too...!

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_008_51to
		SetEventNo(100851);

		// Update event state
		UpdateEvent();

		Adv.OnEndEvent(true, true);

		Hello100850_BattleStart();
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Hello100850_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		Adv.PlayGameBgm(39); //VS Unmovable Sovereign Ozen

		// Remove Reg from supporters
		Adv.DelEventSupporter();

		// Hide Ozen for conversation
		TalkOzen.Hide();
		Adv.StoreTalkActorShowFlag();

		// Make Reg the player
		Adv.RemoteEvent(n"PlayerChangeToReg");
		Adv.WarpPlayer(n"EvPos_H100850");

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_H100850");
		Adv.bIsPlayEvent = false;
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();
		EnableCollisionFromFindTag(n"Travel1603", false);

		// HUDshow
		Adv.PC.SetHUDControl(true);

		Adv.ShowParty(true);
		Adv.Wait(0.3f, false);

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_1_008_60After the battle with Ozen
	//
	//	[Location]: Seeker Camp, Ozen's private room
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	From this "Ozen's private room" map, you cannot exit anywhere
	//	Set it up that way. Blocking the entrance and exit should do.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Hello100860_Seq()
	{
/*
		Msg(1008204); // [Unmovable Sovereign Ozen] ...Heh heh. You're better than I thought. Pretty sturdy, aren't you.
		Msg(1008205); // [Reg] Gah! Ozen, you...
		Msg(1008206); // [Unmovable Sovereign Ozen] Let's test just how sturdy you are.
		Msg(1008207); // [Reg] O...oww... How dare you do that...!
		Msg(1008208); // [Unmovable Sovereign Ozen] I wonder how many more times you can take.
		Msg(1008209); // [Riko] S-Stop!!\nReg is... Reg is going to break!
		Msg(1008210); // [Unmovable Sovereign Ozen] You're in the way.
		Msg(1008211); // [Riko] Ngh!
		Msg(1008212); // [Reg] Ozen, how dare you do that to Riko!
		Msg(1008213); // [Unmovable Sovereign Ozen] ...Hmm? What are you going to show me?
		Msg(1008214); // [Reg] If you fire it as is, you might burn down the whole Seeker Camp.
		Msg(1008215); // [Reg] Fuuuuu... Narrow it... thinner... sharper...
		Msg(1008216); // [Reg] What?!
		Msg(1008217); // [Reg] How did she get so close all of a sudden?!!?
		Msg(1008218); // [Unmovable Sovereign Ozen] Because you... despite being a mechanical doll, you breathe and blink.
		Msg(1008219); // [Unmovable Sovereign Ozen] Like that, you'd get hunted by beasts too.
		Msg(1008220); // [Unmovable Sovereign Ozen] ...That thing of yours, what happens if it hits?
		Msg(1008221); // [Unmovable Sovereign Ozen] Let's test it out on this brat.
		Msg(1008222); // [Reg] ......!?
		Msg(1008223); // [Unmovable Sovereign Ozen] Huh... Amazing. It gets blown away.
		Msg(1008224); // [Unmovable Sovereign Ozen] I've never laid eyes on a cannon like this.
		Msg(1008225); // [Reg] Irredeemable!!
		Msg(1008226); // [Reg] You're irredeemable, Ozen!!!!
		Msg(1008227); // [Reg] ...! Wh-What is that arm!
		Msg(1008228); // [Reg] Is something embedded in it?!
		Msg(1008229); // [Unmovable Sovereign Ozen] This? It's called the Thousand-Men Wedge.
		Msg(1008230); // [Unmovable Sovereign Ozen] I put in about 120 all over my body. It's the secret to my health.
		Msg(1008231); // [Reg] ......!!
		Msg(1008232); // [Reg] For all you nitpick others, you're pretty far from human yourself, Ozen!
		Msg(1008233); // [Unmovable Sovereign Ozen] I have to be careful about all sorts of things. I'm old, you see.
		Msg(1008234); // [Unmovable Sovereign Ozen] ...This is the final moment of your life. Do enjoy it.
		Msg(1008235); // [Reg] Kuh...! The recoil from firing the Incinerator...
		Msg(1008236); // [Reg] I have to fight back...
		Msg(1008237); // [Unmovable Sovereign Ozen] Hm? What's wrong? You suddenly went limp...
		Msg(1008238); // [Reg] N-No... my consciousness is fading...
		Msg(1008239); // [Riko] R-Reg...! Stop, Ozen!
		Msg(1008240); // [Riko] Waaa... Waaaaaah!
		Msg(1008241); // [Unmovable Sovereign Ozen] ...You're so noisy.
		Msg(1008242); // [Unmovable Sovereign Ozen] If it was that important, you should have put it away.
		Msg(1008243); // [Unmovable Sovereign Ozen] You collapsed all of a sudden, but that's fine. Sooner or later, you'll return to flesh too.
		Msg(1008244); // [Riko] I-I...
		Msg(1008245); // [Riko] I didn't dive into the Abyss because I wanted to live a long life...!
		Msg(1008246); // [Riko] Even if I can only live a little longer, that's fine.!!
		Msg(1008247); // [Riko] But with Reg... I don't want to unless I'm with Reg!!!
		Msg(1008248); // [Reg] ...Riko...
		Msg(1008249); // [Riko] Please, Reg!! Don't lose!!!
		Msg(1008250); // [Unmovable Sovereign Ozen] That won't do. You two aren't cut out for it.
		Msg(1008251); // [Reg] ......
		Msg(1008252); // [Reg] Ugh... After that... what happened...
		Msg(1008253); // [Reg] Puhaa!
		Msg(1008254); // [Unmovable Sovereign Ozen] ...
		Msg(1008255); // [Reg] ...!
		Msg(1008256); // [Yelme] He woke up!
		Msg(1008257); // [Old Man Zapo] He is awake.
		Msg(1008258); // [Simred] You're not broken?
		Msg(1008259); // [Marulk] Reg!
		Msg(1008260); // [Reg] Th-This is... what on earth?!?
		Msg(1008261); // [Riko] Uee... Ueeeeeen!!!
		Msg(1008262); // [Reg] Ri...Riko!
		Msg(1008263); // [Riko] Y-You actually moved!
		Msg(1008264); // [Riko] Reg! Reg! I’m sorry, Reg!
		Msg(1008265); // [Riko] S-sor... Reg... I don't want you to disappear! Waaah!!!
		Msg(1008266); // [Reg] (I-I... had I collapsed while leaving Riko behind!?)!?)
		Msg(1008267); // [Reg] (Even though I was told to take care of Riko...)
		Msg(1008268); // [Reg] Ugh... damn it...! Sob! Damn it...!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1008209, 1008247);
		Adv.AddSequenceBacklogs(1008249, 1008249);
		Adv.AddSequenceBacklogs(1008248, 1008248);
		Adv.AddSequenceBacklogs(1008250, 1008267);

		Adv.SequenceSetup(ESoundMode::KEEP, bSkipBusyCheck: true);

		// MIA_1_008_60to
		SetEventNo(100860);

		// HUDhide
		Adv.PC.SetHUDControl(false);

		// HPrecovery
		ULibDebug::SetPlayerHp(GetPlayer().StatusManager.GetMaxLife());
		Adv.ShowParty(false);

		// Return the player to Riko
		Adv.RemoteEvent(n"PlayerChangeToRiko");
		Adv.WarpPlayer(n"EvPos_H100850");

		UnloadEnemiesLevel("_H100850");
		EnableCollisionFromFindTag(n"Travel1603", true);

		// Play sequence
		Adv.DirectPlaySequence("SEQ_MIA_1_008_60");

		// After sequence play Hello100860_Adv to
	}
	//-------------------------------------------------------------------------
	//	MIA_1_008_60After the battle with Ozen
	//-------------------------------------------------------------------------
	void Hello100860_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Yelme  = Ctrl.SpawnActor(210, "0210Yelme" , true , -1.f);
		auto Zapo   = Ctrl.SpawnActor(200, "0200Zapo"  , true , -1.f, false);
		auto Marulk = Ctrl.SpawnActor(180, "0180Marulk", true ,  1.f);
		auto Simred = Ctrl.SpawnActor(190, "0190Simred", true ,  1.f, false);
		auto Reg    = Ctrl.SpawnActor( 20, "0020Reg"   , false, -1.f);
		auto Ozen   = Ctrl.SpawnActor( 40, "0040Ozen"  , false,  1.f, false);
		auto Riko   = Ctrl.SpawnActor( 10, "0010Riko"  , false, -1.4f);
		auto RegB   = Ctrl.SpawnActor( 21, "0020Reg"   , false, -1.f, false);
		Ozen.OffsetYaw = 20.f;			//Face the protagonist with the whole body(So the jaw does not move)
		Marulk.PlayAnimNo = 3;
		Simred.PlayAnimNo = 0;
		Ozen.PlayAnimNo = 0;
		Riko.PlayAnimNo = 2;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam30_C1");

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);		//LookAtCamera(Switcher number,Target number )

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(1, Ozen);
		Ctrl.BindSwitcher(1, Marulk);
		Ctrl.BindSwitcher(1, Yelme);
		Ctrl.BindSwitcher(1, Zapo);
		Ctrl.BindSwitcher(1, Simred);
		Ctrl.BindSwitcher(1, RegB);

		// C030 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Yelme.LookAtCamera(true);
		Zapo.LookAtCamera(true);
		Marulk.LookAtCamera();
		Simred.LookAtCamera(true);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Yelme.PlayAnim(1);

		Msg(1008269); // [Yelme] ...Ah. I started crying too.

		Reg.Human.ShowProp(1, true); // Show tears

		// C002 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Yelme), SeqOut(Zapo), SeqOut(Marulk), SeqOut(Simred));

//Todo Reg's crying face is not in the list
		Reg.PlayAnim(2, 0.f);

		Zapo.SetPos(1.f);
		Ctrl.ExecSeq(SeqIn(Reg, Zapo), SeqIn(Zapo, Reg));

		Msg(1008270); // [Old Man Zapo] Oh my, Ozen has made yet another one cry.

		// C003 ---------------------------------------------------------------
		Simred.SetPos(1.f);
		Ctrl.ExecSeq(SeqOut(Zapo));
		Ctrl.ExecSeq(SeqIn(Simred, Reg), SeqLookAt(Reg, Simred));

		Msg(1008271); // [Simred] Poor thing.

		Reg.PlayAnim(1, 0.2f);

		Msg(1008272); // [Reg] Ah, y-you guys... *sob*! Wh-what is this!?\n*hic*!

		Simred.PlayAnim(1);

		Msg(1008273); // [Simred] You mean us?
		Msg(1008274); // [Simred] We're the Subterranean Bandits... Ozen's cave raiding squad.

		// C006 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Simred));
		Ctrl.ExecSeq(SeqIn(Ozen, LookTarget1), SeqLookAt(Reg, Ozen));

		Ozen.PlayAnim(3);
		Marulk.SetPos(-1.f);
		Marulk.Facial("Idle.Sad").LookAt(Ozen);

		Msg(1008275); // [Unmovable Sovereign Ozen] They're good-for-nothings with nowhere to return on the surface.
		Msg(1008276); // [Unmovable Sovereign Ozen] I told them to stay hidden, but... Marulk went and called me.

		// C007 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Reg), SeqIn(Marulk, Ozen));

		Msg(1008277); // [Marulk] U-Umm! I...

		Ozen.PlayAnim(0);

		Msg(1008278); // [Unmovable Sovereign Ozen] To a little girl who could do nothing but cry and fuss...
		Msg(1008279); // [Unmovable Sovereign Ozen] A mechanical doll who thoughtlessly fires a cannon that once knocked him out when he fired it...

		Ozen.Facial("Idle.Happy_EyeOpen").PlayAnim(1);

		Msg(1008280); // [Unmovable Sovereign Ozen] While they couldn't judge a single thing correctly, you took the best action to help your friend.
		Msg(1008281); // [Unmovable Sovereign Ozen] That's my apprentice for you.

		Marulk.Facial("Idle.Happy_EyeOpen").PlayAnim(1).LookAt(Ozen);

		Msg(1008282); // [Marulk] M-Master!

		Ozen.Facial("Idle.Normal").PlayAnim(0);

		Msg(1008283); // [Unmovable Sovereign Ozen] As punishment for disobeying orders, I'll string you up naked later. Be prepared, Marulk.

		Marulk.Facial("Idle.Sad").PlayAnim(6, 0.2f);

		Msg_(1008284);// [Marulk] Aaah!

		// C012 ---------------------------------------------------------------
		Marulk.Facial("Idle.Sad_Close").PlayAnim(3).NoLook();
		Ctrl.ExecSeq(SeqOut(Ozen), SeqIn(Simred, Marulk));

		Msg(1008285); // [Simred] I was told to stay hidden while you kids are around.
		Msg(1008286); // [Simred] But everything kept on shaking...

		// C013 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Simred), SeqIn(Zapo, Marulk));

		Msg(1008287); // [Old Man Zapo] Marulk comes flying over all teary-eyed too.

		// C014 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Marulk), SeqOut(Zapo));
		Marulk.SetPos(1.f);
		Reg.Facial("Idle.Normal").PlayAnim(0, 0.f);
		Reg.Human.ShowProp(1, false); // Hide tears
		Ctrl.ExecSeq(SeqIn(Reg, Marulk), SeqIn(Marulk));

		Msg(1008288); // [Reg] S-So that was it...
		Msg(1008289); // [Reg] Marulk... I'm sorry...

		Marulk.Facial("Idle.Happy_EyeOpen").PlayAnim(0).LookAt(Reg);

		Msg(1008290); // [Marulk] It's okay, Reg.

		// C016 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Marulk));
		Ctrl.ExecSeq(SeqIn(Simred, Reg), SeqLookAt(Reg, Simred));

		Msg(1008291); // [Simred] Even if you say you're testing Lyza's kid, that's going too far.

		Reg.Facial("Idle.Surprise_One").PlayAnim(1, 0.2f);

		Msg(1008292); // [Reg] ...!? Wh-what does this mean...!

		// C018 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Simred));
		Ozen.Facial("Idle.Happy_EyeOpen").PlayAnim(0, 0.f);
		Ctrl.ExecSeq(SeqIn(Ozen, LookTarget1), SeqLookAt(Reg, Ozen));
		RegB.Facial("Idle.Surprise_One").PlayAnim(2, 0.f).LookAt(Ozen, true);
		RegB.Human.ShowProp(1, true); // Show tears
		Riko.LookAt(Reg);

		Msg(1008293); // [Unmovable Sovereign Ozen] Just what it sounds like.

//ToDo Reg crying face
		Reg.PlayAnim(3).NoLook();
		Reg.Human.ShowProp(1, true); // Show tears

		Msg(1008294); // [Reg] All that until now... What, you mean it was an act?!?

//ToDo Ozen expressionetc1
		Ozen.PlayAnim(3);

		Msg(1008295); // [Unmovable Sovereign Ozen] I'm serious. If I don't do it for real, it won't get through, right?
		Msg(1008296); // [Unmovable Sovereign Ozen] I hate silly tricks, you know.

		Reg.PlayAnim(0).LookAt(Ozen);

		Msg(1008297); // [Reg] W-well then... disposing of the Supreme Treasure of the Abyss (Aubade), or something...
		Msg(1008298); // [Unmovable Sovereign Ozen] Of course, I had no such intention.

		Ozen.PlayAnim(2);

		Msg(1008299); // [Unmovable Sovereign Ozen] It's just that you were too sturdy. No matter how much I hit you, you wouldn't break, so I gradually got more and more excited...
		Msg(1008300); // [Reg] How...irredeemable.

		Ozen.Facial("Idle.Happy_EyeOpen").PlayAnim(0);

		Msg(1008301); // [Unmovable Sovereign Ozen] The primeval creatures lurking in the depths of the Abyss are far more cunning and formidable than I am.
		Msg(1008302); // [Unmovable Sovereign Ozen] If you stay this way, you won't be able to protect that girl.

		Reg.PlayAnim(2, 0.2f);

		Msg(1008303); // [Reg] Kuh...!

		// C026 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Reg));
//ToDo Riko crying face
		Riko.Facial("Idle.Sad");
		Ctrl.ExecSeq(SeqIn(Riko, RegB), SeqIn(RegB, Ozen));

		Msg(1008304); // [Riko] Reg...!
		Msg(1008305); // [Unmovable Sovereign Ozen] So... I'll train you a little myself.

		Riko.Facial("Idle.Normal").PlayAnim(0).LookAt(Ozen);
		RegB.Facial("Idle.Normal").PlayAnim(0);
		RegB.Human.ShowProp(1, false); // Hide tears

		Msg(1008306, 21); // [Reg] Huh!? Ozen...?

		Ozen.PlayAnim(1);

		Msg(1008307); // [Unmovable Sovereign Ozen] Even if you go any further as you are now, at best you'll end up as poor meals or little seedbeds...
		Msg(1008308); // [Unmovable Sovereign Ozen] After that, just stains on the ground or walls.

		Ozen.PlayAnim(0);

		Msg(1008309); // [Unmovable Sovereign Ozen] Though, there's no guarantee you won't end up like that as I'm trying to beat you into shape.
		Msg(1008310); // [Unmoveable Sovereign Ozen] This lesson is over. Get some proper rest.

		Riko.Facial("Idle.Angry").PlayAnim(12);

		Msg(1008311); // [Riko] ...Yes! Thank you very much, Ozen!

		Riko.Facial("Idle.Angry").PlayAnim(0);

		Msg(1008312); // [Unmovable Sovereign Ozen] When you're ready, leave this Seeker Camp and come to the edge of the Abyss.
		Msg(1008313); // [Unmovable Sovereign Ozen] I'll be waiting there.

		RegB.Facial("Idle.Angry");

		Msg(1008314, 21); // [Reg] ......Roger.

		//On skip, hereBGMChanges
		Adv.PlayGameBgm(GetMapBgm());	//Of the mapBGMRestore

		// Accept quest: Edge of the Abyss
		Adv.QuestOrders(12);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Close the Curse-Repelling Vessel
		Adv.RemoteEvent(n"OnCloseBasket");

		// MIA_1_009_10to
		SetEventNo(100910);

		// Make Reg a supporter
		Adv.AddEventSupporter(2);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_1_009 "Hello" arc: Survival Training
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_009_41Clear the survival training
	//*************************************************************************
	void Hello100941_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Marulk  = Ctrl.SpawnActor(180, "0180Marulk", false,  1.f);
		auto Riko    = Ctrl.SpawnActor( 10, "0010Riko"  , false, -1.f);
		auto Reg     = Ctrl.SpawnActor( 20, "0020Reg"   , false, -1.f, false);
		auto Ozen    = Ctrl.SpawnActor( 40, "0040Ozen"  , true ,  0.f);
		auto MarulkB = Ctrl.SpawnActor(181, "0180Marulk");
		Marulk.PlayAnimNo = 0;
		Riko.PlayAnimNo = 0;
		Ozen.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam12_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam11_C1");

		// Bind to camera
		Ctrl.BindSwitcher(2, Marulk);
		Ctrl.BindSwitcher(2, Riko);
		Ctrl.BindSwitcher(2, Reg);
		Ctrl.BindSwitcher(1, Ozen);
		Ctrl.BindSwitcher(2, MarulkB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2, false);
		pause(); pause(); Adv.FadeIn(2.0f);

		MarulkB.Facial("Idle.Happy").PlayAnim(1);
		Marulk.Facial("Idle.Happy").PlayAnim(1).LookAt(Riko);

		Msg(1009046, 181); // [Marulk] ...Welcome back!

		// C002 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(MarulkB));
		Riko.Facial("Idle.Painful");
		Reg.Facial("Idle.Amazed");
		Ctrl.ExecSeq(SeqIn(Riko), SeqIn(Reg), SeqIn(Marulk, Riko));

		Riko.Facial("Idle.Sad_Close").PlayAnim(3);

		Msg(1009047); // [Riko] Oof.
		Msg(1009048); // [Riko] I'm super sleepy.

		Reg.Facial("Idle.Sad_Close").PlayAnim(3);

		Msg(1009049); // [Reg] Somehow... I feel like I've come back after a long time.

		Marulk.Facial("Idle.Happy_EyeOpen").PlayAnim(0);

		Msg(1009050); // [Marulk] It's actually been 10 days though.
		Msg(1009051); // [Marulk] Good work on the survival training. Both of you are amazing...

		// C006 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Ozen.Facial("Idle.Happy_EyeOpen");

		Msg(1009052); // [Unmovable Sovereign Ozen] ...What, so you were back.
		Msg(1009053); // [Unmoveable Sovereign Ozen] Then I have something to tell you. Come to my private room.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_009_50to
		SetEventNo(100950);

		// Update event state
		UpdateEvent();

		Adv.WarpPlayer(n"FromSt16_1");

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_009_50The truth of the Abyss
	//
	//	[Location]: Seeker Camp, Ozen's private room
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If Ozen is standing in Ozen's private room and you talk to her,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Hello100950_TalkEvent(const int id)
	{
		// Ozen
		if(id == 40) OnExecEvent(n"Hello100950_C001_Adv");
		// Generic character conversation event
		else return Common_TalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	C001~C020
	//-------------------------------------------------------------------------
	void Hello100950_C001_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Riko = Ctrl.SpawnActor( 10, "0010Riko", true, -1.4f);
		auto Reg  = Ctrl.SpawnActor( 20, "0020Reg" , true, -1.f, false);
		auto Ozen = Ctrl.SpawnActor( 40, "0040Ozen", true,  1.f, false);
		Ozen.OffsetYaw = 20.f;			//Face the protagonist with the whole body(So the jaw does not move)
		Riko.PlayAnimNo = 0;
		Ozen.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam30_C1");

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);		//LookAtCamera(Switcher number,Target number )

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(1, Ozen);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.LookAt(Ozen);
		Reg.LookAt(Ozen, true);
		Ozen.LookAt(LookTarget1, true);				// Look at the switcher-only look-at(Exclusive to here)
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(1009057); // [Unmovable Sovereign Ozen] From here on, you will be descending to the 3rd Layer, but...
		Msg(1009058); // [Unmovable Sovereign Ozen] If you don't want to kill the one you're waiting for, do not stay in the deep layers.
		Msg(1009059); // [Unmovable Sovereign Ozen] ...You'd better understand there's an old saying like that.

		Riko.PlayAnim(13);

		Msg(1009060); // [Riko] Umm?
		Msg(1009061); // [Reg] What does it mean?

		Ozen.PlayAnim(2);

		Msg(1009062); // [Unmovable Sovereign Ozen] Inside the Abyss, your sense of time gets all messed up.
		Msg(1009063); // [Unmovable Sovereign Ozen] It's particularly striking in the depths of the 5th Layer. You think you've only spent a few weeks...
		Msg(1009064); // [Unmovable Sovereign Ozen] It's common to find that several months have passed by the time you return to the surface.

		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(2);

		Msg(1009065); // [Riko] That rumor... it really was true...!
		Msg(1009066); // [Unmovable Sovereign Ozen] Hardly a rumor. I'm the one saying it.

		Ozen.PlayAnim(0);

		Msg(1009067); // [Unmovable Sovereign Ozen] Well, the only oddballs who'd try to live in the depths are White Whistles like us.
		Msg(1009068); // [Unmovable Sovereign Ozen] That legend from earlier says that if you stay too long in the Great Pit (the Abyss)...
		Msg(1009069); // [Unmovable Sovereign Ozen] They exaggerated, saying everyone waiting for you might end up dead.
		Msg(1009070); // [Riko] I get it!

		Ozen.Facial("Idle.Happy_EyeOpen");

		Msg(1009071); // [Unmovable Sovereign Ozen] To you on a journey of no return, this may seem irrelevant, but the problem is...
		Msg(1009072); // [Unmovable Sovereign Ozen] In the 6th and 7th Layers, we can't even guess how far this madness goes.

		Riko.Facial("Idle.Normal").PlayAnim(0);

		Msg(1009073); // [Riko] ...?

		Ozen.PlayAnim(1);

		Msg(1009074); // [Unmovable Sovereign Ozen] Lyza may not have spent as much time as we think she has.
		Msg(1009075); // [Unmovable Sovereign Ozen] On the surface, ten years. But if only a few years have passed at the bottom of the Abyss...

//ToDo Surprised expression6
		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(1);

		Msg(1009076); // [Unmovable Sovereign Ozen] Don't you feel the chance she is safe is pretty high?

//ToDo Surprised expression7
		Riko.Facial("Idle.Happy").PlayAnim(22);
		Reg.LookAt(Riko);
		Ozen.Facial("Idle.Normal").PlayAnim(0);

		Msg(1009077); // [Riko] ...! Ozen!!

		// C013 ---------------------------------------------------------------
		//Screen flash
		// white fade
		auto Pic3015 = Ctrl.SpawnPicture(3015, true).Show().PlayAnim(1, 10.f).WaitAnime();

		// Forehead flickSE
		Adv.PlayForceFeedback(EEventForceFeedback::HeavyHit);
		Adv.PlaySe(EEventSE::Dekopin);	// An extremely intense, abnormal impact sound

		// C014 ---------------------------------------------------------------
		Riko.Facial("Idle.Angry_Close").PlayAnim(23, 0.1f).NoLook();
		Pic3015.PlayAnim(2, 10.f);

		Msg(1009078); // [Riko] Oowwww...!
		Msg(1009079); // [Riko] That flick to the forehead really hurt...
		Msg(1009080); // [Unmovable Sovereign Ozen] In any case, try not to stay on the 5th Layer if you can.

		Riko.Facial("Idle.Sad").PlayAnim(0).LookAt(Ozen);
		Reg.LookAt(Ozen);

		Msg(1009081); // [Reg] And why is that?

		Ozen.PlayAnim(2);

		Msg(1009082); // [Unmovable Sovereign Ozen] It's so we don't run into other White Whistles.
		Msg(1009083); // [Unmovable Sovereign Ozen] The 5th Layer... the Sea of Corpses is the depth limit from which a human can return alive.
		Msg(1009084); // [Unmovable Sovereign Ozen] Some of them are probably there. The ones diving now are...

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C017 ---------------------------------------------------------------
		// The Sovereign of Guidance, Wakuna the Chosen
		auto Pic3008 = Ctrl.SpawnPicture(3008, true);
		Pic3008.PlayAnim(0);
		pause(); pause(); Adv.FadeIn();

		Msg(1009085); // [Unmovable Sovereign Ozen] "The Sovereign of Guidance," Wakuna the Chosen.

		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic3008);

		// “The Sovereign of Mystery,” Srajo the Mysterious.
		auto Pic3009 = Ctrl.SpawnPicture(3009, true);
		Pic3009.PlayAnim(0);
		pause(); pause(); Adv.FadeIn();

		Msg(1009086); // [Unmovable Sovereign Ozen] "The Sovereign of Mystery," Srajo the Mysterious.

		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic3009);

		// And “The Sovereign of Dawn,” Bondrewd the Novel.
		auto Pic3010 = Ctrl.SpawnPicture(3010, true);
		Pic3010.PlayAnim(0);
		pause(); pause(); Adv.FadeIn();

		Msg(1009087); // [Unmovable Sovereign Ozen] And "The Sovereign of Dawn," Bondrewd the Novel.

		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic3010);

		Ozen.Facial("Idle.Happy_EyeOpen").PlayAnim(0, 0.f);
		// C018 ---------------------------------------------------------------
		pause(); pause(); Adv.FadeIn();

		Msg(1009088); // [Unmovable Sovereign Ozen] ...those three. Those guys, Bondrewd especially, are dyed-in-the-wool scoundrels.
		Msg(1009089); // [Unmovable Sovereign Ozen] He's not kind like I am, so you better be careful.

		Reg.Facial("Idle.Sad");

		Msg(1009090); // [Reg] Is that...a joke?

		Adv.StopBgm(1.5f);

		Ozen.Facial("Idle.Normal");

		Msg(1009091); // [Unmovable Sovereign Ozen] Now, what I'm about to tell you must not be shared with anyone else.

		Adv.OnEndEvent(true, true);

		// C021~C025(Play sequence)
		Hello100950_C021_Seq();
	}
	//-------------------------------------------------------------------------
	//	C021~C025(Play sequence)
	//-------------------------------------------------------------------------
	void Hello100950_C021_Seq()
	{
/*
		Msg(1009092); // [Reg] Saying that, what Ozen spoke of was leaked down from the Last Dives of successive White Whistles...
		Msg(1009093); // [Reg] They were numerous secrets said to be passed down orally only among them.
		Msg(1009094); // [Reg] It is likely the deepest voice of the Abyss that a human can possess.
		Msg(1009095); // [Reg] It is about a mysterious mechanism for crossing the "sea" of the 5th Layer.
		Msg(1009096); // [Reg] That a White Whistle's tone is the key that activates certain Relics.
		Msg(1009097); // [Reg] The strange ring of the 7th Layer that some White Whistles say they saw.
		Msg(1009098); // [Reg] It means an unknown creature called the Gatekeeper, lurking in the unknown that leads to the bottom of the Abyss.
		Msg(1009099); // [Reg] Ozen's words, that she hates silly tricks, were true.
		Msg(1009100); // [Reg] This monster held nothing back, from start to finish...
		Msg(1009101); // [Unmovable Sovereign Ozen] Here.
		Msg(1009102); // [Reg] This is?
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1009092, 1009102);

		// C021~C025(Play sequence)
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_1_009_50");

		// After sequence play Hello100950_C026_Adv to
	}
	//-------------------------------------------------------------------------
	//	C026~C035
	//-------------------------------------------------------------------------
	void Hello100950_C026_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Riko = Ctrl.SpawnActor( 10, "0010Riko", true, -1.4f);
		auto Reg  = Ctrl.SpawnActor( 20, "0020Reg" , true, -1.f, false);
		auto Ozen = Ctrl.SpawnActor( 40, "0040Ozen", true,  1.f, false);
		Ozen.OffsetYaw = 20.f;			//Face the protagonist with the whole body(So the jaw does not move)
		Riko.PlayAnimNo = 0;
		Ozen.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam30_C1");

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);		//LookAtCamera(Switcher number,Target number )

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(1, Ozen);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.LookAt(Ozen);
		Reg.LookAt(Ozen, true);
		Ozen.LookAt(LookTarget1, true);				// Look at the switcher-only look-at(Exclusive to here)
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(1009103); // [Riko] Blaze Reap!

		Ozen.PlayAnim(4, 0.2f, false);

		Msg(1009104); // [Unmovable Sovereign Ozen] That's right. It's a weapon with which Lyza the Annihilator spilled much blood.

		Ozen.StopAnim().PlayAnim(3);

		Msg(1009105); // [Unmovable Sovereign Ozen] It's actually a tool for cave raiding, though...
		Msg(1009106); // [Unmovable Sovereign Ozen] I found Lyza's White Whistle... It was stuck like a grave marker in a patch of Eternal Fortunes.

		Riko.PlayAnim(15).NoLook();

		Msg(1009107); // [Riko] One of Mother's Relics...
		Msg(1009108); // [Unmovable Sovereign Ozen] The everlasting gunpowder inside, called Peace Phobia, works fine, but the outer casing is in bad shape. It can only be used a few more times at best.
		Msg_(1009109);// [Riko] ......

		Ozen.Facial("Idle.Sleep").NoLook();

		Msg(1009110); // [Unmovable Sovereign Ozen] Well, it's always been a piece of junk that sometimes misfires.
		Msg(1009111); // [Unmovable Sovereign Ozen] Knowing Lyza, she's probably found a new weapon or something.

		Ozen.Facial("Idle.Normal").PlayAnim(1).LookAt(LookTarget1);

		Msg(1009112); // [Unmovable Sovereign Ozen] I'll teach you how to use it. It should at least stand in for the Incinerator.

		Riko.Facial("Idle.Happy_EyeOpen").LookAt(Ozen);

		Msg(1009113); // [Riko] ...Ozen!

		Ozen.Facial("Idle.Happy_EyeOpen").PlayAnim(0);

		Msg(1009114); // [Unmovable Sovereign Ozen] And one more thing. Ask Marulk to guide you to the entrance of the 3rd Layer.

		Riko.Facial("Idle.Happy").PlayAnim(0).PlayAnim(4, 0.5f, false);

		Msg(1009115); // [Riko] Yes. Thank you so much!

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Add item: Blaze Reap
		MIAStatus::PlayerAddItem(3003, 1, true);

		// MIA_1_010_10to
		SetEventNo(101010);

		// Change Marulk to cave raiding outfit
		TalkMarulk = Adv.ReloadPreloadActor(TalkMarulk, "0181Marulk", "EV");

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_1_010 "Hello" Arc: Epilogue
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_010_10Epilogue
	//
	//	[Location]: Seeker Camp, where Marulk is placed
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: At the usual fixed position where Marulk is placed,
	//	 When you talk to Marulk, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Hello101010_TalkEvent(const int id)
	{
		// Marulk
		if(id == 181) OnExecEvent(n"Hello101010_Adv");
		// Generic character conversation event
		else return Common_TalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Marulk conversation
	//-------------------------------------------------------------------------
	void Hello101010_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

//In the original, Marulk wears cave raiding clothes
		// Character loading
		auto Riko   = Ctrl.SpawnActor( 10, "0010Riko"  , true , -1.f);
		auto Reg    = Ctrl.SpawnActor( 20, "0020Reg"   , true , -1.f, false);
		auto Marulk = Ctrl.SpawnActor(180, "0181Marulk", true, 1.f);
		Riko.PlayAnimNo = 0;
		Marulk.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam11_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(1, Marulk);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.LookAt(Marulk);
		Reg.LookAt(Marulk, true);
		Marulk.LookAt(Riko).Facial("Idle.Happy_EyeOpen");
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Marulk.PlayAnim(1);

		Msg(1010001); // [Marulk] Master told me to guide Riko and Reg to the entrance of the 3rd Layer.

		Marulk.Facial("Idle.Sad").PlayAnim(0);

		Msg(1010002); // [Marulk] But... with this... you're really going, aren't you? Do you have no regrets left?

		int sel = Choice(
			// [Choice 1] I do have something I regret.
			1010003,
			// [Choice 2] No. Everything is okay!
			1010004
		);

		// [Choice 1] I do have something I regret.
		if(sel == 0)
		{
			Riko.Facial("Idle.Sad").PlayAnim(2);

			Msg(1010005); // [Riko] I still... have regrets. I wanted to talk with Marulk more.

			Marulk.Facial("Idle.Sad").PlayAnim(2, 0.3f);

			Msg(1010006); // [Marulk] Uu...! Me too, Riko!

			Riko.Facial("Idle.Sad_Close").PlayAnim(0);

			Msg(1010007); // [Riko] So, let's put off departing just a little longer...

			Adv.OnEndEvent();
			return;
		}
		// [Choice 2] No. Everything is okay!
		else
		{
			Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(4, 0.5f, false);

			Msg(1010008); // [Riko] No. Everything is okay!

			Marulk.Facial("Idle.Happy").PlayAnim(4, 0.2f, false);

			Msg(1010009); // [Marulk] Well then, please follow me.

			Reg.Facial("Idle.Happy_EyeOpen");

			Msg(1010010); // [Reg] I'm counting on you, Marulk.
		}

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_010_11to
		SetEventNo(101011);

		Adv.GI.PlayMapNo = 15;
		Adv.OnChangeMap(19);
	}

}; // class HelloEvent16
