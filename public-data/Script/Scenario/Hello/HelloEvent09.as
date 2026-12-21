//*****************************************************************************
//	Map09 1st Layer / Multilayer Hill
//
//	MIA_1_006 "Hello" arc: Shake off the pursuers!
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent09 : HelloEventBase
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

		// Map10Open entrance to
		Adv.RemoteEvent(n"Enemy1600_After");
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// MIA_1_006_10Shake off the pursuers!
		if(EvNo == 100610)
		{
			OnExecEvent(n"Hello100610_Adv");
			return true;
		}
		// MIA_1_006_30Escape from the Silkfang
		else if(EvNo == 100630)
		{
			Hello100630_Seq(true);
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

		// MIA_1_006_20Found by the Silkfang
			 if(EvNo == 100620) EnableCollisionFromFindTag(n"EvOverlap_H100620", true, EMIACautionEnum::Main);
		else if(EvNo == 100621) EnableCollisionFromFindTag(n"EvOverlap_H100621", true, EMIACautionEnum::Main);
		// MIA_1_006_40Encounter with Black Whistle Hablog
		else if(EvNo == 100640) EnableCollisionFromFindTag(n"EvOverlap_H100640", true, EMIACautionEnum::Main);
		// MIA_1_006_40Encounter with Black Whistle Hablog
		// MIA_1_007_10Arrive at the Forest of Temptation
		if(EvNo == 100640 || EvNo == 100710)
		{
			EnableCollisionFromFindTag(n"EvOverlap_H000010", true, EMIACautionEnum::Main);
		}
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_1_006_20Found by the Silkfang
			 if(EvNo == 100620 && CallEvNo == 100620) OnExecEvent(n"Hello100620_Seq");
		else if(EvNo == 100621 && CallEvNo == 100621) OnExecEvent(n"Hello100630_Seq_");
		// MIA_1_006_40Encounter with Black Whistle Hablog
		else if(EvNo == 100640 && CallEvNo == 100640) OnExecEvent(n"Hello100640_Adv");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_1_006_20Found by the Silkfang
		if(EvNo == 100620)
		{
			InformationEvent(9001002, Overlaped); // [Information] Let's go to the ! location!
			return true;
		}
		// MIA_1_007_10Arrive at the Forest of Temptation
		else if(EvNo == 100710 && MapNo != 1000)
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
		// MIA_1_006_20Found by the Silkfang
			 if(EvNo == 100620) Hello100620_RunAway();
		// MIA_1_006_30Escape from the Silkfang
		else if(EvNo == 100630) Hello100640_Adv();
	}
//*****************************************************************************
//	MIA_1_006 "Hello" arc: Shake off the pursuers!
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_006_10Shake off the pursuers!
	//
	//	Place: Abyss 1st Layer, Edge of the Abyss
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Riko Soup ingredients have been gathered
	//*************************************************************************
	void Hello100610_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

