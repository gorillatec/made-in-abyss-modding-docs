//*****************************************************************************
//	Map18 2nd Layer / Edge of the Abyss
//
//	MIA_4_022 Character Quest arc: Seeker Camp 4
//	MIA_4_023 Character Quest arc: Seeker Camp 5
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;

class DeepEvent18 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// MIA_4_022_20"On the way to the flower field with Marulk"
		// MIA_4_023_10Find the flower field
		// Event occurring
		if(Chr4022_IsActive(1) || Chr4022_IsActive(2))
		{
			SetEvFlag(EEventFlag::LOAD_ENEMY_LEVEL, false);
		}

		if(GetEvFlag(EEventFlag::LOAD_ENEMY_LEVEL))
		{
			// Add enemy sublevel loading
			LoadEnemiesLevel("_HD");
			// Sublevel loading
			Adv.LoadSubLevels(SubLevelList);
		}
		else
		{
			// Random placement prohibited
			Adv.bStopRandomSpawn = true;
		}
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// Ottobas dung
		EnableCollisionFromFindTag(n"EvOttobusFecal", false, bSetHidden: true);

		// Update event state
		UpdateEvent();

		return false;
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// MIA_4_022_20"On the way to the flower field with Marulk"
			 if(Chr4022_IsActive(1)) EnableCollisionFromFindTag(n"EvOverlap_C402220", true, EMIACautionEnum::Sub);
		// MIA_4_023_10Find the flower field
		else if(Chr4022_IsActive(2)) EnableCollisionFromFindTag(n"EvOverlap_C402310", true, EMIACautionEnum::Sub);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_4_022_20"On the way to the flower field with Marulk"
			 if(CallEvNo == 402220 && Chr4022_IsActive(1)) OnExecEvent(n"Chr402220_Adv");
		// MIA_4_023_10Find the flower field
		else if(CallEvNo == 402310 && Chr4022_IsActive(2)) OnExecEvent(n"Chr402310_C001_Adv");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_4_022_20"On the way to the flower field with Marulk"
		// MIA_4_023_10Find the flower field
		if(Chr4022_IsActive(1) || Chr4022_IsActive(2))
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
		// MIA_4_023_10Find the flower field
			 if(SeqNo == 402310) OnExecEvent(n"Chr402310_BattleStart");
		// MIA_4_023_20Battle with the primeval creature in the flower field ended
		else if(SeqNo == 402320) OnExecEvent(n"Chr402320_C018_Adv");
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_4_023_20Battle with the primeval creature in the flower field ended
		if(Tag == n"ChrC4023") OnExecEvent(n"Chr402320_C001_Adv");
	}
