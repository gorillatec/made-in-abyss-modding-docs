//*****************************************************************************
//	Map19 2nd Layer / Heaven's Waterfall
//
//	MIA_1_010 "Hello" Arc: Epilogue
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent19 : HelloEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_1_010_11Epilogue
	private UASPreloadActor		TalkMarulk;
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// MIA_1_010_11Epilogue
		if(EvNo == 101011)
		{
//In the original, Marulk wears cave raiding clothes
			TalkMarulk = Adv.PreloadTalkActor("0181Marulk", "Ev", n"EvPos_H101010");
		}

		// No hole
		Adv.RemoteEvent(n"Enemy1610_Before");
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// MIA_1_010_11Epilogue
		if(EvNo == 101011)
		{
			OnExecEvent(n"Hello101011_C007_Adv");
			return true;
		}

		// Update event state
		UpdateEvent();

		return false;
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// to staff roll
		if(SeqNo == 101012) OnExecEvent(n"Hello_Staffroll_Seq");
		// DeepArc unlock
		else if(SeqNo == 101013) OnExecEvent(n"DeepOpen");
	}
//*****************************************************************************
//	MIA_1_010 "Hello" Arc: Epilogue
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_010_11Epilogue
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~C006(Play sequence)
	//-------------------------------------------------------------------------
	// cut
	//-------------------------------------------------------------------------
	//	C007~C015
	//-------------------------------------------------------------------------
	void Hello101011_C007_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

