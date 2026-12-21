//*****************************************************************************
//	Map37 4th Layer / Unyielding Flower Garden
//
//	MIA_4_006 Character Quest arc: Know-It-All Girl_Worldview arc"
//	MIA_4_007 Character Quest arc: Cooking Girl 1
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;

class DeepEvent37 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_4_006_10Riko speaks passionately about the Abyss
	// MIA_4_006_20Find Reg in the Unyielding Flower Garden
	private		UASPreloadActor		TalkReg;		// Reg
	private		UASPreloadActor		Smoke;			// black fog
	// MIA_4_007_10Battle with the illusion-showing enemy ended
	private		UASPreloadActor		TalkRiko;		// Riko
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		auto EvValRiko = GetEvVal(EEventValue::CHR_RIKO);

		// MIA_4_006_10Riko speaks passionately about the Abyss
		// MIA_4_006_20Find Reg in the Unyielding Flower Garden
		if(EvValRiko >= 5 && EvValRiko <= 6)
		{
			TalkReg = Adv.PreloadTalkActor("0020Reg", "EV", n"EvPos_C400620", false);
			// black fog
			Smoke = Adv.PreloadTalkItem("Smoke", n"EvPos_C400621");
		}

		// MIA_4_006_10Riko speaks passionately about the Abyss
		// MIA_4_006_20Find Reg in the Unyielding Flower Garden
		// MIA_4_007_10Battle with the illusion-showing enemy ended
		// MIA_4_007_20Riko's home cooking, part 1
		if(EvValRiko >= 5 && EvValRiko <= 8)
		{
			TalkRiko = Adv.PreloadTalkActor("0010Riko", "EV", n"EvPos_C400710", false);

			// Random placement prohibited
			Adv.bStopRandomSpawn = true;

			// Add enemy sublevel loading
			if(EvValRiko == 8) LoadEnemiesLevel("_C4007");
		}
		else
		{
			// Add enemy sublevel loading
			LoadEnemiesLevel("_D");
		}

		// Sublevel loading
		Adv.LoadSubLevels(SubLevelList);
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// MIA_4_006_10Riko speaks passionately about the Abyss
		if(Chr4001_IsActive(5))
		{
			Chr400610_Adv();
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
		//---------------------------------------------------------------------
		//	Setup character for conversation
		//---------------------------------------------------------------------
		// MIA_4_006_20Find Reg in the Unyielding Flower Garden
		if(Chr4001_IsActive(6))
		{
			TalkReg .Show();
			TalkRiko.Hide();
		}
		// MIA_4_007_20Riko's home cooking, part 1
		if(Chr4001_IsActive(8)) TalkRiko.Show();

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// Riko's exclamation mark settings
		if(TalkRiko != nullptr) TalkRiko.ShowCaution(EventStatus.GetCautionType(37, 10));
		// Reg's exclamation mark settings
		if(TalkReg  != nullptr) TalkReg .ShowCaution(EventStatus.GetCautionType(37, 20), false);

		// MIA_4_006_20Find Reg in the Unyielding Flower Garden
			 if(Chr4001_IsActive(6)) EnableCollisionFromFindTag(n"EvOverlap_C400620");
		// MIA_4_008_10Riko's home cooking 2
		else if(Chr4001_IsActive(9)) EnableCollisionFromFindTag(n"EvOverlap_H000033", true, EMIACautionEnum::Sub);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_4_006_20Find Reg in the Unyielding Flower Garden
		if(CallEvNo == 400620 && Chr4001_IsActive(6)) OnExecEvent(n"Chr400620_C001_Adv");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Character conversation event
	//*************************************************************************
	bool CharaTalkEvent(const int EvNo, const int CharaID) override
	{
		// MIA_4_007_20Riko's home cooking, part 1
		if(Chr4001_IsActive(8)) OnExecEvent(n"Chr400720_TalkRiko");
		else return false;

		return true;
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		if(false
			// MIA_4_006_20Find Reg in the Unyielding Flower Garden
			|| Chr4001_IsActive(6)
			// MIA_4_008_10Riko's home cooking 2
			|| (Chr4001_IsActive(9) && MapNo != 3300)
		) {
			InformationEvent(9001002, Overlaped); // [Information] Let's go to the ! location!
			return true;
		}
		// MIA_4_007_20Riko's home cooking, part 1
		else if(Chr4001_IsActive(8))
		{
			InformationEvent(9001031, Overlaped); // [Information] Let's look for ingredients on this map!
			return true;
		}

		return false;
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_4_006_20Find Reg in the Unyielding Flower Garden
		if(SeqNo == 400620) OnExecEvent(n"Chr400620_BattleStart");
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_4_007_10Battle with the illusion-showing enemy ended
		if(Tag == n"Chr4006" && GetEvVal(EEventValue::CHR_RIKO) == 7)
		{
			SetEvVal(EEventValue::CHR_RIKO, 8);

			OnExecEvent(n"Chr400710_Adv");
		}
	}
//*****************************************************************************
//	MIA_4_006 Character Quest arc: Know-It-All Girl_Worldview arc"
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_006_10Riko speaks passionately about the Abyss
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer, Unyielding Flower Garden (just inside the entrance)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and under player control up to there
	//	 It is assumed this event occurs when moved there.
	//*************************************************************************
	void Chr400610_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Riko   = Ctrl.SpawnActor(10, "0010Riko", true, 1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C400620_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.Facial("Idle.Surprise_One");
		pause(); pause(); Adv.FadeIn();

		Msg(4006001); // [Riko] This place...

		// C002 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");

		Msg(4006002); // [Riko] This might be the Garden of the Flowers of Fortitude Ozen mentioned...

		// C003 ---------------------------------------------------------------
		Riko.PlayAnim(4, bLoop: false);

		Msg(4006003); // [Riko] Did I finally make it here, all on my own...?

		// C004 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Player), SeqLookAt(Riko, Player));

		Msg(4006004); // [Riko] I first heard of the Garden of the Flowers of Fortitude when the White Whistle Ozen told me about it.

		// C005 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.PlayAnim(15, bLoop: false).LookAt(Riko);
		Adv.Wait(0.5f);
		Player.Facial("Idle.Talk").WaitAnime().Facial("Idle.Normal");

		Riko.PlayAnim(4, bLoop: false);

		Msg(4006005); // [Riko] ...Yeah, that's right. Ozen, who was at Seeker Camp.
		Msg(4006006); // [Riko] Hey, do you know why Cave Raiders' maps are so rough?

		// C007 ---------------------------------------------------------------
		// Protagonist shakes head left and right.
		Adv.MsgClose();
		Player.PlayAnim(5, bLoop: false).WaitAnime();

		// C008 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious
		Riko.StopAnim().PlayAnim(7);

		Msg(4006007); // [Riko] It's to prevent grave-robbing.

		// C009 ---------------------------------------------------------------
		Riko.PlayAnim(0);

		Msg(4006008); // [Riko] So all I wrote was the depth, direction, distance from the shaft, and a rough impression.
		Msg(4006009); // [Riko] The details are usually passed by word of mouth between Cave Raiders.

		Riko.PlayAnim(2);

		Msg(4006010); // [Riko] I know!

		// C012 ---------------------------------------------------------------
		Riko.PlayAnim(0);

		Msg(4006011); // [Riko] This is a good chance, so I'll tell you various things I know about what lies ahead.

		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		Riko.PlayAnim(7);

		Msg(4006012); // [Riko] First...

		// Here, fade to black. The image is to show the following lines during the blackout.

		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In();

		Msg(4006013); // [Information] Riko taught you various information about the Abyss.
		Msg(4006014); // [Information] Few have returned from the Sea of Corpses of the 5th Layer.
		Msg(4006015); // [Information] Also, the 5th Layer is the shortest but the widest layer, with an area dozens of times that of Orth.
		Msg(4006016); // [Information] There is a creepy but very tasty fish called Hamashirama.
		Msg(4006017); // [Information] The Abyss information heard from Riko will surely be useful in cave raiding from here on...

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_RIKO, 6);

		Adv.WarpPlayer(n"EvPlayer_C400610");
		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"EvRiko_C400610"));

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_4_006_20Find Reg in the Unyielding Flower Garden
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer, Unyielding Flower Garden (<- around the middle of the garden)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Reg on this map, this event occurs
	//	 That is the assumption.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(ADV)
	//-------------------------------------------------------------------------
	void Chr400620_C001_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Riko   = Ctrl.SpawnActor(10, "0010Riko", true, 1.f);
		auto Reg    = Ctrl.SpawnActor(20, "0020Reg");
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C400620_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam_C400620_C2");
		Ctrl.CreateSwitcher(3, 10, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(2, Riko);

		// Switcher-only look-at
		auto LookTarget2 = Ctrl.LookAtCamera(2, 1);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Reg.Facial("Idle.Normal_EyeOpen");
		pause(); pause(); Adv.FadeIn();

		//Lip-sync adjustment
		Reg.Human.USoundVowelComponent.MorphOpenSpeed = 0.35f;
		Reg.Human.USoundVowelComponent.MorphCloseSpeed = 0.4f;
		Reg.Human.USoundVowelComponent.MorphOpenWait = 10.f;

		Msg_(4006018);// [Reg] ......
		Msg(4006019); // [Riko] ...Reg! I finally found you! Are you hurt?
		Msg(4006020); // [Riko] Good, you look okay.

		// C004 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Riko.PlayAnim(15).Facial("Idle.Happy");

		//Lip-sync adjustment
		Riko.Human.USoundVowelComponent.MorphOpenSpeed = 0.6f;
		Riko.Human.USoundVowelComponent.MorphCloseSpeed = 0.6f;
		Riko.Human.USoundVowelComponent.MorphOpenWait = 1.f;

		Msg(4006021); // [Riko] I looked all over! I'm really glad!

		// C005 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Happy_EyeOpen");
		Ctrl.ExecSeq(SeqIn(Player, LookTarget2), SeqLookAt(Riko, Player));

		//Lip-sync adjustment
		Riko.Human.USoundVowelComponent.MorphOpenSpeed = 0.5f;
		Riko.Human.USoundVowelComponent.MorphCloseSpeed = 0.5f;
		Riko.Human.USoundVowelComponent.MorphOpenWait = 1.f;

		Msg(4006022); // [Riko] ...Hey, Reg.\n{NAME}I'll introduce.

		// C006 ---------------------------------------------------------------
		Riko.Facial("Idle.Happy");

		Msg(4006023); // [Riko] You were searching for Reg with me the whole time.

		// C007 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Riko.Facial("Idle.Sad").LookAt(LookTarget2);
		Reg.Facial("Idle.Angry");

		Msg_(4006024);// [Reg] ......

		// C008 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg(4006025); // [Riko] Reg? What's wrong?

		// C009 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Riko.NoLook();

		Msg_(4006026);// [Reg] ......

		// C010 ---------------------------------------------------------------

		Adv.PlayBgm(37); // for the sub-eventBGM

		Ctrl.SwitchCamera(2);
		Riko.PlayAnim(13);

		Msg(4006027); // [Riko] Does your stomach hurt or something? You're not saying anything...

		// C011 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Riko.PlayAnim(0).LookAt(LookTarget2);
		Reg.Facial("Idle.Angry2");

		Msg_(4006028);// [Reg] ......

		Smoke.Show();	//black fog

		Msg(4006029); // [Reg] Uuuu!

		// C013 ---------------------------------------------------------------

		Adv.PlayBgm(28); // Daily life 1

		Ctrl.SwitchCamera(2);
		Smoke.Hide();	//black fog
		Riko.PlayAnim(8);

		Msg(4006030); // [Riko] R-Reg...!?

		// C014 ---------------------------------------------------------------
		// short blackout
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C015 ---------------------------------------------------------------
		Player.Hide();
		Riko.SetPos(0.f);
		Ctrl.SwitchCamera(3, false);
		Riko.PlayAnim(0).Facial("Idle.Surprise_One").NoLook();

		// Event background: Lyza's picture
		auto Pic1046 = Ctrl.SpawnPicture(1046, true).Show();
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn(3.f);

		Msg(4006031); // [Riko] N-no way!?\nMom...?
		Msg_(4006032);// [Riko] ......

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Pic1046.Hide();
		Ctrl.SwitchCamera(2, false);

		pause(); pause(); Adv.FadeIn();

		Riko.PlayAnim(8);

		Msg(4006033); // [Riko] Why is Mom here!?!?

		// C015 ---------------------------------------------------------------
		Player.Facial("Idle.Angry");

		Msg(4006034); // [Riko] But didn't you go on your Last Dive?!!?

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C016 ---------------------------------------------------------------
		Player.Show();
		Riko.SetPos(1.f);
		Ctrl.SwitchCamera(3, false);
		Pic1046.Show();
		Player.PlayAnim(0, 0.f).LookAt(Riko, true);
		Riko.PlayAnim(0).LookAt(Player);
		pause(); pause(); Adv.FadeIn();

		Msg(4006035); // [Riko] How did they return this far while still in human form...
		Msg_(4006036);// [Riko] ......
		Msg(4006037); // [Riko] Grrrrrr...

		// C021 ---------------------------------------------------------------
		// short blackout
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1046);

		// C022 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2, false);
		pause(); pause(); Adv.FadeIn();

		Player.PlayAnim(2).Facial("Idle.Angry_Talk");
		Adv.Wait(2.f);
		Player.Facial("Idle.Angry");

		Msg(4006038); // [Riko] Huh!? Whaddya mean...?
		Msg(4006039); // [Riko] You don't see my mother?

		// C024 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(0).PlayAnim(4, bLoop: false).WaitAnime();

		// C025 ---------------------------------------------------------------
		Riko.Facial("Idle.Sad");

		Msg(4006040); // [Riko] Are the ones here your friends...?

		// C026 ---------------------------------------------------------------
		// Protagonist nods again.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C027 ---------------------------------------------------------------
		Riko.Facial("Idle.Surprise_One");

		Msg(4006041); // [Riko] Hold on! That means...

		Adv.MsgClose();
		Player.LookAt(LookTarget2);
		Riko.LookAt(LookTarget2);

		Adv.Wait(1.5f);

		// C028 ---------------------------------------------------------------
		// short blackout

		// C029 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Riko.Facial("Idle.Sad");

		//Lip-sync adjustment
		Reg.Human.USoundVowelComponent.MorphOpenSpeed = 0.02f;
		Reg.Human.USoundVowelComponent.MorphCloseSpeed = 1.f;
		Reg.Human.USoundVowelComponent.MorphOpenWait = 10.f;

		Msg(4006042); // [Reg] Uuu!

		// C030 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg(4006043); // [Riko] What do you mean?!?

		// C031 ---------------------------------------------------------------
		Riko.PlayAnim(2).Facial("Idle.Surprise_One").NoLook();

		Msg(4006044); // [Riko] Hey! Wait a minute...

		// C032 ---------------------------------------------------------------
		Player.LookAt(Riko);
		Riko.Facial("Idle.Angry").LookAt(Player);

		Msg(4006045); // [Riko] If I remember right, a primeval creature that manipulates illusions should be around here...

		// C033 ---------------------------------------------------------------
		Adv.OnEndEvent(true, true);

		// Delete Reg and the black fog for the event
		Adv.DestroyPreloadActor(TalkReg);
		Adv.DestroyPreloadActor(Smoke);
		TalkReg = nullptr;
		Smoke = nullptr;

		// C034~(Play sequence)
		Chr400620_C034_Seq();
	}
	//-------------------------------------------------------------------------
	//	C034~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr400620_C034_Seq()
	{
/*
		Msg(4006046); // [Riko] You guys... I already know what you really are!
		Msg(4006047); // [Riko] ...Hyah!
		Msg(4006048); // [Reg] Eep!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4006046, 4006048);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_4_006_20", 400620);

		// After sequence play Chr400620_BattleStart to
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Chr400620_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		Adv.ReplayGameBgm(9);	// generic battle

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_C4006");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		SetEvVal(EEventValue::CHR_RIKO, 7);

		ShowBossWall(n"BossField_C4006");

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Scenario control: confine to the map
	//*************************************************************************
//*****************************************************************************
//	MIA_4_007 Character Quest arc: Cooking Girl 1
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_007_10Battle with the illusion-showing enemy ended
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer, Unyielding Flower Garden (<- around the middle of the garden)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when the battle with Kudara (wolf) ends.
	//*************************************************************************
	void Chr400710_Adv()
	{
		if(!IsAliveAndIdle()) return;

		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		UnloadEnemiesLevel("_C4006");

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Riko   = Ctrl.SpawnActor(10, "0010Riko", true, 1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C400620_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Player.PlayAnim(2, 0.f).Facial("Idle.Painful");
		Riko.Facial("Idle.Painful");

		pause(); pause(); Adv.FadeIn();

		Riko.PlayAnim(2);

		Msg(4007001); // [Riko] ...Phew! We managed to beat it somehow!

		// C002 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Normal").LookAt(Player);

		// Protagonist laughs
		Adv.MsgClose();
		Player.PlayAnim(0).PlayAnim(4, bLoop: false).Facial("Idle.Happy").LookAt(Riko).WaitAnime().Facial("Idle.Normal");

		// C003 ---------------------------------------------------------------
		Riko.PlayAnim(13).Facial("Idle.Normal").NoLook();

		Msg(4007002); // [Riko] Those guys... maybe they read my memories?

		// C004 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious

		Riko.PlayAnim(0).LookAt(Player);

		Msg(4007003); // [Riko] Otherwise I can't make illusions of Reg and Mom.

		// C005 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C006 ---------------------------------------------------------------
		Riko.PlayAnim(13).Facial("Idle.Sad").NoLook();

		Msg(4007004); // [Riko] But I don't really remember my mom's face. Does that mean I remembered it deep down in my memory...?

		// C007 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Happy_EyeOpen").LookAt(Player);

		Msg(4007005); // [Riko] Maybe that mom's face turns out totally different!

		// C008 ---------------------------------------------------------------
		// Protagonist also laughs

		// C009 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");

		//Lip-sync adjustment
		Riko.Human.USoundVowelComponent.MorphOpenSpeed = 0.75f;
		Riko.Human.USoundVowelComponent.MorphCloseSpeed = 0.75f;
		Riko.Human.USoundVowelComponent.MorphOpenWait = 1.f;

		Msg(4007006); // [Riko] By the way, about Reg, I don't think he's anywhere near here.

		Riko.PlayAnim(2);

		//Lip-sync initial value
		Riko.Human.USoundVowelComponent.MorphOpenSpeed = 0.35f;
		Riko.Human.USoundVowelComponent.MorphCloseSpeed = 0.4f;
		Riko.Human.USoundVowelComponent.MorphOpenWait = 20.f;

		Msg(4007007); // [Riko] If I fight like this, they'll definitely notice and come help me.

		// C011 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Sad");

		Msg(4007008); // [Riko] What do I do... I wonder where Reg is?

		// C012 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");

		Msg(4007009); // [Riko] Maybe they haven't come as far as the inner part of the 4th Layer...

		// C013 ---------------------------------------------------------------
		// Protagonist, a performance like thinking
		Adv.MsgClose();
		Player.PlayAnim(15, bLoop: false).Facial("Idle.Sad_Close").WaitAnime().Facial("Idle.Normal");

		Riko.PlayAnim(2).Facial("Idle.Angry");

		Msg(4007010); // [Riko] Reg won't leave me behind and go to another layer. Of that much, I'm sure.

		Riko.PlayAnim(0).Facial("Idle.Normal");

		Msg(4007011); // [Riko] So from here, we have no choice but to head back toward the Goblets of Giants.

		// C016 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// Settle quest: Adventure with Riko 1
		Adv.QuestClear(82);
		Adv.StopBgm();

		// C017 ---------------------------------------------------------------
		Riko.PlayAnim(18);

		Msg(4007012); // [Riko] Well then, about face...

		// C018 ---------------------------------------------------------------
		// "Guuuuuu!" stomach-growling SE
		Adv.PlaySe(EEventSE::GrowlingStomach);

		Adv.MsgClose();
		Riko.Facial("Idle.Surprise_One");
		Adv.Wait(2.f);

		// C019 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.BitterSmile");

		Msg(4007013); // [Riko] ...Or so I thought, but shall we fill our stomachs!

		// C020 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");

		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Happy").WaitAnime();

		// C021 ---------------------------------------------------------------
		Riko.PlayAnim(1).Facial("Idle.Happy");

		Msg(4007014); // [Riko] Then let's look for ingredients around here and cook a meal!

		// Accept quest: Adventure with Riko 2
		Adv.QuestOrders(86);

		// C022 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_RIKO, 8);

		// Remove Riko from supporters
		Adv.DelEventSupporter();

		Adv.WarpPlayer(n"EvPos_C400711");

		// Update event state
		UpdateEvent();

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_C4007");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		// Player control becomes possible.
		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	Riko conversation
	//
	//	When the ingredients needed to clear the next event have not been gathered,
	//	When you talk to Riko, display the following lines.
	//*************************************************************************
	void Chr400710_TalkRiko()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Riko = Ctrl.SpawnActor(10, "0010Riko");
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C400710_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(4007015); // [Riko] ...With just this, we might still not have enough ingredients.

		// C002 ---------------------------------------------------------------
		Riko.Facial("Idle.Happy");

		Msg(4007016); // [Riko] I'll search a little more, so\n{NAME}too, do your best!

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_4_007_20Riko's home cooking, part 1
	//
	// [Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	// [Location]: Abyss 4th Layer, Unyielding Flower Garden (<- around the middle of the garden)
	// [Time]: day
	// [Weather]: unspecified (sunny)
	//
	//	Note: When you talk to Riko with the required ingredients gathered,
	//	 This event is expected to occur.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Riko conversation
	//-------------------------------------------------------------------------
	void Chr400720_TalkRiko()
	{
		// Ingredients have not been gathered
		if(!Adv.CanClearQuest(86))
		{
			OnExecEvent(n"Chr400710_TalkRiko");
			return;
		}

		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Riko   = Ctrl.SpawnActor( 10, "0010Riko",  true, 1.f);
		auto Tiare  = Ctrl.SpawnActor(380, "0383Tiare");
		Riko.PlayAnimNo = 0;
		Tiare.PlayAnimNo = 2;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C400710_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(2, Tiare);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Riko, true);
		Riko.LookAt(Player).Facial("Idle.Happy");
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();
		Riko.PlayAnim(4, bLoop: false);

		Msg(4007017); // [Riko] ...Yeah! With this many ingredients, I think I can make a delicious meal!

		// C002 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		Riko.StopAnim().PlayAnim(0).Facial("Idle.Normal");

		// SizzleSE
		int Food = 6070; // Memorable Stew
		// CookingSEof play
		PlayCookingSE(Food);
		Adv.Wait(3.f);

		// C003 ---------------------------------------------------------------
		pause(); pause(); Adv.FadeIn(1.f);

		// Food popup
		PrintLog("GetFoodPopup(Food): " + GetFoodPopup(Food));
		auto FoodPopup = Ctrl.SpawnPicture(GetFoodPopup(Food), true).In(true);
		Adv.PlayBgm(108, 1.f); // Cooking rating: average

		// [Information] "{ITEM}is ready!
		auto MsgInfo = MIADatabase::GetEventMessage(9001032);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, Food);
		Adv.Msg(9001032, MsgInfo, LogParam: Food);

		// Recover health with cooking
		RecoveryHealth(Food);

		Adv.PlayBgm(30); // Daily Life 3

		Msg(4007018); // [Riko] Sorry for the wait! Come on, dig in!

		// C004 ---------------------------------------------------------------
		Player.PlayAnim(1).Facial("Idle.Happy");
		Riko.PlayAnim(1).Facial("Idle.Happy");

		Msg(4007019); // [Riko] This is delicious!

		// C005 ---------------------------------------------------------------
		FoodPopup.Out();
		Riko.PlayAnim(0).Facial("Idle.Normal");

		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(0).PlayAnim(4, bLoop: false).WaitAnime();

		// C006 ---------------------------------------------------------------
		// Event background: black fill
		auto Pic1012a = Ctrl.SpawnPicture(1012, true).In().WaitAnime();

		Msg(4007020); // [Information] Riko's home cooking was irredeemably delicious...

		// It would be good if a recipe can be obtained here.
		// -> Not limited to this event, when Riko's cooking is eaten,
		//  Basically, it would be good to obtain a recipe as a reward.

		// Unlock recipe: Memorable Stew
		FlagManReleaseRecipe(Food);

		// [Information] "{ITEM}"'s recipe obtained!
		MsgInfo = MIADatabase::GetEventMessage(9001033);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, Food);
		Adv.Msg(9001033, MsgInfo, LogParam: Food);

		// Settle quest: Adventure with Riko 2
		Adv.QuestClear(86);

		// C007 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1012a);
		Player.Facial("Idle.Happy");
		Riko.Facial("Idle.Happy");
		Adv.TimeElapsed();
		Riko.PlayAnim(1);

		Msg(4007021); // [Riko] Thanks for the meal! I'm sooo full!

		// C008 ---------------------------------------------------------------
		Riko.PlayAnim(0);

		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Normal").WaitAnime();

		// C009 ---------------------------------------------------------------
		Adv.StopBgm();
		Riko.PlayAnim(13).Facial("Idle.Normal").NoLook();

		Msg(4007022); // [Riko] Come to think of it, I never got to ask, but...

		// C010 ---------------------------------------------------------------
		Riko.PlayAnim(0).LookAt(Player);

		Msg(4007023); // [Riko] Why do you have your friend's Red Whistle?

		// C011 ---------------------------------------------------------------
		// Protagonist, here, a performance of gesturing while talking to Riko.
		Adv.MsgClose();
		Player.PlayAnim(10, bLoop: false).Facial("Idle.Talk");
		Adv.Wait(3.f);

		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut();

		// C012 ---------------------------------------------------------------
		// MIA_2_007_30Flashback of "Attacked by a dangerous primeval creature"
		Ctrl.SwitchCamera(2, false);

		// Set to daytime
		int AbyssTime = GetAbyssTime();
		Adv.SetAbyssTimeAndReset(11, 0);
		Ctrl.SetLightColorToAllActor(FLinearColor(0.9f, 0.6f, 0.3f, 1.f));


		// Event background: black fill
		auto Pic1072 = Ctrl.SpawnPicture(1072).Show();
		Adv.Wait(1.f);
		Adv.PlayBgm(32); // Mysterious

		Tiare.Facial("Idle.Painful");
		pause(); pause(); Adv.FadeIn();

		Msg(2007058); // [Tiare] I'll go on ahead. If you keep aiming to become a White Whistle...

		Tiare.PlayAnim(0).Facial("Idle.Normal");

		Msg(2007059); // [Tiare] We might meet again. That's all I'm looking forward to...
		Msg(2007060); // [Tiare] Goodbye,{NAME}.

		// C015 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1072);

		// Restore the time
		Adv.SetAbyssTimeAndReset(AbyssTime / 100, AbyssTime % 10);

		// C016 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.StopAnim(0.f).PlayAnim(14, 0.f).Facial("Idle.Sad").NoLook(true);
		Riko.Facial("Idle.Sad");
		Adv.ResumeEnvSound();
		pause(); pause(); Adv.FadeIn();

		Msg(4007024); // [Riko] ...So that's what happened.

		// C017 ---------------------------------------------------------------
		Player.PlayAnim(0).LookAt(Riko);
		Riko.Facial("Idle.Normal");

		Msg(4007025); // [Riko] Were you and Tiare close?

		// C018 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Normal").WaitAnime();

		// C019 ---------------------------------------------------------------
		Riko.PlayAnim(13).NoLook();

		Msg(4007026); // [Riko] Close friends who promised to aim for White Whistle together...

		// C020 ---------------------------------------------------------------
		Riko.PlayAnim(0).LookAt(Player);

		Msg(4007027); // [Riko] That means you're besties.

		// C021 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C022 ---------------------------------------------------------------
		Riko.PlayAnim(1).PlayAnim(4, bLoop: false);

		Msg(4007028); // [Riko] That's a great relationship. I've always aimed to be a White Whistle, but I never had a partner like that.

		// C023 ---------------------------------------------------------------
		Riko.StopAnim().PlayAnim(15).Facial("Idle.Happy");

		Msg(4007029); // [Riko] My goal was always to be like my mother.

		// C024 ---------------------------------------------------------------
		Riko.PlayAnim(0).PlayAnim(4, bLoop: false);

		Msg(4007030); // [Riko] I'm cheering too, so you can meet Tiare soon!

		// C025 ---------------------------------------------------------------
		// Protagonist nods with a smile
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Happy").WaitAnime();

		// C026 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Riko.StopAnim().Facial("Idle.Normal");

		Msg(4007031); // [Riko] ...Well then, let's get going soon.
		Msg(4007032); // [Riko] I have to look for Reg while heading back toward the Goblets of Giants!

		// Accept quest: Adventure with Riko 3
		Adv.QuestOrders(87);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_RIKO, 9);

		// Delete Riko for the event
		Adv.DestroyPreloadActor(TalkRiko);
		TalkRiko = nullptr;

		// Add Riko as a supporter
		Adv.AddEventSupporter(1);

		Adv.WarpPlayer(n"EvPos_C400711");

		// Update event state
		UpdateEvent();

		// Player control becomes possible.
		Adv.OnSaveAndEndEvent();
	}

}; // class DeepEvent37