//*****************************************************************************
//	MIA_4_022 Character Quest arc: Seeker Camp 4
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_022_20"On the way to the flower field with Marulk"
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//
	//	[Location]: Abyss 2nd Layer - *Undecided*
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 It is assumed this event occurs when the player moves there under player control.
	//*************************************************************************
	void Chr402220_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Marulk = Ctrl.SpawnActor(180, "0181Marulk", true,   1.f);
		auto Simred = Ctrl.SpawnActor(190, "0190Simred", false, -1.f);
		auto Zapo   = Ctrl.SpawnActor(200, "0200Zapo");
		auto Yelme  = Ctrl.SpawnActor(210, "0210Yelme",  false,  1.f);
		Marulk.PlayAnimNo = 2;
		Simred.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C402220_C1");
		Ctrl.CreateSwitcher(2, 11, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Marulk);
		Ctrl.BindSwitcher(2, Simred);
		Ctrl.BindSwitcher(2, Zapo);
		Ctrl.BindSwitcher(2, Yelme);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.PlayAnim(2, 0.f);
		Marulk.Facial("Idle.Painful");
		pause(); pause(); Adv.FadeIn();

		Msg(4022028); // [Marulk] ...When I saw it before, I thought it was around here.

		// C003 ---------------------------------------------------------------
		Player.LookAt(Marulk);
		Marulk.LookAt(Player).PlayAnim(0).Facial("Idle.Normal");

		Msg(4022029); // [Marulk] No luck. Let's go a bit further.

		// C004 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.PlayAnim(0).PlayAnim(4, bLoop: false).WaitAnime();

		Adv.MsgClose();
		Adv.StopBgm();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut();

		// C005 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2, false);

		// Set to daytime
		int AbyssTime = GetAbyssTime();
		Adv.SetAbyssTimeAndReset(11, 0);

		// Event background: Seeker Camp, guest room
		auto Pic1023 = Ctrl.SpawnPicture(1023).Show();
		Zapo.Facial("Idle.Angry");

		Ctrl.SetLightColorToAllActor(FLinearColor::White);
		Ctrl.SetLightScaleToAllActor(0.5f);
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn();

		Msg(4022030); // [Old Man Zapo] ...This is bad. To think this happened while we were away.

		// C006 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Zapo));

		Ctrl.ExecSeq(SeqIn(Simred, Ctrl.LookAtCamera()), SeqIn(Yelme, Ctrl.LookAtCamera()));

		Msg(4022031); // [Simred] It can't be helped. Ozen isn't here either, so Marulk's judgment is the right call.

		// C007 ---------------------------------------------------------------
		Yelme.LookAt(Simred);

		Msg(4022032); // [Yelme] That may be so, but if something happened to Marulk while Ozen is away...

		// C008 ---------------------------------------------------------------
		Simred.PlayAnim(2).Facial("Idle.Painful").LookAt(Yelme);
		Yelme.PlayAnim(2).Facial("Idle.Painful");

		Msg(4022033); // [Simred] Ah... We won't get off with just being strung up naked!

		// C009 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Simred), SeqOut(Yelme));
		Zapo.PlayAnim(2).Facial("Idle.Angry");
		Ctrl.ExecSeq(SeqIn(Zapo));

		Msg(4022034); // [Old Man Zapo] I don’t even want to think about it.

		// C010 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Zapo));

		Simred.Facial("Idle.Angry");
		Yelme.Facial("Idle.Normal");
		Ctrl.ExecSeq(SeqIn(Simred, Ctrl.LookAtCamera()), SeqIn(Yelme, Simred));

		Msg(4022035); // [Simred] Old Man Zapo, stand by here. Keep us linked. We'll go after Marulk.

		Yelme.PlayAnim(0);

		Msg(4022036); // [Yelme] Hey. The antidote herbs look pretty bad too. It might be too late.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Restore the time
		Adv.SetAbyssTimeAndReset(AbyssTime / 100, AbyssTime % 10);

		SetEvVal(EEventValue::CHR_MONITORING_BASE_4, 2);

		// Update event state
		UpdateEvent();

		// After this, it returns to the protagonist's play position, and player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_023 Character Quest arc: Seeker Camp 5
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_023_10Find the flower field
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//
	//	[Location]: Abyss 2nd Layer - *Flower Field* (<- apparently a map like this exists)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Somewhere in the flower field there is an in-game destination display, and
	//	 when you move up to there under player control, this event
	//	 It is assumed that it will occur.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(ADV)
	//-------------------------------------------------------------------------
	void Chr402310_C001_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Marulk = Ctrl.SpawnActor(180, "0181Marulk", true,   1.f);
		auto Simred = Ctrl.SpawnActor(190, "0190Simred", true,  -1.f);
		auto Yelme  = Ctrl.SpawnActor(210, "0210Yelme",  true,   1.f);
		Marulk.PlayAnimNo = 2;
		Simred.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C402310_C1");
		Ctrl.CreateSwitcher(2, 11, n"EvCam_C402310_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Marulk);
		Ctrl.BindSwitcher(2, Simred);
		Ctrl.BindSwitcher(2, Yelme);

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(2, 1);		//LookAtCamera(Switcher number,Target number )
		auto LookTarget2 = Ctrl.LookAtCamera(2, 2);		//LookAtCamera(Switcher number,Target number )

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.PlayAnim(2, 0.f).Facial("Idle.Angry");
		Marulk.Facial("Idle.Angry");
		Simred.LookAt(LookTarget1, true);				// Look at the switcher-only look-at
		Yelme.LookAt(LookTarget2, true);				// Look at the switcher-only look-at
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(0.5f);

		//Lip-sync adjustment
		Marulk.Human.USoundVowelComponent.MorphOpenSpeed = 0.5f;
		Marulk.Human.USoundVowelComponent.MorphCloseSpeed = 0.5f;
		Marulk.Human.USoundVowelComponent.MorphOpenWait = 1.f;

/*
		Marulk.Human.USoundVowelComponent.MorphOpenSpeed = 0.6f;
		Marulk.Human.USoundVowelComponent.MorphCloseSpeed = 0.6f;
		Marulk.Human.USoundVowelComponent.MorphOpenWait = 1.f;

		Marulk.Human.USoundVowelComponent.MorphNameA = FName("Mouth_Damage");
		Marulk.Human.USoundVowelComponent.MorphNameI = FName("Mouth_Sad");
		Marulk.Human.USoundVowelComponent.MorphNameU = FName("Mouth_Sad");
		Marulk.Human.USoundVowelComponent.MorphNameE = FName("Mouth_Damage");
*/

		Player.LookAt(Marulk);
		Marulk.LookAt(Player);

		Msg(4023001); // [Marulk] ...Here! Right here! Let's hurry and look for the antidote herbs.

		// C003 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(0).PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(1.f);

		// C004 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Player.Facial("Idle.Normal");
		Marulk.Facial("Idle.Normal");
  		Yelme.Human.SetLookAtClampForEyes(2.f, 1.f);    // prevent crossed eyes

		Msg(4023002); // [Simred] ...Finally caught up.
		Adv.MsgHide();

		// C005 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		//Lip-sync adjustment
		Marulk.Human.USoundVowelComponent.MorphOpenSpeed = 0.6f;
		Marulk.Human.USoundVowelComponent.MorphCloseSpeed = 0.6f;
		Marulk.Human.USoundVowelComponent.MorphOpenWait = 1.f;

		Player.LookAtCamera();
		Marulk.LookAtCamera();

		Msg(4023003); // [Marulk] Simred!?
		Adv.MsgHide();

		// C006 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Marulk.Facial("Idle.Angry");

		Msg(4023004); // [Yelme] Glad you're safe. Now I can face Ozen.
		Adv.MsgHide();

		// C007 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Adv.MsgOpen();
		Marulk.PlayAnim(2);

		//Lip-sync adjustment
		Marulk.Human.USoundVowelComponent.MorphOpenSpeed = 0.4f;
		Marulk.Human.USoundVowelComponent.MorphCloseSpeed = 0.4f;
		Marulk.Human.USoundVowelComponent.MorphOpenWait = 1.f;

		Msg(4023005); // [Marulk] Please help, both of you. There should be antidote herbs in this flower field.
		Adv.MsgHide();

		// C008 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg(4023006); // [Yelme] Here...? Did flowers even bloom in a place like this?
		Msg(4023007); // [Simred] Maybe this thing's a fleeing flower, ain't it?

		// C010 ---------------------------------------------------------------
		Yelme.LookAt(Simred);

		Msg(4023008); // [Yelme] A fleeing flower?

		// C011 ---------------------------------------------------------------
		Yelme.PlayAnim(2);

		Msg(4023009); // [Yelme] ...So that means that thing is nearby, right?

		// C012 ---------------------------------------------------------------
		Simred.PlayAnim(2).Facial("Idle.Angry");
		Yelme.Facial("Idle.Angry").LookAtCamera();

		Msg(4023010); // [Simred] That’s true.

		Adv.OnEndEvent(true, true);

		// C014~(Play sequence)
		Chr402310_C014_Seq();
	}
	//-------------------------------------------------------------------------
	//	C014~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr402310_C014_Seq()
	{
		// Ottobas appears

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_4_023_10", 402310);

		// After sequence play Chr402310_BattleStart to
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Chr402310_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_C402310");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		// Add Simred and Yelme as supporters
		Adv.AddEventSupporter(-1, 7, 8);

		SetEvVal(EEventValue::CHR_MONITORING_BASE_4, 3);

		ShowBossWall(n"BossField_C402310");

		// Update event state
		UpdateEvent();

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Scenario control: confine to the map
	//
	//	If needed, seal the map so you cannot leave this area.
	//*************************************************************************
	//*************************************************************************
	//	MIA_4_023_20Battle with the primeval creature in the flower field ended
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//
	//	[Location]: Abyss 2nd Layer - *Flower Field* (<- apparently a map like this exists)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when the battle with the primeval creature in the flower field ends.
	//	 -> Not a total wipe or the like, but a certain number of primeval creatures
	//	  May become a process where repelling them ends the battle.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(ADV)
	//-------------------------------------------------------------------------
	void Chr402320_C001_Adv()
	{
		if(!IsAliveAndIdle()) return;
		auto Ctrl = Adv.OnBeginEvent();

		UnloadEnemiesLevel("_C402310");

		// Character loading
		auto Simred = Ctrl.SpawnActor(190, "0190Simred", true, -1.f);
		auto Yelme  = Ctrl.SpawnActor(210, "0210Yelme",  true,  1.f);
		auto Marulk = Ctrl.SpawnActor(180, "0182Marulk");
		Simred.PlayAnimNo = 0;
		Marulk.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam_C402310_C1");
		Ctrl.CreateSwitcher(2, 17, n"EvCam_C402310_C2");

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);		//LookAtCamera(Switcher number,Target number )
		auto LookTarget2 = Ctrl.LookAtCamera(1, 2);		//LookAtCamera(Switcher number,Target number )

		// Bind to camera
		Ctrl.BindSwitcher(1, Simred);
		Ctrl.BindSwitcher(1, Yelme);
		Ctrl.BindSwitcher(2, Marulk);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Simred.LookAt(LookTarget1, true);				// Look at the switcher-only look-at
		Yelme.LookAt(LookTarget2, true);				// Look at the switcher-only look-at
		pause(); pause(); Adv.FadeIn();

		//Lip-sync adjustment
		Marulk.Human.USoundVowelComponent.MorphOpenSpeed = 0.4f;
		Marulk.Human.USoundVowelComponent.MorphCloseSpeed = 0.4f;
		Marulk.Human.USoundVowelComponent.MorphOpenWait = 1.f;

  		Yelme.Human.SetLookAtClampForEyes(2.f, 1.f);    // prevent crossed eyes


		// Popup: antidote herb(4910)
		auto Pic2040 = Ctrl.SpawnPicture(2040, true).In();

		Msg(4023011); // [Yelme] I've secured the antidote herbs.
		Msg(4023012); // [Simred] With this, the objective is achieved.

		Pic2040.Out();

		// C004 ---------------------------------------------------------------
		Simred.LookAt(Yelme).Facial("Idle.Surprise_One");
		Yelme.LookAt(Simred);

		Msg(4023013); // [Simred] ...Hm? Where's Marulk?

		// C005 ---------------------------------------------------------------
		Simred.LookAt(LookTarget1, true);				// Look at the switcher-only look-at
		Yelme.LookAt(LookTarget2, true);				// Look at the switcher-only look-at

		Msg(4023014); // [Marulk] Waaaaah!?!?

		// C006 ---------------------------------------------------------------
		// On the cut change, in a primeval creature's trap (spiderweb-like threads)
		// Discover the captive Marulk. It also looks like Marulk is strung up naked.
		// Event background: Marulk strung up naked
		Marulk.Facial("Idle.Painful");
		Adv.PlayBgm(30); // Daily Life 3
		Ctrl.SwitchCamera(2);

		// C007 ---------------------------------------------------------------
		Msg(4023015); // [Simred] This is bad. When did it come to that...
		Msg(4023016); // [Marulk] Please help!

		// C009 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Simred.Facial("Idle.Normal");
		Yelme.PlayAnim(3).Facial("Idle.BitterSmile");

		Msg(4023017); // [Yelme] Marulk... You like being hung up, huh.

		Adv.StopBgm();
		Adv.OnEndEvent(true, true);

		// C011~(Play sequence)
		Chr402320_C011_Seq();
	}
	//-------------------------------------------------------------------------
	//	C011~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr402320_C011_Seq()
	{
/*
		Msg(4023018); // [Yelme] I know already. I'm going to help right now...
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklog(4023018);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_4_023_20", 402320);

		// After sequence play Chr402320_C018_Adv to
	}
	//-------------------------------------------------------------------------
	//	C018~(ADV)
	//-------------------------------------------------------------------------
	void Chr402320_C018_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Ozen   = Ctrl.SpawnActor( 40, "0041Ozen");
		auto Marulk = Ctrl.SpawnActor(180, "0181Marulk");
		auto Simred = Ctrl.SpawnActor(190, "0190Simred", false, -1.f);
		auto Yelme  = Ctrl.SpawnActor(210, "0210Yelme",  false,  1.f);
		Ozen.PlayAnimNo = 0;
		Marulk.PlayAnimNo = 0;
		Simred.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam_C402310_C1");
		Ctrl.CreateSwitcher(2, 15, n"EvCam_C402310_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Marulk);
		Ctrl.BindSwitcher(1, Simred);
		Ctrl.BindSwitcher(1, Yelme);
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(2, Ozen);

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);		//LookAtCamera(Switcher number,Target number )
		auto LookTarget2 = Ctrl.LookAtCamera(1, 2);		//LookAtCamera(Switcher number,Target number )

		// C018 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Marulk.Facial("Idle.Surprise_One");
		pause(); pause(); Adv.FadeIn();
		Marulk.PlayAnim(2);

		//Lip-sync adjustment
		Marulk.Human.USoundVowelComponent.MorphOpenSpeed = 0.4f;
		Marulk.Human.USoundVowelComponent.MorphCloseSpeed = 0.4f;
		Marulk.Human.USoundVowelComponent.MorphOpenWait = 1.f;

		Msg(4023019); // [Marulk] Master!

		// C019 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Marulk));
		Simred.Facial("Idle.Painful");
		Yelme.Facial("Idle.Painful");
		Ctrl.ExecSeq(SeqIn(Simred, Ctrl.LookAtCamera()), SeqIn(Yelme, Ctrl.LookAtCamera()));
		Simred.PlayAnim(2);
		Yelme.PlayAnim(2);

		Msg(4023020); // [Subterranean Bandits] Ozen!!

		// C020 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Ozen.PlayAnim(3).Facial("Idle.Amazed");

		Msg(4023021); // [Unmovable Sovereign Ozen] Oh, you... You're all so pitiful.

		// C021 ---------------------------------------------------------------
		Ozen.PlayAnim(0).Facial("Idle.Normal");

		Msg(4023022); // [Unmovable Sovereign Ozen] From picking weeds, of all things. Did you get the antidote herbs?

		// C022 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Simred.LookAt(LookTarget1, true);				// Look at the switcher-only look-at
		Yelme.LookAt(LookTarget2, true);				// Look at the switcher-only look-at
		Simred.PlayAnim(0);
		Yelme.PlayAnim(0);
		Marulk.PlayAnim(0).Facial("Idle.Angry");

		Msg(4023023); // [Yelme] Of course. Well then, I'll head back a step ahead.

		// C023 ---------------------------------------------------------------
		// Yelme's footstepsSE
/* Unnecessary
		Adv.PlaySe(EEventSE::Foot_Dirt);
*/
		Ctrl.ExecSeq(SeqOut(Simred), SeqOut(Yelme));
		Ctrl.ExecSeq(SeqIn(Marulk));
		Marulk.PlayAnim(2);

		Msg(4023024); // [Marulk] Please! Please save that person!

		// Add item: antidote herbs
		MIAStatus::PlayerAddItem(4910, 1, true);
		// Settle quest: Herb Search
		Adv.QuestClear(100);

		// C024 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C025 ---------------------------------------------------------------
		Player.Show();
		Ozen.SetPos(1.f, false);
		Ctrl.SwitchCamera(2, false);

		Player.LookAt(Ozen, true);
		Ozen.LookAt(Player, true);
		pause(); pause(); Adv.FadeIn();

		Msg(4023025); // [Unmovable Sovereign Ozen] Oh? What a coincidence that you're here too.

		// C026 ---------------------------------------------------------------
		Ozen.Facial("Idle.Surprise");

		Msg(4023026); // [Unmovable Sovereign Ozen] ...Hm? You've graduated from Blue Whistle, have you?

		// C027 ---------------------------------------------------------------
		Ozen.PlayAnim(3).Facial("Idle.Amazed");

		Msg(4023027); // [Unmovable Sovereign Ozen] That said, with your skill, facing these must have been tough.

		// C028 ---------------------------------------------------------------
		Ozen.PlayAnim(0).PlayAnim(4, bLoop: false).Facial("Idle.Normal");

		Msg(4023028); // [Unmovable Sovereign Ozen] Well, if you'd come to me, I think you could have moved a little better.

		// C029 ---------------------------------------------------------------
		Player.Facial("Idle.Sad");
		Ozen.StopAnim().Facial("Idle.BitterSmile");

		Msg(4023029); // [Unmovable Sovereign Ozen] Come to think of it, did your friend come back?

		// C030 ---------------------------------------------------------------
		Ozen.Facial("Idle.Normal");

		// Protagonist shakes head left and right
		Adv.MsgClose();
		Player.PlayAnim(5, bLoop: false).WaitAnime();

		// C031 ---------------------------------------------------------------
		Msg(4023030); // [Unmovable Sovereign Ozen] Don't worry. Eventually, all souls return to the bottom of the Abyss.

		// C032 ---------------------------------------------------------------
		Ozen.Facial("Idle.Happy");

		Msg(4023031); // [Unmovable Sovereign Ozen] You first, or your friend first... It'll be a sight to see which is faster.

		// C033 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Ozen.SetPos(0.f).NoLook(true);

		Msg(4023032); // [Marulk] Master, you’ve gone too far!

		// C034 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Player.Hide();
		Ozen.PlayAnim(3).Facial("Idle.BitterSmile");
		Simred.SetPos(0.f).Facial("Idle.Normal").NoLook(true);

		Msg(4023033); // [Unmovable Sovereign Ozen] Have I?

		// C035 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Marulk.Hide();
		Simred.Show();

		Msg(4023034); // [Simred] Now, now, Ozen. It won't get across properly like that.
		Msg(4023035); // [Simred] This is the Abyss. The great pit of the Abyss.
		Msg(4023036); // [Simred] You want to teach that reality is crueler than Ozen's words, don't you?

		// C038 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Ozen.PlayAnim(0).Facial("Idle.Normal");

		Msg(4023037); // [Unmovable Sovereign Ozen] I don't know about that.
		Msg(4023038); // [Unmovable Sovereign Ozen] ...Well, whatever. You all head back first.

		// C040 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C041 ---------------------------------------------------------------
		Player.Show();
		Ozen.SetPos(1.f, false);
		Player.LookAt(Ozen, true).Facial("Idle.Normal");
		Ozen.LookAt(Player, true);
		Adv.TimeElapsed();

		Msg(4023039); // [Unmovable Sovereign Ozen] ...That's right, you.

		// C042 ---------------------------------------------------------------
		Ozen.Facial("Idle.Amazed");

		Msg(4023040); // [Unmovable Sovereign Ozen] This time, the opposite of before, it seems Marulk was the one who was looked after.

		// C043 ---------------------------------------------------------------
		Ozen.Facial("Idle.BitterSmile");

		Msg(4023042); // [Unmovable Sovereign Ozen] I don't like being in someone's debt.

		// C044 ---------------------------------------------------------------
		Ozen.Facial("Idle.Normal");

		Msg(4023043); // [Unmovable Sovereign Ozen] ...So, if you feel like it, come see me.

		// C045 ---------------------------------------------------------------
		Ozen.Facial("Idle.Happy");

		Msg(4023044); // [Unmovable Sovereign Ozen] I'll teach you something more useful than searching for your friend.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Remove Marulk, Simred, and Yelme from supporters
		Adv.DelEventSupporter();

		// "Seeker Camp 4" cleared
		EvCleared(EEventValue::CHR_MONITORING_BASE_4);
		EventStatus.EventCleared(180);

		// Update event state
		UpdateEvent();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		// Player control becomes possible.
		Adv.OnSaveAndEndEvent();
	}

}; // class DeepEvent18