/* The cooking tutorial here is cut

		Adv.WarpPlayer(n"EvCam_H100610_C1");

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_H100610_C1");

		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(1006001); // [Riko] ...Alright! Now I can cook a meal!

		Msg(1006002); // [Riko] It's ready! Hurry and eat, Reg!

		Adv.MsgClose();
		Adv.BlackFadeOut();
*/
		// C000 ---------------------------------------------------------------
		// Character loading
		auto Riko  = Ctrl.SpawnActor( 10, "0010Riko" , true ,  1.f);
		auto Reg   = Ctrl.SpawnActor( 20, "0020Reg"  , true , -1.f);
		auto Reg2  = Ctrl.SpawnActor( 22, "0022Reg");
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo", false,  1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
//		Ctrl.CreateSwitcher(1, 10, n"EvCam_H100610_C1");	// Already created for notes with the line above
		Ctrl.CreateSwitcher(2, 10, n"EvCam_H100610_C1");
		Ctrl.CreateSwitcher(3, 11, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(2, Riko);
		Ctrl.BindSwitcher(2, Reg);
		Ctrl.BindSwitcher(3, Reg2);
		Ctrl.BindSwitcher(3, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2, false);
		Riko.LookAt(Reg);
		Reg.LookAt(Riko, true);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

/* The cooking tutorial here is cut
		Riko.Facial("Idle.Happy_EyeOpen");
		Reg.Facial("Idle.Happy").PlayAnim(12, 0.5f, false);

		Msg(1006003); // [Reg] Phew. I am full.
		Msg(1006004); // [Reg] That "Riko Soup" just now tasted better than the "Riko Bomb"!
		Msg_(1006005); // [Reg] (The appearance was beyond saving, but...)

		Riko.Facial("Idle.Happy");

		Msg(1006006); // [Riko] I'm glad!

		Reg.Facial("Idle.Normal").PlayAnim(2, 0.2f);

		Msg_(1006007);// [Reg] ...!
*/
		Adv.PlayBgm(14); // 1st Layer 2
		
		Msg(1006008); // [Reg] That's right! I forgot all about this!

		Riko.Facial("Idle.Normal");

		Msg(1006009); // [Riko] What is it, Reg?

		// C007 ---------------------------------------------------------------
		// Popup: envelope
		auto Pic2013 = Ctrl.SpawnPicture(2013, true).In();

		Reg.PlayAnim(1);

//		Msg(1006010); // [Reg] I got distracted by "Riko Soup" and carelessly forgot to mention it, but...
		Msg(1006011); // [Reg] Somehow, something like this was in my back pocket! I only just noticed.
		Msg(1006012); // [Riko] What's this? An envelope?

		Pic2013.Out();

		// C008 ---------------------------------------------------------------

		Reg.PlayAnim(0);

		Msg(1006013); // [Reg] Well, go ahead and take a look inside.

		Riko.PlayAnim(2, 0.2f);

		Msg_(1006014);// [Riko] ...!
		Msg(1006015); // [Riko] Th-This... my mom's sealed envelope!!
		Msg(1006016); // [Riko] Reg, did you swipe it and bring it here!?!?
		Msg(1006017); // [Reg] No, look closely. The paper back then should have been in tatters.
		Msg(1006018); // [Reg] This is probably just a copy, right?

		Riko.PlayAnim(13).NoLook();

		Adv.StopBgm(1.5f);

		Msg(1006019); // [Riko] You're right. Huh? But why??
		Msg(1006020); // [Reg] Actually, I missed the chance to say it, but just before leaving the orphanage...

		// C013 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut(1.5f);
		Ctrl.DestroyPicture(Pic2013);

		// C014 ---------------------------------------------------------------
		//	[Location]: Belchero Orphanage, hallway
		//	[Time]: Night
		//	[Weather]: unspecified (sunny)

		// Change the time to night
		int BackupAbyssTime = GetAbyssTime();
		Adv.SetAbyssTimeAndReset(20, 0);
		// Weather reset
		Adv.GI.EnableEventWeather(FMIAWeatherParams(), Adv.OriginalViewTarget);

		Ctrl.SwitchCamera(3, false);

		// Event background: Belchero Orphanage, hallway
		auto Pic1015 = Ctrl.SpawnPicture(1015).Show();

		Adv.Wait(1.f);
		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(1006021); // [???] ...Reg, where are you going?

		// C017 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Reg2));
		Reg2.SetPos(-1.f).Facial("Idle.Surprise_One");
		Ctrl.ExecSeq(SeqIn(Jiruo, Reg2), SeqIn(Reg2, Jiruo));

		Reg2.Facial("Idle.Surprise_One").PlayAnim(2, 0.2f);

		Msg(1006022, 22); // [Reg] T-To the bathroom...

		Reg2.Facial("Idle.Sad");

		Msg(1006023, 22); // [Reg] Leader, you're the one out this late at night...

		Jiruo.Facial("Idle.Sleep");

		Msg(1006024); // [Jiruo] You idiots, it's a patrol. I do it every day after you all fall asleep.

		Jiruo.Facial("Idle.Normal").PlayAnim(7);

		Msg(1006025); // [Jiruo] By the way, do you know where Riko is? She does not seem to be in her room.

		Reg2.PlayAnim(1);

		Msg(1006026, 22); // [Reg] Riko...
		Msg(1006027, 22); // [Reg] ...went to take a dump!
		Msg(1006028); // [Jiruo] This late at night?

		Reg2.PlayAnim(0).NoLook();

		Msg(1006029, 22); // [Reg] She has the runs...

		Jiruo.Facial("Idle.Amazed").PlayAnim(0);

		Msg(1006030); // [Jiruo] Eating off the ground again? Good grief, that one...
		Msg_(1006031);// [Reg] ......

		Jiruo.Facial("Idle.Normal").PlayAnim(0);
		Reg2.Facial("Idle.Normal").LookAt(Jiruo);

		Msg(1006032); // [Jiruo] You're going to the toilet too, aren't you?
		Msg(1006033); // [Jiruo] Stay with her and make sure she’s okay.

		Reg2.PlayAnim(10, 0.5f, false);

		Adv.StopBgm(1.5f);

		Msg(1006034, 22); // [Reg] ......Roger.

		// C026 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);

		Ctrl.DestroyPicture(Pic1015);

		// Restore time to original
		Adv.SetAbyssTimeAndReset(BackupAbyssTime / 100, BackupAbyssTime % 100);
		// Restore weather
		Adv.GI.DisableEventWeather(Adv.OriginalViewTarget);

		Ctrl.SwitchCamera(2, false);

		Riko.LookAt(Reg).Facial("Idle.Amazed").PlayAnim(0);
		Reg.LookAt(Riko, true).StopAnim(0.f);

		Adv.Wait(1.f);
		Adv.ResumeEnvSound();
		pause(); pause(); Adv.FadeIn(1.f);

		Adv.PlayBgm(14); // 1st Layer 2

		// C027 ---------------------------------------------------------------
		Msg(1006035); // [Reg] ...That's what happened.
		Msg(1006036); // [Riko] Why a dump...?

		Riko.Facial("Idle.Normal");
		Reg.Facial("Idle.Sleep");

		Msg(1006037); // [Reg] At the time, I thought I really had him fooled.
		Msg(1006038); // [Reg] When I noticed just now, it was in my back pocket.

		Reg.Facial("Idle.Normal");

		Msg(1006039); // [Reg] The only one who could do something like this is him...

		Riko.Facial("Idle.Happy_EyeOpen");

		Msg(1006040); // [Riko] Leader... Will you cheer for us...?

		Reg.Facial("Idle.Sad");

		Msg(1006041); // [Reg] Hmm? True, that might be the case, but...
		Msg(1006042); // [Reg] It doesn't seem right.

		// C032 ---------------------------------------------------------------
		// Popup:Jiruo's letter
		auto Pic2012 = Ctrl.SpawnPicture(2012, true).In();

		Riko.Facial("Idle.Normal");

		Msg(1006043); // [Riko] Hm? There's a different-sized paper inside...

		Riko.Facial("Idle.Surprise_One").PlayAnim(8, 0.2f);

		Msg(1006044); // [Riko] ...!?

		Reg.Facial("Idle.Normal");

		Msg(1006045); // [Reg] What happened, Riko?
		Msg(1006046); // [Letter] I'll depart at dawn to capture you.

		Reg.Facial("Idle.Surprise_One").PlayAnim(2, 0.2f);

		Msg(1006047); // [Reg] What...! Is this the Leader's handwriting?!?

		Pic2012.Out();

		// C036 ---------------------------------------------------------------
		Riko.Facial("Idle.Sad").PlayAnim(10);

		Msg(1006048); // [Riko] You mean pursuers are already after us!?!?
		Msg(1006049); // [Reg] Pursuers?
		Msg(1006050); // [Riko] Yes. There's no doubt!

		Reg.Facial("Idle.Angry").PlayAnim(1);

		Msg(1006051); // [Reg] In that case, we are in trouble.

		Riko.Facial("Idle.Angry").PlayAnim(2);

		Msg(1006052); // [Riko] Hurry, we've gotta get going!
		Msg(1006053); // [Riko] Reg! Hide the campfire traces! I'll check if I forgot anything!

		Reg.Facial("Idle.Angry");

		Msg(1006054); // [Reg] I'm on it!

		// C042 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);
		Ctrl.DestroyPicture(Pic2012);

		Riko.Facial("Idle.Normal").PlayAnim(0);
		Reg.Facial("Idle.Normal").PlayAnim(0, 0.f);

		// Put awaySE
		Adv.PlaySe(EEventSE::PutAway);
		Adv.Wait(1.5f);
		pause(); pause(); Adv.FadeIn(1.f);

		// C043 ---------------------------------------------------------------
		Msg(1006055); // [Riko] Are you ready?!
		Msg(1006056); // [Reg] Of course.

		Reg.Facial("Idle.Sad");

		Msg(1006057); // [Reg] Even so...
		Msg(1006058); // [Reg] Shiggy said that if a Red Whistle escapes to the 2nd Layer, no pursuers will come, but...
		Msg(1006059); // [Reg] Why would the leader do something this backwards...?

		Riko.Facial("Idle.Angry");

		Msg_(1006060);// [Riko] ......
		Msg(1006061); // [Riko] ...I'm sure we're being tested. This is the last lesson.
		Msg(1006062); // [Riko] If we get caught in a place like this...
		Msg(1006063); // [Riko] The bottom of the Abyss is utterly impossible...!

		Reg.Facial("Idle.Angry").PlayAnim(4, 0.2f, false);

		Msg(1006064); // [Reg] I see. Roger!

		Riko.PlayAnim(4, 0.5f, false);

		Msg(1006065); // [Riko] Let's go. Our goal is the 2nd Layer!

		// Settle quest: 1st Layer Journey 3
		Adv.QuestClear(6);

		Adv.BlackFadeOut();

		// MIA_1_006_20 to
		SetEventNo(100620);

		Adv.WarpPlayer(n"EvPos_H100610");
		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"SuppoterFromSt07_0_0"));

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();

		// place name display
		Adv.PC.OpenMapNamePlate(Adv.PlayMapNo);
	}
	//*************************************************************************
	//	MIA_1_006_20Found by the Silkfang
	//
	//	Place: Abyss 1st Layer, Edge of the Abyss
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When you come near a silkfang, this event occurs forcibly.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Hello100620_Seq()
	{
/*
		Msg(1006066); // [Riko] ...!?
		Msg(1006067); // [Reg] What is it, Riko? That sticky stuff...
		Msg(1006068); // [Riko] Reg...behind you...
		Msg(1006069); // [Riko] It's a silkfang!
		Msg(1006070); // [Reg] What do we do?!? Shall we defeat it here!
		Msg(1006071); // [Riko] No! I have an idea! Let's run to that cliff!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1006066, 1006071);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_1_006_20");

		// After sequence play Hello100620_RunAway to
	}
	//-------------------------------------------------------------------------
	//	Escape after sequence play
	//-------------------------------------------------------------------------
	void Hello100620_RunAway()
	{
		auto Ctrl = Adv.OnBeginEvent();

		Adv.WarpPlayer(n"EvPlayer_H100621");
		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"EvSupporter_H100621"));


		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_H100621");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		// MIA_1_006_21 to
		SetEventNo(100621);

		// Update event state
		UpdateEvent();

		Adv.PlayGameBgm(33); // generic battle

		Adv.bIsPlaySeq = true;
		Adv.OnEndEvent();

		Adv.PC.bCanOpenMenu = false;
	}
	//*************************************************************************
	//	MIA_1_006_30Escape from the Silkfang
	//
	//	Place: Abyss 1st Layer, Edge of the Abyss
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//*************************************************************************
	void Hello100630_Seq_() { Hello100630_Seq(false); }
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Hello100630_Seq(bool bIsLoaded = false)
	{
/*
		Msg(1006072); // [Reg] ...Riko! We made it to the cliff!!
		Msg(1006073); // [Riko] Wrap your arms around the silkfang!

		Msg(1006074); // [Riko] Reg! Jump!!!
		Msg(1006075); // [Riko] A silkfang can't leave its territory, so it becomes a "weight"!
		Msg(1006076); // [Reg] What an irredeemable plan.!!
		Msg(1006077); // [Riko] It worked!
		Msg(1006078); // [Reg] Yeah, we got through.
		Msg(1006079); // [Riko] Let's keep on moving, Reg!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1006072, 1006073);

		Adv.SequenceSetup(ESoundMode::KEEP, FadeOutSpeed: 0.2f);

		if(!bIsLoaded)
		{
			UnloadEnemiesLevel("_H100621");

			// MIA_1_006_30 to
			SetEventNo(100630);

			// Auto-save
			Adv.AutoSave();
		}

		// Play sequence
		Adv.DirectPlaySequence("SEQ_MIA_1_006_30");

		// After sequence play Hello100640_Adv to
	}
	//*************************************************************************
	//	MIA_1_006_40Encounter with Black Whistle Hablog
	//
	//	Place: Abyss 1st Layer, Edge of the Abyss
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 When you move Riko with player control, this event occurs.
	//*************************************************************************
	void Hello100640_Adv()
	{
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1006074, 1006079);
		Adv.ApplySequenceBacklogs();

		// MIA_1_006_40 to
		SetEventNo(100640);

		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		Adv.WarpPlayer(n"EvPos_H100640");

		// Character loading
		auto Riko   = Ctrl.SpawnActor( 10, "0010Riko"  , true, -1.f);
		auto Reg    = Ctrl.SpawnActor( 20, "0020Reg"   , true,  1.f);
		auto Habolg = Ctrl.SpawnActor(100, "0100Habolg", true,  0.f);
		auto Nat	= Ctrl.SpawnActor(160, "0161Nat"   , true, -1.6f);
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy", true, -1.5f, false);
		auto RikoB  = Ctrl.SpawnActor( 11, "0010Riko"  , true, -1.f);
		auto RegB   = Ctrl.SpawnActor( 21, "0020Reg"   , true,  1.f);
		Riko.PlayAnimNo = 3;
		Habolg.PlayAnimNo = 0;
		RikoB.PlayAnimNo = 2;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 12, n"EvCam_H100640_C1");
		Ctrl.CreateSwitcher(2, 12, n"EvPos99");
		Ctrl.CreateSwitcher(3, 12, n"EvCam_H100640_C2");
		Ctrl.CreateSwitcher(4, 12, n"EvCam_H100640_C3");
		Ctrl.CreateSwitcher(5, 10, n"EvCam_H100640_C1");

		// Bind to camera
		Ctrl.BindSwitcher(5, Riko);
		Ctrl.BindSwitcher(5, Reg);
		Ctrl.BindSwitcher(1, Habolg);
		Ctrl.BindSwitcher(2, Nat);
		Ctrl.BindSwitcher(2, Shiggy);
		Ctrl.BindSwitcher(3, RikoB);
		Ctrl.BindSwitcher(3, RegB);

		// Switcher-only look-at
		auto LookTarget2 = Ctrl.LookAtCamera(5, 2);		//LookAtCamera(Switcher number,Target number )
		auto LookTarget3 = Ctrl.LookAtCamera(3, 1);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(5, false);
		Riko.LookAt(Reg).Facial("Idle.Sad_Close");
		Reg.LookAt(Riko, true).Facial("Idle.Sad");
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Adv.PlayBgm(14); // 1st Layer 2

		Msg(1006080); // [Riko] *huff*... *huff*...

		Reg.PlayAnim(2);

		Msg(1006081); // [Reg] Riko, are you okay?
		Msg(1006082); // [Riko] Hah, hah... Yeah. I'm okay. I'm fine.
		Msg_(1006083); // [Reg] (Not being used to this, she's probably using extra stamina)
		Msg_(1006084); // [Reg] (First time at this depth. An untouched path. And...)

		Riko.Facial("Idle.Normal").PlayAnim(0);

		Msg(1006085); // [Riko] What is it, Reg?

		Reg.Facial("Idle.Normal").PlayAnim(5, 0.2f, false);

		Msg(1006086); // [Reg] No, it's nothing. The pursuers don't seem to have come yet.

		Riko.Facial("Idle.Happy_EyeOpen");

		Msg(1006087); // [Riko] We're going down off the route, so even if they catch up, they won't find us that easily!
		Msg(1006088); // [Riko] Besides, the search party moves in groups of 3 or more, so we can find them first.
		Msg(1006089); // [Reg] In that case, Riko. Let's take a short break.

		Riko.Facial("Idle.Normal");

		Msg(1006090); // [Riko] What? But...
		Msg(1006091); // [Reg] Surely they won't catch up to us this soon.
		Msg(1006092); // [Reg] And besides... I have to pee...

		Riko.Facial("Idle.Happy_EyeOpen");

		Msg(1006093); // [Riko] Ah... Then me too.

		// C013 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		// C014 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");
		Reg.StopAnim(0.f);

		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(1006094); // [Reg] Hey, Riko. About that delusion of yours, the one you said about the Leader's letter...

		Riko.Facial("Idle.Angry");

		Msg(1006095); // [Riko] You mean the last class? It's not a delusion...!

		Riko.Facial("Idle.Normal");
		Reg.PlayAnim(4, 0.2f, false);

		Msg(1006096); // [Reg] Yeah... I feel like that wasn't wrong.
		Msg(1006097); // [Reg] Maybe the schemes night after night, and...
		Msg(1006098); // [Reg] Even the fact that I'm a robot...
		Msg(1006099); // [Reg] The Leader may have seen through it.
		Msg_(1006100);// [Riko] ......

		Reg.Facial("Idle.Angry");

		Msg(1006101); // [Reg] On top of that, if they let me carry that envelope...
		Msg(1006102); // [Reg] We have to get away cleanly and live up to the Leader's expectations.

		Riko.Facial("Idle.SmugFace");

		Msg(1006103); // [Riko] Yeah!

		// Move in rustling grassSE
		Adv.PlaySe(EEventSE::GrassPush);

		Reg.Facial("Idle.Surprise_One").StopAnim().PlayAnim(2, 0.5f).NoLook();


		Msg_(1006104);// [Reg] ...!

		Reg.Facial("Idle.Angry");

		Msg(1006105); // [Reg] I just sensed something...

		Riko.Facial("Idle.Sad");
		Adv.StopBgm(1.5f);

		Msg(1006106); // [Riko] What's wrong, Reg!?!?

		Riko.Facial("Idle.Surprise_One").PlayAnim(28, 0.4f);
		Reg.PlayAnim(15, 0.4f).LookAt(LookTarget2, false);

		Adv.PlayBgm(36); // Terror

		Msg(1006107); // [Reg] They're right above us!

		Adv.MsgClose();
		Adv.WhiteFadeOut(0.5f);

		// C023 ---------------------------------------------------------------
		//Stop facing up first
		RikoB.Facial("Idle.Sad");
		RegB.PlayAnim(2, 0.f);

		Habolg.Facial("Idle.Angry");
		Habolg.PlayAnim(7, 0.f, false);

		// LandingSE
		Adv.PlayForceFeedback(EEventForceFeedback::Landing);
		auto AudioComp = Adv.PlaySe(EEventSE::Habolg_Landing);	// Hablog landingSE

		Ctrl.SwitchCamera(1, false);
		RikoB.LookAt(LookTarget3);
		RegB.LookAt(LookTarget3, true);
		pause(); pause(); Adv.FadeIn(0.5f);

		Adv.RemoteEvent(n"Play_Camera_Shake");	//Map08on the persistent level ofBPsettings
		Adv.Wait(0.3f);
		Adv.RemoteEvent(n"Stop_Camera_Shake");

		Habolg.WaitAnime().PlayAnim(8, 0.f);
		Adv.Wait(1.f);

		// C024 ---------------------------------------------------------------
		Msg_(1006108);// [???]………….

		if(AudioComp != nullptr) AudioComp.FadeOut(0.2f, 0.f);

		// C025 ---------------------------------------------------------------
//Fleeing cutscene camera to_C2to
		Riko.SetPos(-1.5f, false);
		Reg.SetPos(-1.5f);
		Habolg.SetPos(0.8f);
		Ctrl.BindSwitcher(4, Riko);
		Ctrl.BindSwitcher(4, Reg);
		Ctrl.BindSwitcher(4, Habolg);
		Ctrl.SwitchCamera(3);

		RikoB.PlayAnim(8, 0.2f);
		RegB.PlayAnim(13);
		Riko.Facial("Idle.Sad").PlayAnim(8).LookAt(Habolg);
		Reg.Facial("Idle.Angry").PlayAnim(13, 0.f).LookAt(Habolg, true);
		Habolg.PlayAnim(0).LookAt(Riko, true);

		Msg(1006109, 21); // [Reg] When did they catch up to us?!!?
		Msg_(1006110); // [Reg] (It's just one person. Can we slip away somehow?)
		Msg(1006111, 11); // [Riko] Oh... Huh!
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		// C028 ---------------------------------------------------------------
//Fleeing cutscene camera to_C3to
		Ctrl.SwitchCamera(4);
		Habolg.Facial("Idle.SmugFace").PlayAnim(0);
		Adv.Wait(2.f);
		pause(); pause(); Adv.FadeIn(1.5f);

		Adv.StopBgm(1.5f);

		Msg(1006112); // [???] As expected of Lyza's daughter. You're pretty fast, aren't you.

		Msg(1006113); // [Habo] Riko, how about that. I'm pretty capable too, aren't I.

		Riko.Facial("Idle.Angry");

		Adv.PlayBgm(31); // Heroic

		Msg(1006114); // [Riko] Uncle Habo?! But why...?
		Msg_(1006115); // [Reg] (Black Whistle Hablog...)
		Msg_(1006116); // [Reg] (Even without being a White Whistle, to be this skilled...!)
		Msg_(1006117); // [Reg] (What do I do? At least let Riko escape first...)

		Adv.StopBgm(1.5f);

		Habolg.Facial("Idle.Happy_EyeOpen").LookAt(Reg);

		Msg(1006118); // [Habo] That being said, Reg!
		Msg(1006119); // [Habo] That was a blind spot!! To think you were the Supreme Treasure of the Abyss!

		// C032 ---------------------------------------------------------------
		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In();

		Msg(1006120); // [Habo] Hey! Let’s take a good look...

		Pic1012.WaitAnime();

		Riko.SetPos(-1.5f);
		Reg.SetPos(-1.5f, false);

		Riko.Facial("Idle.Sad").PlayAnim(10);
//		Reg.Facial("Idle.Sad_Close").PlayAnim(3, 0.f);
		Reg.Facial("Idle.Sleep").PlayAnim(3, 0.f);
		Reg.Human.ShowProp(0, true); // Blush display

		// TouchingSE
		AudioComp = Adv.PlaySe(EEventSE::Reg_Touch);	// The original's soft expression of touching RegSE

		Msg(1006121); // [Habo] No, let me touch it! Oh? Even the skin is a Relic! You can't tell just by looking.

		if(AudioComp != nullptr) AudioComp.FadeOut(0.2f, 0.f);

		// TouchingSE
		AudioComp = Adv.PlaySe(EEventSE::Reg_Touch);	// The original's soft expression of touching RegSE

		Adv.PlayBgm(30); // Daily Life 3

		Msg(1006122); // [Reg] Gaaaahah!

		if(AudioComp != nullptr) AudioComp.FadeOut(0.2f, 0.f);

		Pic1012.Out();

		// C034 ---------------------------------------------------------------
		Msg(1006123); // [Riko] Ummm, Uncle Habo?

		Habolg.Facial("Idle.Happy").PlayAnim(1).LookAt(Riko);

		Msg(1006124); // [Habo] Haar har har! Sorry, sorry. I hadn't explained yet.
		Msg(1006125); // [Habo] I didn't come here to catch you guys.

		Riko.Facial("Idle.Normal").PlayAnim(0);

		Adv.StopBgm(1.5f);

		Msg(1006126); // [Riko] Huh?!

		// C037 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);
		Ctrl.DestroyPicture(Pic1012);

		// C038 ---------------------------------------------------------------
		//	[Location]: City of Orth, spice shop (Laffi's shop)
		//	[Time]: day
		//	[Weather]: unspecified (sunny)

		Ctrl.BindSwitcher(2, Habolg);
		Ctrl.SwitchCamera(2, false);

		// Event background: Laffi's shop
		auto Pic1014 = Ctrl.SpawnPicture(1014).Show();

//		Nat.LookAt(Habolg, true); // Changed to raise the face on the motion side
		Shiggy.LookAt(Habolg, true);
		Habolg.LookAt(Nat, true);

		Nat.Facial("Idle.Angry").PlayAnim(14, 0.f);
		Shiggy.Facial("Idle.Angry").PlayAnim(2, 0.f);
		Habolg.Facial("Idle.Normal").PlayAnim(0, 0.f);

		Adv.Wait(1.f);
		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn(1.5f);

		Msg(1006127); // [Nat] ...Please!
		Msg(1006128); // [Nat] I'm not saying all the way to Seeker Camp!
		Msg(1006129); // [Nat] At least until those guys make it to the 2nd Layer...!

		Shiggy.PlayAnim(1);

		Msg(1006130); // [Shiggy] Besides, it's doubtful even a White Whistle could find it...
		Msg(1006131); // [Shiggy] This might be your last chance to see the true form of the Supreme Treasure of the Abyss!
		Msg(1006132); // [Nat] Reg is really fast...
		Msg(1006133); // [Nat] But with your speed, I'm sure you can catch up to them, Uncle Habo!

		Habolg.Facial("Idle.SmugFace").PlayAnim(2);

		Adv.StopBgm(1.5f);

		Msg(1006134); // [Habo] Yeah! Let's go!!!

		// C042 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);
		Ctrl.DestroyPicture(Pic1014);

		// C043 ---------------------------------------------------------------
		Ctrl.BindSwitcher(4, Habolg);
		Ctrl.SwitchCamera(4, false);

		Riko.LookAt(Habolg);
		Reg.LookAt(Habolg, true);
		Habolg.LookAt(Riko, true);

		Riko.Facial("Idle.Normal").PlayAnim(0);
		Reg.Facial("Idle.Normal").PlayAnim(0, 0.f);
		Habolg.Facial("Idle.Happy_EyeOpen").PlayAnim(0, 0.f);

		Adv.Wait(1.f);
		Adv.PlayBgm(14); // 1st Layer 2
		pause(); pause(); Adv.FadeIn(1.0f);

		Msg(1006135); // [Habo] ...And so I came to pay my respects to the Supreme Treasure of the Abyss.
		Msg(1006136); // [Riko] Haaah. Nat and Shiggy...

//Todo Blush
		Reg.Facial("Idle.Sleep").PlayAnim(3);

		Msg(1006137); // [Reg] I wish paying your respects was the only thing you did.

		Habolg.Facial("Idle.Happy").PlayAnim(1);

		Msg(1006138); // [Habo] Haar har har har!
		Msg(1006139); // [Habo] By the way, the search party was looking around the Twisted Crag. That'll still take a while.

		Riko.Facial("Idle.BitterSmile").PlayAnim(11).NoLook();
		Reg.Facial("Idle.HAppy_EyeOpen").PlayAnim(0);
		Reg.Human.ShowProp(0, false);	// Hide blush

		Msg(1006140); // [Riko] Thank goodness!

		Habolg.Facial("Idle.Happy_EyeOpen").PlayAnim(0);

		Msg(1006141); // [Habo] Well then. Now that I've seen the Supreme Treasure of the Abyss, I'd better keep my promise to those guys!
		Msg(1006142); // [Habo] Let's go, you two. I'll come along as far as Seeker Camp!

		Riko.Facial("Idle.Normal").PlayAnim(0).LookAt(Habolg);

		Msg(1006143); // [Riko] Really!?
		Msg(1006144); // [Habo] You bet!

		Reg.PlayAnim(1).LookAt(Riko);

		Msg(1006145); // [Reg] Having a Black Whistle with us is reassuring. Right, Riko!

		Riko.Facial("Idle.Sad");

		Msg_(1006146);// [Riko] ......
		Msg(1006147); // [Riko] ...Uncle Habo. Um... um...
		Msg(1006148); // [Habo] Oh! What is it?

		Riko.Facial("Idle.Angry_Close").PlayAnim(12);
		Reg.Facial("Idle.Normal");

		Msg(1006149); // [Riko] I'm sorry! That won't do!

		Habolg.Facial("Idle.Normal");

		Msg(1006150); // [Habo] Huh...? That's not fair...

		// C056 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		Riko.Facial("Idle.Sad").PlayAnim(0);
		Reg.Facial("Idle.Normal").PlayAnim(0, 0.f).LookAt(Habolg, true);
		Habolg.Facial("Idle.Happy_EyeOpen").PlayAnim(0, 0.f);

		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.5f);

		// C057 ---------------------------------------------------------------
		Msg(1006151); // [Habo] Oh, I see!
		Msg(1006152); // [Habo] A final exam, huh? Pretty clever of him, really.
		Msg(1006153); // [Habo] Well, if that's the case, it can't be helped!

		Habolg.PlayAnim(2);

		Msg(1006154); // [Habo] He ought to come himself, at least at the end.
		Msg(1006155); // [Habo] No... then I'd catch him right away, so that won't do!

		Habolg.Facial("Idle.Happy").PlayAnim(1);

		Msg(1006156); // [Habo] Haar har har har!
		Msg(1006157); // [Riko] I'm sorry, Uncle Habo. I mean, you came all this way and everything.
		Msg(1006158); // [Habo] Don't worry about it!

		Habolg.Facial("Idle.Angry").PlayAnim(0);

		Msg(1006159); // [Habo] But listen. Since I can't go with you, there's something I should say now. It's the most important thing.
		Msg(1006160); // [Habo] About the "Seeker Camp" you all are heading to next...
		Msg(1006161); // [Habo] The guardian there is a bit of a strange one.

		Riko.Facial("Idle.Normal");

		Msg(1006162); // [Riko] You mean the person who found my mom's sealed envelope?

		Habolg.PlayAnim(4, 0.5f, false);

		Msg(1006163); // [Habo] Right... Unmovable Sovereign, "Ozen the Unmoving." An active White Whistle.
		Msg(1006164); // [Habo] She put Riko, born in the depths of the Abyss, into that Curse-Repelling Vessel...
		Msg(1006165); // [Habo] This is also what carried her to the surface together with Lyza.

		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(2);

		Msg(1006166); // [Riko] White Whistle!! And the very one who saved my life!?
		Msg(1006167); // [Riko] Wow!
		Msg(1006168); // [Reg] But, Habo... I don't think it's something you'd particularly hesitate to say...
		Msg_(1006169);// [Habo] ...
		Msg(1006170); // [Habo] Please be wary of White Whistle Ozen.
		Msg(1006171); // [Habo] I can't go into the details myself. There may be something painful for Riko... Please be prepared.
		Msg(1006172); // [Riko] I'll be fine! I want to meet a White Whistle! And I want to ask about my mother too!

		Habolg.Facial("Idle.Happy_EyeOpen").StopAnim();

		Msg(1006173); // [Habo] Yeah, you'll be fine. You've got a reliable partner too.

		Habolg.LookAt(Reg);
		Reg.LookAt(Habolg);

		Msg(1006174); // [Habo] ...Reg, take care of Riko.

		Reg.Facial("Idle.Happy_EyeOpen").PlayAnim(4, 0.2f, false);

		Msg(1006175); // [Reg] Roger! Just leave it to me.

		Habolg.LookAt(Riko);
		Riko.PlayAnim(0);

		Msg(1006176); // [Riko] Well then, I'm off, Habo!
		Msg(1006177); // [Habo] Yeah, off you go.

		Habolg.Facial("Idle.Happy");

		Msg(1006178); // [Habo] If you dawdle, you'll become a White Whistle and catch up to me!

		Riko.Facial("Idle.Happy");

		Msg(1006179); // [Riko] Yeah... Give Auntie my regards too!

		// C071 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);

		Riko.Hide();
		Reg .Hide();

		// C072 ---------------------------------------------------------------
		Habolg.SetPos(0.f);
		Habolg.Facial("Idle.Angry").NoLook(true);
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(1006180); // [Habo] No matter what, we're children of the Abyss.
		Msg(1006181); // [Habo] Sooner or later... I already knew, though.

		Habolg.PlayAnim(6);
		Adv.MsgClose();
		Adv.Wait(1.5f);

		Msg(1006182); // [Habo] Take care, Riko.

		Adv.MsgClose();

		// Accept quest: 1st Layer Journey 4
		Adv.QuestOrders(7);

		Adv.BlackFadeOut();

		Adv.WarpPlayer(n"EvPlayer_H100640");
		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"EvReg_H100640"));

		// MIA_1_007_10 to
		SetEventNo(100710);

		// Update event state
		UpdateEvent();

		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();
	}

}; // class HelloEvent09