//In the original, Marulk wears cave raiding clothes
		auto Riko   = Ctrl.SpawnActor( 10, "0010Riko"  , true , -1.2f);
		auto Reg    = Ctrl.SpawnActor( 20, "0020Reg"   , true , -1.2f, false);
		auto Zapo   = Ctrl.SpawnActor(200, "0200Zapo"  , true ,  1.2f);
		auto Yelme  = Ctrl.SpawnActor(210, "0210Yelme" , true ,  1.2f, false);
		auto Marulk = Ctrl.SpawnActor(180, "0181Marulk", false,  1.f);
		Riko.PlayAnimNo = 0;
		Marulk.PlayAnimNo = 3;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvCam_H101010_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(1, Zapo);
		Ctrl.BindSwitcher(1, Yelme);
		Ctrl.BindSwitcher(1, Marulk);

		// C007 ---------------------------------------------------------------
		Ctrl.SetLightScaleToAllActor(0.25f);
		Ctrl.SwitchCamera(1, false);
		Riko.LookAt(Zapo).Facial("Idle.Happy_EyeOpen");
		Reg.LookAt(Zapo, true).Facial("Idle.Happy_EyeOpen");
		Zapo.LookAt(Riko, true);
		Yelme.LookAt(Riko, true);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Yelme.PlayAnim(3);

		Msg(1010011); // [Yelme] You're leaving already? I'm gonna be lonely.

		Zapo.Facial("Idle.Sleep").PlayAnim(3);

		Msg(1010012); // [Old Man Zapo] It sure will.

		Yelme.Facial("Idle.Happy_EyeOpen").PlayAnim(2);

		Msg(1010013); // [Yelme] Even so, not coming to see us off...
		Msg(1010014); // [Yelme] Isn't Ozen cold too?

		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(5, 0.5f, false);
		Yelme.Facial("Idle.Normal").PlayAnim(0);
		Zapo.Facial("Idle.Normal").PlayAnim(0);

		Msg(1010015); // [Riko] No... it's all right. I've already gotten plenty.

		Reg.PlayAnim(4, 0.2f, false);

		Msg(1010016); // [Reg] Yeah. She took so much care of us.

		Riko.Facial("Idle.Happy");

		Msg(1010017); // [Riko] Ozen has taught us all sorts of things... It would be too much to take any more.

		Yelme.Facial("Idle.Happy_EyeOpen").PlayAnim(1);

		Msg(1010018); // [Yelme] What...? Pretty modest, unlike how it looks.

		Ctrl.ExecSeq(SeqOut(Zapo), SeqOut(Yelme));
		Marulk.Facial("Idle.Sad");
		Ctrl.ExecSeq(SeqIn(Marulk), SeqLookAt(Riko, Marulk), SeqLookAt(Reg, Marulk));
		Riko.Facial("Idle.Happy_EyeOpen");

		Msg(1010019); // [Riko] Bye... Marulk. Take care.

		Adv.OnEndEvent(true, true);

		// MIA_1_010_12 to
		SetEventNo(101012);

		// C016~C032(Play sequence)
		Hello101011_C016_Seq();
	}
	//-------------------------------------------------------------------------
	//	C016~C032(Play sequence)
	//-------------------------------------------------------------------------
	void Hello101011_C016_Seq()
	{
/*
		Msg(1010020); // [Marulk] I... hate to say this, but...
		Msg(1010021); // [Marulk] If you came back saying "it's impossible after all"... how happy I would be...
		Msg(1010022); // [Reg] Marulk...
		Msg(1010023); // [Marulk] ...I've seen off many people leaving from here on a journey of no return.
		Msg(1010024); // [Marulk] I... today is the saddest I've ever been...
		Msg(1010025); // [Unmovable Sovereign Ozen] Reg... that child...
		Msg(1010026); // [Unmovable Sovereign Ozen] As expected, you picked up cave raiding techniques quickly.
		Msg(1010027); // [Unmovable Sovereign Ozen] I didn't want to let you go until you remembered various memories...
		Msg(1010028); // [Unmovable Sovereign Ozen] Well, nothing I can do about it.
		Msg(1010029); // [Unmovable Sovereign Ozen] Hey, Lyza. Utterly irredeemable.
		Msg(1010030); // [Unmovable Sovereign Ozen] How very irredeemable.
		Msg(1010031); // [Riko] ...Reg. Are you ready?
		Msg(1010032); // [Reg] Of course. Let's go, Riko!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1010020, 1010032);

		// C016~C032(Play sequence)
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_1_010_10", 101012);

		// After sequence play, to the title screen
	}
	//-------------------------------------------------------------------------
	//	Staff roll(Play sequence)
	//-------------------------------------------------------------------------
	void Hello_Staffroll_Seq()
	{
		Adv.SequenceSetup();

		Adv.PC.bCanOpenSystemMenu = false;
		ULibShare::EnableScreenShot(false);
		ULibShare::EnableRecording(false);
		ULibShare::EnableLiveStreaming(false);

		Adv.DirectPlaySequence("SEQ_STAFFROLL_H", 101013);

		// After sequence playDeepOpento
	}
	//-------------------------------------------------------------------------
	//	DeepArc unlock
	//-------------------------------------------------------------------------
	void DeepOpen()
	{
		Adv.StopBgm();

		// No.01 Start of a Legend [HELLO ABYSS Cleared]
		ULibUtilities::UnlockAchievement(1);

		auto Ctrl = Adv.OnBeginEvent(false, true, EnvVolume: 0.f);
		Ctrl.BlackOut(true);
		ULibShare::EnableScreenShot(true);
		ULibShare::EnableRecording(true);
		ULibShare::EnableLiveStreaming(true);
		pause(); pause(); Adv.FadeIn();

		if(!Adv.GI.bClearedHello)
		{
			Adv.GI.bClearedHello = true;
			Adv.SystemSave();
			// Patch2 Deeparc unlocked from the start
/*
			// [Information]DEEP IN ABYSSis now playable. To play, return to the title screen and select "From the Beginning."
			FMIAEventMessage MsgInfo = MIADatabase::GetEventMessage(9001004);
			Adv.ShopMsg(0, MsgInfo.Message, 0, true);
			Adv.MsgClose();
*/
		}

		// save
		Adv.GI.InitializeNewGame(true);
		Adv.GI.PlayEventNo = 100101;
		Adv.GI.PlayMapNo   = 80;
		// Set progress
		Adv.GI.EventProgress = 1;
		Adv.SaveGame();

		// To title
		Adv.OnEndEvent(true, true);
		Gameplay::OpenLevel(ULibLevel::GetLevelNmae(0));
	}
}; // class HelloEvent19
