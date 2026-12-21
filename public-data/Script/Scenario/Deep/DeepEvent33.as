//*****************************************************************************
//	Map33 4th Layer / Giant Vine Bridge
//
//	MIA_3_004 Side Quest arc Relic Collector: Part 4
//	MIA_4_004 Character Quest arc: Know-It-All Girl_Relic arc
//	MIA_4_005 Character Quest arc: Know-It-All Girl_Primeval creatures arc
//	MIA_4_008 Character Quest arc: Cooking Girl 2
//	MIA_4_014 Character quest arc: Reg 4
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;

class DeepEvent33 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_3_004_20Find Detchuanga's escort
	private		UASPreloadActor		TalkCaveRaider;	// Hired Cave Raider
	// MIA_4_004_10Riko speaks passionately about Relics
	private		UASPreloadActor		LightBall;		// Sun Sphere(4th Layer)
	// MIA_4_014_10"Attacked by a dangerous primeval creature"
	private		int					KillCount = 0;	// Number of enemies defeated
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// MIA_3_004_20Find Detchuanga's escort
		if(Sub3004_IsActive(1))
		{
			TalkCaveRaider = Adv.PreloadTalkActor("0420HiredCaveRaider", "Ev", n"EvPos_S300420");
		}
		// MIA_4_005_10Riko talks passionately about primeval creatures
		// MIA_4_004_10Riko speaks passionately about Relics
		if(Chr4001_IsActive(3) || Chr4001_IsActive(4))
		{
			LightBall = Adv.PreloadTalkItem("LightBall", n"EvPos_C400410");
		}

		// Add enemy sublevel loading
		LoadEnemiesLevel("_HD");
		// Sublevel loading
		Adv.LoadSubLevels(SubLevelList);
	}
	//*************************************************************************
	//	Update event state
	//*************************************************************************
	void UpdateEvent() override
	{
		//---------------------------------------------------------------------
		//	Setup character for conversation
		//---------------------------------------------------------------------
		// MIA_3_004_20Find Detchuanga's escort
		if(Sub3004_IsActive(1)) Sub300420_TalkSetup();
		// MIA_4_005_10Riko talks passionately about primeval creatures
		// MIA_4_004_10Riko speaks passionately about Relics
		if(LightBall != nullptr) LightBall.Show();

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// MIA_3_004_20Find Detchuanga's escort
		if(Sub3004_IsActive(1)) EnableCollisionFromFindTag(n"EvOverlap_S300420", true, EMIACautionEnum::Main);

		// MIA_4_005_10Riko talks passionately about primeval creatures
			 if(Chr4001_IsActive( 3)) EnableCollisionFromFindTag(n"EvOverlap_C400510", true, EMIACautionEnum::Sub);
		// MIA_4_004_10Riko speaks passionately about Relics
		else if(Chr4001_IsActive( 4)) EnableCollisionFromFindTag(n"EvOverlap_C400410", true, EMIACautionEnum::Sub);
		// MIA_4_006_10Riko speaks passionately about the Abyss
		else if(Chr4001_IsActive( 5)) EnableCollisionFromFindTag(n"EvOverlap_H000037", true, EMIACautionEnum::Sub);
		// MIA_4_008_10Riko's home cooking 2
		else if(Chr4001_IsActive( 9)) EnableCollisionFromFindTag(n"EvOverlap_C400810", true, EMIACautionEnum::Sub);
		// MIA_4_009_10Riko's home cooking, part 3
		else if(Chr4001_IsActive(10)) EnableCollisionFromFindTag(n"EvOverlap_H000030", true, EMIACautionEnum::Sub);

		// MIA_4_014_10"Attacked by a dangerous primeval creature"
			 if(Chr4011_IsActive(3)) EnableCollisionFromFindTag(n"EvOverlap_C401410", true, EMIACautionEnum::Sub);
		// MIA_4_015_10"Rescue Riko from a primeval creature"
		else if(Chr4011_IsActive(5)) EnableCollisionFromFindTag(n"EvOverlap_H000030", true, EMIACautionEnum::Sub);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_3_004_20Find Detchuanga's escort
			 if(CallEvNo == 300420 && Sub3004_IsActive(1)) OnExecEvent(n"Sub300420_TalkDechu");
		// MIA_4_005_10Riko talks passionately about primeval creatures
		else if(CallEvNo == 400510 && Chr4001_IsActive(3)) OnExecEvent(n"Chr400510_C001_Seq");
		// MIA_4_004_10Riko speaks passionately about Relics
		else if(CallEvNo == 400410 && Chr4001_IsActive(4)) OnExecEvent(n"Chr400410_Adv");
		// MIA_4_008_10Riko's home cooking 2
		else if(CallEvNo == 400810 && Chr4001_IsActive(9)) OnExecEvent(n"Chr400810_Adv");

		// MIA_4_014_10"Attacked by a dangerous primeval creature"
		if(CallEvNo == 401410 && Chr4011_IsActive(3)) OnExecEvent(n"Chr401410_C001_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		if(false
			// ---- Riko
			// MIA_4_005_10Riko talks passionately about primeval creatures
			|| Chr4001_IsActive(3)
			// MIA_4_004_10Riko speaks passionately about Relics
			|| Chr4001_IsActive(4)
			// MIA_4_006_10Riko speaks passionately about the Abyss
			|| (Chr4001_IsActive(5) && MapNo != 3700)
			// MIA_4_008_10Riko's home cooking 2
			|| Chr4001_IsActive(9)
			// MIA_4_009_10Riko's home cooking, part 3
			|| (Chr4001_IsActive(10) && MapNo != 3000)
			// ---- Reg
			// MIA_4_014_10"Attacked by a dangerous primeval creature"
			|| Chr4011_IsActive(3)
			// MIA_4_015_10"Rescue Riko from a primeval creature"
			|| (Chr4011_IsActive(5) && MapNo != 3000)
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
		// MIA_4_005_10Riko talks passionately about primeval creatures
			 if(SeqNo == 400510) OnExecEvent(n"Chr400510_C002_Adv");
		// MIA_4_014_10"Attacked by a dangerous primeval creature"
		else if(SeqNo == 401410) OnExecEvent(n"Chr401410_C005_Adv");
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_4_014_10"Attacked by a dangerous primeval creature"
		if(Tag == n"Chr401410")
		{
			++ KillCount;
			if(KillCount >= 5) OnExecEvent(n"Chr401420_Adv");
		}
	}
//*****************************************************************************
//	MIA_3_004 Side Quest arc Relic Collector: Part 4
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_004_20Find Detchuanga's escort
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer - *Undecided*
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Display the hired Cave Raider in a fallen state on this map, and
	//	 It is assumed this event occurs when you examine it.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Setup character for conversation
	//-------------------------------------------------------------------------
	void Sub300420_TalkSetup()
	{
		// Hired Cave Raider is collapsed
		TalkCaveRaider.Show().Facial("Idle.Sleep").PlayAnim(6, 0.f);
	}
	//-------------------------------------------------------------------------
	//	Detchuanga conversation
	//-------------------------------------------------------------------------
	void Sub300420_TalkDechu()
	{
		auto Ctrl = Adv.OnBeginEvent();

		TalkCaveRaider.bSkipHide = true;

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Raider = Ctrl.SpawnActor(420, "0420HiredCaveRaider", true, 1.f);
		Raider.PlayAnimNo = 6;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
//		Ctrl.CreateSwitcher(1, 1, n"EvCam_S300420_C1");
		Ctrl.CreateSwitcher(1, 11, n"EvCam_S300420_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam_S300420_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Raider);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.PlayAnim(2, 0.f).Facial("Idle.Sad").LookAt(Raider, true);
		Raider.Facial("Idle.Painful");
		pause(); pause(); Adv.FadeIn();

		Raider.PlayAnim(8, 0.5f, false);
		Adv.Wait(2.f);
		Raider.LookAt(Player).WaitAnime().PlayAnim(9, 0.f);

		Msg(3004016); // [Hired Cave Raider] Ugh...

		Raider.Facial("Idle.Normal");

		Msg(3004017); // [Hired Cave Raider] You're... Mr. Detchuanga's... acquaintance...

		Raider.Facial("Idle.Painful");

		Msg(3004018); // [Hired Cave Raider] ...Guh...!
		Msg(3004019); // [Hired Cave Raider] A primeval creature attacked me... I tried to protect the client on the spot... but look at me now...
		Msg(3004020); // [Hired Cave Raider] Detchuanga... should be... nearby...
		Msg(3004021); // [Hired Cave Raider] Please... you...

		Adv.MsgClose();
		Player.Facial("Idle.Surprise_One");
		Raider.PlayAnim(6);
		Adv.Wait(0.5f);
		
		// Splash fall
		Adv.PlaySe(EEventSE::BodyFall_Water2);
		Adv.Wait(2.f);

		Msg(3004022); // [Information] Leaving those words, the hired Cave Raider breathed their last.

		Player.PlayAnim(0);
		Player.PlayAnim(11, bLoop: false).Facial("Idle.Angry").NoLook();

		Msg(3004023); // [Information] Having received his final request,\n{NAME}searched the area.

		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		Player.StopAnim(0.f).Facial("Idle.Sad").NoLook(true);
		Adv.Wait(2.f);

		// C009 ---------------------------------------------------------------
		Player.SetPos(0.f);
		Ctrl.BindSwitcher(2, Player);
		Ctrl.SwitchCamera(2, false);

		pause(); pause(); Adv.FadeIn(1.f);

		Msg(3004024); // [Information] However, Detchuanga was nowhere to be found...

		// Settle quest: 4th Layer Survey
		Adv.QuestClear(49);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Delete the Hired Cave Raider
		Adv.DestroyPreloadActor(TalkCaveRaider);
		TalkCaveRaider = nullptr;

		// Relic Collector: Part 4 cleared
		EvCleared(EEventValue::SUB_RELIC_COLLECTOR_4);

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_004 Character Quest arc: Know-It-All Girl_Relic arc
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_004_10Riko speaks passionately about Relics
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer - *Undecided*
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Some excavation point has a destination display, and under player control
	//	 when excavation is performed, this event is assumed to occur.
	//*************************************************************************
	void Chr400410_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Sun Sphere(4th Layer)Delete
		Adv.DestroyPreloadActor(LightBall);
		LightBall = nullptr;

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Riko   = Ctrl.SpawnActor(10, "0010Riko", true, 1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C400410_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Player.LookAt(Riko, true);

		pause(); pause(); Adv.FadeIn();

		// Popup: common Relic
		auto Pic2020 = Ctrl.SpawnPicture(2020, true).In();
		Riko.PlayAnim(9).Facial("Idle.Sad");

		Msg(4004001); // [Riko] Muuu! This again...

		// C002 ---------------------------------------------------------------
		Pic2020.Out();
		Riko.PlayAnim(0).LookAt(Player);

		Msg(4004002); // [Riko] Really amazing Relics are hard to find, aren't they.

		// C003 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");

		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C004 ---------------------------------------------------------------
		Riko.PlayAnim(7);

		//Lip-sync adjustment
		Riko.Human.USoundVowelComponent.MorphOpenSpeed = 0.6f;
		Riko.Human.USoundVowelComponent.MorphCloseSpeed = 0.3f;
		Riko.Human.USoundVowelComponent.MorphOpenWait = 0.1f;

		Msg(4004003); // [Riko] Out of all the Relics I've helped myself to, I'll never forget that one.

		// C005 ---------------------------------------------------------------
		// Popup: Star Compass
		auto Pic2021 = Ctrl.SpawnPicture(2021, true).In();

		Adv.PlayBgm(30); // Daily Life 3
		Riko.PlayAnim(0).Facial("Idle.SmugFace");

		Msg(4004004); // [Riko] ...A mysterious compass that always points to the edge of the skyline.

		// C006 ---------------------------------------------------------------
		Riko.PlayAnim(6).Facial("Idle.Normal").NoLook();

		Msg(4004005); // [Riko] The Star Compass.

		// C007 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.SmugFace").LookAt(Player);

		Msg(4004006); // [Riko] I finally revealed its hidden truth!

		int sel = Choice(
			// [Choice 1] Points to the edge of the skyline?
			4004007,
			// [Choice 2] Reveals the truth?
			4004008
		);

		// C008 ---------------------------------------------------------------
		// [Choice 1] Points to the edge of the skyline?
		if(sel == 0)
		{
			Riko.PlayAnim(4, bLoop: false).Facial("Idle.Normal");

			Msg(4004009); // [Riko] Yeah. The Star Compass's needle was thought to always point to the end of the sky, but...

			// C009 -----------------------------------------------------------
			Riko.StopAnim().PlayAnim(7);

			Msg(4004010); // [Riko] In fact it was the exact opposite. It pointed to the bottom of this planet... the end of the Abyss!
		}
		// C010 ---------------------------------------------------------------
		// [Choice 2] Reveals the truth?
		else
		{
			Riko.PlayAnim(0).Facial("Idle.Normal");

			Msg(4004011); // [Riko] The first truth was "a tool that accurately measures a slope's angle," but that doesn't have enough romance, right?

			// C011 -----------------------------------------------------------
			Riko.Facial("Idle.Happy");

			//Lip-sync adjustment
			Riko.Human.USoundVowelComponent.MorphOpenSpeed = 0.7f;
			Riko.Human.USoundVowelComponent.MorphCloseSpeed = 0.5f;
			Riko.Human.USoundVowelComponent.MorphOpenWait = 0.1f;

			Msg(4004012); // [Riko] So I decided the Star Compass's needle was pointing to the bottom of this planet... the ends of the Abyss!
		}

		// C012 ---------------------------------------------------------------
		Pic2021.Out();
		Riko.Facial("Idle.Normal");

		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C013 ---------------------------------------------------------------
		Riko.PlayAnim(3).Facial("Idle.Painful").NoLook();

		//Lip-sync initial value
		Riko.Human.USoundVowelComponent.MorphOpenSpeed = 0.35f;
		Riko.Human.USoundVowelComponent.MorphCloseSpeed = 0.4f;
		Riko.Human.USoundVowelComponent.MorphOpenWait = 20.f;

		Msg(4004013); // [Riko] ...Well, I dropped it at the brink of the Abyss in the 1st Layer, so I don't have it anymore.

		// C014 ---------------------------------------------------------------
		Riko.PlayAnim(1).Facial("Idle.SmugFace").LookAt(Player);

		//Lip-sync adjustment
		Riko.Human.USoundVowelComponent.MorphOpenSpeed = 0.6f;
		Riko.Human.USoundVowelComponent.MorphCloseSpeed = 0.3f;
		Riko.Human.USoundVowelComponent.MorphOpenWait = 0.1f;

		Msg(4004014); // [Riko] That's right! Speaking of Relics, do you know this other story too?

		// C015 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Normal");

		Msg(4004015); // [Riko] Sun Spheres found in the 1st Layer and those found near Seeker Camp have different shapes.
		Msg(4004016); // [Riko] I hear that the deeper a Relic is, the more often it has a complex shape.

		// C017 ---------------------------------------------------------------
		// Popup: Scaled Umbrella
		auto Pic2022 = Ctrl.SpawnPicture(2022, true).In();

		Riko.PlayAnim(1).Facial("Idle.Happy");

		Msg(4004017); // [Riko] And then, and then! There's also something I made called the Scaled Umbrella!

		// C018 ---------------------------------------------------------------
		Riko.PlayAnim(0);

		Msg(4004018); // [Riko] Please prepare a board of Grade 3 Relic Charcoal Sand baked hard with a sizzle.

		// C019 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");

		Msg(4004019); // [Riko] Those are sewn onto the umbrella, stitch-stitch-stitch.
		Msg(4004020); // [Riko] You can use it as an amazing, easy-to-carry shield that takes advantage of Charcoal Sand's light and sturdy properties.

		Pic2022.Out();

		Msg(4004021); // [Riko] ...But it was judged a Grade-4 Relic. That means the grade dropped because of my modifications.

		// C021 ---------------------------------------------------------------
		// Protagonist bitter smile
		Player.Facial("Idle.BitterSmile");

		// C022 ---------------------------------------------------------------
		Riko.PlayAnim(7).Facial("Idle.SmugFace_Close").NoLook();

		Msg(4004022); // [Riko] Aside from that, speaking of stories about Relics...

		// C023 ---------------------------------------------------------------
		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In();

		Msg(4004023); // [Information] Riko's trivia knowledge continues on and on...

		SetEvVal(EEventValue::CHR_RIKO, 5);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_005 Character Quest arc: Know-It-All Girl_Primeval creatures arc
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_005_10Riko talks passionately about primeval creatures
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer - *Undecided*
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and under player control up to there
	//	 It is assumed this event occurs when moved there.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr400510_C001_Seq()
	{
		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_4_005_10", 400510);

		// After sequence play Chr400510_C002_Adv to
	}
	//-------------------------------------------------------------------------
	//	C002~(ADV)
	//-------------------------------------------------------------------------
	void Chr400510_C002_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Riko   = Ctrl.SpawnActor(10, "0010Riko", true, 1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C400510_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);

		// C002 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Player.PlayAnim(2, 0.f).Facial("Idle.Surprise_One");
		Riko.Facial("Idle.Surprise_One");

		Adv.PlayBgm(31); // Heroic
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(0.5f);

		Player.LookAt(Riko);
		Riko.PlayAnim(2).LookAt(Player);

		Msg(4005001); // [Riko] I've never seen one of those at this layer.

		// C003 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(0).PlayAnim(4, bLoop: false).Facial("Idle.Normal").WaitAnime();

		// C004 ---------------------------------------------------------------
		Riko.PlayAnim(13).Facial("Idle.Normal").NoLook();

		Msg(4005002); // [Riko] Could it have wandered here from another layer?

		// C005 ---------------------------------------------------------------
		Riko.PlayAnim(2).Facial("Idle.BitterSmile").LookAt(Player);

		Msg(4005003); // [Riko] Come to think of it, I ran into a Crimson Splitjaw on the 1st Layer before too!

		// C006 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.PlayAnim(6,0.3f).Facial("Idle.Surprise_One");
		Adv.Wait(0.5f);
		Player.PlayAnim(0,0.5f);

		Riko.PlayAnim(0).Facial("Idle.Normal");

		Msg(4005004); // [Riko] Normally it nests in the 3rd Layer, but it was in the 1st Layer!

		// C007 ---------------------------------------------------------------
		Riko.PlayAnim(1);

		Msg(4005005); // [Riko] I almost died, but Reg saved me then!

		// C008 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Riko.PlayAnim(0).NoLook();

		Msg(4005006); // [Riko] Then I have to hurry and take notes on that primeval creature from just now...

		// C009 ---------------------------------------------------------------
		// If possible, a performance of Riko writing something in the notebook at hand.
		// The notebook item model exists, so please actually hold it in hand.
		// The notebook item model exists, so please actually hold it in hand.

		Riko.PlayAnim(24,0.5f);

		Msg(4005007); // [Riko] Hm? What's this?

		// C010 ---------------------------------------------------------------
		Riko.LookAt(Player, false);

		Msg(4005008); // [Riko] It's my cave raiding notebook. It records what I've researched and seen and heard so far.
		Msg(4005009); // [Riko] This notebook is the second one. I lost the first right when I entered the 2nd Layer of the Abyss.

		// C012 ---------------------------------------------------------------
		Riko.PlayAnim(3).Facial("Idle.Painful").NoLook();

		Msg(4005010); // [Riko] If that first notebook were found by someone later, I'd be in huge trouble.

		// C013 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Normal").LookAt(Player);

		Msg(4005011); // [Riko] I mean, only things up to around the 2nd Layer were written.
		Msg(4005012); // [Riko] Which means... my legend wouldn't reach far and wide!

		// C014 ---------------------------------------------------------------
		Player.Facial("Idle.BitterSmile");

		// C015 ---------------------------------------------------------------
		Riko.PlayAnim(7).Facial("Idle.SmugFace").NoLook();

		Msg(4005013); // [Riko] "Amazing! Riko really reached the very bottom!" ...or something!
		Msg(4005014); // [Riko] And stuff like, "To think the Star Compass really pointed to the bottom of the Abyss...!" too.

		// C017 ---------------------------------------------------------------
		// Protagonist, laugh? Or a thinking pose?

		// C018 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Riko.PlayAnim(1).Facial("Idle.Normal").LookAt(Player);

		Msg(4005015); // [Riko] In the first notebook, I at least wanted to add the Incinerator to the complete manual of Reg's functions...

		// C019 ---------------------------------------------------------------
		Riko.PlayAnim(2).Facial("Idle.Sad");

		Msg(4005016); // [Riko] That's my sole regret about it...

		// C020 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Normal");

		Msg(4005017); // [Riko] So the first thing I recorded in the newly made second cave raiding notebook was, of course, a complete manual of Reg's functions.
		Msg(4005018); // [Riko] I tried hard to remember, and wrote down as much as I could.

		// C022 ---------------------------------------------------------------
		Riko.Facial("Idle.Happy");

		Msg(4005019); // [Riko] Like that something raw-looking was stuck on him, and all that kind of stuff too.

		// C023 ---------------------------------------------------------------
		// Protagonist laughs, or something? Or an exasperated performance?

		// C024 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");

		Msg(4005020); // [Riko] Oh, that reminds me, it was in a cave raiding record my mom wrote!

		// C025 ---------------------------------------------------------------
		Player.Facial("Idle.BitterSmile");
		Riko.PlayAnim(7).Facial("Idle.SmugFace");

		Msg(4005021); // [Riko] On the 5th Layer below, there's a scorpion called a Stingerhead...

		// C026 ---------------------------------------------------------------
		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In();

		Msg(4005022); // [Information] Riko's trivia knowledge continues on and on...

		SetEvVal(EEventValue::CHR_RIKO, 4);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_008 Character Quest arc: Cooking Girl 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_008_10Riko's home cooking 2
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer, *Undecided* (a place returned to about the midpoint)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 It is assumed this event occurs when the player moves there under player control.
	//*************************************************************************
	void Chr400810_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Riko   = Ctrl.SpawnActor(10, "0010Riko", true, 1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C400810_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Player.LookAt(Riko, true);
		Riko.LookAt(Player).Facial("Idle.Angry");
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Riko.PlayAnim(2);

		Msg(4008001); // [Riko] Now then...

		// C002 ---------------------------------------------------------------
		// Popup: thing
		auto Pic2027 = Ctrl.SpawnPicture(2056, true).In(true);

		Riko.PlayAnim(1).Facial("Idle.Normal");

		Msg(4008002); // [Riko] I just happened to find this.

		// C003 ---------------------------------------------------------------
		Pic2027.Out();
		Adv.PlayBgm(30); // Daily Life 3
		Riko.PlayAnim(0).Facial("Idle.Surprise_One");

		Msg(4008003); // [Riko] Oh, wow!

		// C004 ---------------------------------------------------------------
		Riko.PlayAnim(7).Facial("Idle.Happy");

		Msg(4008004); // [Riko] This one has no poison, and I have information that it can be eaten!

		// C005 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Normal");

		// Protagonist, surprised
		Adv.MsgClose();
		Player.PlayAnim(15).Facial("Idle.Sad").WaitAnime();

		// C006 ---------------------------------------------------------------
//		Player.Facial("Idle.Painful");
		Riko.PlayAnim(1).Facial("Idle.Happy");
		
		Msg(4008005); // [Riko] Well then, let's cook right away!

		// C007 ---------------------------------------------------------------
		// Protagonist shakes head left and right
		Adv.MsgClose();
//		Player.PlayAnim(20, bLoop: false);
		Adv.Wait(0.3f);

		// C008 ---------------------------------------------------------------
		Adv.BlackFadeOut(1.f);

		Player.PlayAnim(0).Facial("Idle.Normal");
		Riko.PlayAnim(0).Facial("Idle.Normal");

		int Food = 6613; // Rare fish sashimi
		// CookingSEof play
		PlayCookingSE(Food);
		Adv.Wait(2.f);

		// C009 ---------------------------------------------------------------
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

		Msg(4008006); // [Riko] This texture...!

		// C010 ---------------------------------------------------------------
		Riko.PlayAnim(1).Facial("Idle.Happy");

		Msg(4008007); // [Riko] The soft parts are slimy, and that's interesting...

		// C011 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");

		// Protagonist smiles.
		Player.Facial("Idle.Happy_EyeOpen");

		// C012 ---------------------------------------------------------------
		Riko.Facial("Idle.Happy");

		Msg(4008008); // [Riko] You really can't judge taste by looks!

		// C013 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Normal");

		// Protagonist nods.
		Adv.MsgClose();
		FoodPopup.Out();
		Player.PlayAnim(0).PlayAnim(4, bLoop: false).Facial("Idle.Happy").WaitAnime();

		// C014 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).Show();
		pause(); pause(); Adv.FadeIn();

		Msg(4008009); // [Information] Riko's home cooking was irredeemably delicious...

		// It would be good if a recipe can be obtained here.
		// -> Not limited to this event, when Riko's cooking is eaten,
		//  Basically, it would be good to obtain a recipe as a reward.

		// Unlock recipe: Rare fish sashimi
		FlagManReleaseRecipe(Food);

		// [Information] "{ITEM}"'s recipe obtained!
		MsgInfo = MIADatabase::GetEventMessage(9001033);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, Food);
		Adv.Msg(9001033, MsgInfo, LogParam: Food);

		// C015 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1012);
		Player.PlayAnim(0, 0.f).Facial("Idle.Normal");
		Adv.TimeElapsed();

		Msg(4008010); // [Riko] ...Huh! So you've met Uncle Habo that many times in the Abyss.

		// C016 ---------------------------------------------------------------
		Riko.PlayAnim(1).Facial("Idle.Happy_EyeOpen");

		Msg(4008011); // [Riko] I'm kinda jealous.

		// C017 ---------------------------------------------------------------
		Riko.PlayAnim(0);

		Msg(4008012); // [Riko] I've hardly ever seen Habo in action in the Abyss.

		// C018 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");

		Msg(4008013); // [Riko] In Orth, I was looked after in all sorts of ways. By Uncle Habo.
		Msg(4008014); // [Riko] Also, Auntie... um, do you know Laffi? Uncle Habo's wife.

		// C020 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C021 ---------------------------------------------------------------
		Riko.Facial("Idle.Happy");

		Msg(4008015); // [Riko] Auntie was really good to me too.

		// C022 ---------------------------------------------------------------
		Riko.PlayAnim(1).Facial("Idle.Happy_EyeOpen");

		Msg(4008016); // [Riko] Every time I made a delivery, Habo would let me peek through his telescope.

		// C023 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");

		Msg(4008017); // [Riko] Auntie said something like, "If you leave it neglected, the room gets lonely too."

		// C024 ---------------------------------------------------------------
		Riko.PlayAnim(15).Facial("Idle.Happy");

		Msg(4008018); // [Riko] Auntie... I hope she's all right.

		// C025 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Normal");

		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C026 ---------------------------------------------------------------
		Msg(4008019); // [Riko] I see... Auntie was always so full of energy.
		Msg(4008020); // [Riko] Oh, that's right. And Auntie is really good at cooking, too.

		// C028 ---------------------------------------------------------------
		Riko.Facial("Idle.Happy");

		Msg(4008021); // [Riko] Those mustard steamed buns were delicious.

		// C029 ---------------------------------------------------------------
		Riko.Facial("Idle.Happy_EyeOpen");

		Msg(4008022); // [Riko]{NAME}have you tried them?

		int sel = Choice(
			// [Choice 1] ...Never tried them before.
			4008023,
			// [Choice 2] Yeah! It's delicious!
			4008024
		);

		// C030 ---------------------------------------------------------------
		// [Choice 1] ...Never tried them before.
		if(sel == 0)
		{
			Adv.MsgClose();
			Player.PlayAnim(5, bLoop: false).WaitAnime();

			Riko.Facial("Idle.Surprise_One");

			Msg(4008025); // [Riko] Ehhh! Is that so!?!?

			// C031 -----------------------------------------------------------
			Riko.PlayAnim(7).Facial("Idle.Angry");

			Msg(4008026); // [Riko] You're missing out on life. Absolutely.

			// C032 -----------------------------------------------------------
			Riko.PlayAnim(0).PlayAnim(4, bLoop: false).Facial("Idle.Happy");

			Msg(4008027); // [Riko] When you get back to Orth, have them feed you!

			// C033 -----------------------------------------------------------
			// Here, the protagonist's character nods
			Adv.MsgClose();
			Player.PlayAnim(4, bLoop: false).WaitAnime();
		}
		// C034 ---------------------------------------------------------------
		// [Choice 2] Yeah! It's delicious!
		else
		{
			Adv.MsgClose();
			Player.PlayAnim(4, bLoop: false).WaitAnime();

			Riko.Facial("Idle.Happy_EyeOpen");

			Msg(4008028); // [Riko] I know, right?

			Riko.Facial("Idle.Happy");

			Msg(4008029); // [Riko] Ahh, now I want to eat some. Auntie's mustard steamed buns!
		}

		// C036 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Riko.PlayAnim(7).Facial("Idle.Happy_EyeOpen");

		Msg(4008030); // [Riko] I'll have you know, my cooking master is Auntie.

		// C037 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Normal");

		Msg(4008031); // [Riko] Well, I watched a lot more than I was taught, though.
		Msg(4008032); // [Riko] So, after I get back, I'll practice it in the orphanage kitchen.

		// C039 ---------------------------------------------------------------
		Riko.PlayAnim(9).Facial("Idle.BitterSmile").NoLook();

		Msg(4008033); // [Riko] Once in a while smoke would billow out and cause a small fire scare, though.

		// C040 ---------------------------------------------------------------
		Riko.PlayAnim(7).Facial("Idle.Normal").LookAt(Player);

		Msg(4008034); // [Riko] Taking on a challenge is basic for a Cave Raider.\n{NAME}too, don't be afraid of failure.

		SetEvVal(EEventValue::CHR_RIKO, 10);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_014 Character quest arc: Reg 4
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_014_10"Attacked by a dangerous primeval creature"
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer - *Undecided*
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 It is assumed this event occurs when the player moves there under player control.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr401410_C001_Seq()
	{
/*
		Msg(4014001); // [Reg] ...!
		Msg(4014002); // [Reg] Shoot...! When did we get surrounded?!?
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4014001, 4014002);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_4_014_10", 401410);

		// After sequence play Chr401410_C005_Adv to
	}
	//-------------------------------------------------------------------------
	//	C005~(ADV)
	//-------------------------------------------------------------------------
	void Chr401410_C005_Adv()
	{
		Adv.PlayBgm(37, 0.3f);	//Music playing in the sequence(Lowered volume)
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Reg    = Ctrl.SpawnActor(20, "0020Reg");
		auto Ozen   = Ctrl.SpawnActor(40, "0041Ozen", true, 1.f, false);
		Ozen.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C401410_C1");
		Ctrl.CreateSwitcher(2, 15, n"EvPos99");
		Ctrl.CreateSwitcher(3, 10, n"EvCam_C401410_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(2, Ozen);
		Ctrl.BindSwitcher(3, Player);

		// C005 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Reg.Facial("Idle.Angry");
		pause(); pause(); Adv.FadeIn();

		Msg(4014003); // [Reg] This is a bad situation, but... I have a way to take them all down at once.

		// C007 ---------------------------------------------------------------
		Reg.PlayAnim(2);

		Msg(4014004); // [Reg] However, if I use it...

		// C008 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut();

		// C009 ---------------------------------------------------------------
		Reg.SetPos(-1.f);
		Ctrl.BindSwitcher(2, Reg);
		Ctrl.SwitchCamera(2, false);

		// Set to daytime
		int AbyssTime = GetAbyssTime();
		Adv.SetAbyssTimeAndReset(11, 0);

		// Event background: Seeker Camp, guest room
		auto Pic1075 = Ctrl.SpawnPicture(1075).Show();
		Ctrl.SetLightColorToAllActor(FLinearColor(0.9f, 0.6f, 0.3f, 1.f));

		Reg.LookAt(Ozen, true).PlayAnim(0, 0.f).Facial("Idle.Surprise");
		Ozen.LookAt(Reg, true);

		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(4014005); // [Reg] Are you telling me I shouldn't use the Incinerator...?

		// C010 ---------------------------------------------------------------
		Reg.Facial("Idle.Normal");

		Msg(4014006); // [Unmovable Sovereign Ozen] Well then. If you want Riko to die, you can use it.
		Msg(4014007); // [Unmovable Sovereign Ozen] Once you fire it...
		Msg(4014008); // [Unmovable Sovereign Ozen] No matter how hard you strain, you faint in about 10 minutes. It takes a full 2 hours until you wake up.

		// C013 ---------------------------------------------------------------
		Ozen.Facial("Idle.Amazed");

		Msg(4014009); // [Unmovable Sovereign Ozen] During that time, whether I hit you or dunk you in water, you won't get up.

		// C014 ---------------------------------------------------------------
		Reg.Facial("Idle.Painful");
		Ozen.Facial("Idle.Normal");

		Msg(4014010); // [Unmovable Sovereign Ozen] Go ahead and try to leave a helpless child on her own in the Depths for two hours.

		// C015 ---------------------------------------------------------------
		Reg.Facial("Idle.Angry");
		Ozen.Facial("Idle.BitterSmile");

		Msg(4014011); // [Unmovable Sovereign Ozen] I wonder how you'll be torn apart and eaten.

		// C016 ---------------------------------------------------------------
		Reg.PlayAnim(2);
		Ozen.Facial("Idle.Normal");

		Msg(4014012); // [Reg] Mgh...

		// C017 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Normal");

		Msg(4014013); // [Unmovable Sovereign Ozen] Well, even so, when you have to do it...
		Msg(4014014); // [Unmovable Sovereign Ozen] Go all out to make sure whatever it is doesn't come after you again.
		Msg(4014015); // [Unmovable Sovereign Ozen] No matter who the opponent is...

		// C020 ---------------------------------------------------------------
		Reg.Facial("Idle.Painful");

		Msg(4014016); // [Unmovable Sovereign Ozen] No matter what's around...
		Msg(4014017); // [Unmovable Sovereign Ozen] When that time comes, no hesitation and no mercy.

		// C022 ---------------------------------------------------------------
		Reg.PlayAnim(2).Facial("Idle.Sad");
		Ozen.Facial("Idle.Amazed");

		Msg(4014018); // [Unmovable Sovereign Ozen] Otherwise, your adventure would be over in no time.

		// C023 ---------------------------------------------------------------
		// C024 ---------------------------------------------------------------
		Msg(4014019); // [Unmovable Sovereign Ozen] No matter how hard you strain, you faint in about 10 minutes. It takes a full 2 hours until you wake up.
		Msg(4014020); // [Unmovable Sovereign Ozen] It truly is your weapon of last resort.

		// C026 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1075);

		// Restore the time
		Adv.SetAbyssTimeAndReset(AbyssTime / 100, AbyssTime % 10);

		Reg.SetPos(1.f);
		Ctrl.BindSwitcher(3, Reg);
		Ctrl.SwitchCamera(3, false);
		Player.LookAt(Reg, true);
		Reg.NoLook(true).Facial("Idle.Angry");
		Adv.ResumeEnvSound();
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		// Protagonist shakes head left and right
		Adv.MsgClose();
		Player.PlayAnim(5, bLoop: false).Facial("Idle.Angry");
		Adv.Wait(0.5f);
		Reg.LookAt(Player);
		Player.WaitAnime();

		// C027 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Reg.PlayAnim(0).Facial("Idle.Normal");

		Msg(4014021); // [Reg] Ah, got it! Now is not yet the time!

		// C028 ---------------------------------------------------------------
		Player.Facial("Idle.Angry");
		Reg.PlayAnim(2).Facial("Idle.Angry");

		Msg(4014022); // [Reg] If you and I join forces, I think we can fight these guys!

		// C029 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Normal");

		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// Here, fade to black, then 3D screen staging again.
		// Primeval creatures surrounding Reg and the protagonist.

		// After this, transition to the "battle with the primeval creatures".
		// In a battle state, player control becomes possible.
		Adv.OnEndEvent(true, true);

		Chr401410_BattleStart();
	}
	//*************************************************************************
	//	Scenario control: confine to the map
	//
	//	If needed, seal the map so you cannot leave this area.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Chr401410_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.PlayGameBgm(37);

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_C401410");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();
		KillCount = 0;
		Adv.WarpPlayer(n"EvPos_C401410");
		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"EvReg_C401410"));

		SetEvVal(EEventValue::CHR_REG, 4);

		ShowBossWall(n"BossField_C401410");

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_4_014_20Battle with the primeval creatures ended
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer - *Undecided*
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when the battle with the primeval creatures ends.
	//*************************************************************************
	void Chr401420_Adv()
	{
		if(!IsAliveAndIdle()) return;
		auto Ctrl = Adv.OnBeginEvent();

		UnloadEnemiesLevel("_C401410");

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Reg    = Ctrl.SpawnActor(20, "0020Reg", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C401410_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Reg);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.Facial("Idle.Painful");
		Reg.Facial("Idle.Painful");
		pause(); pause(); Adv.FadeIn();
		Reg.PlayAnim(3);

		Msg(4014023); // [Reg] ...We did it! Somehow, we beat it!

		// C003 ---------------------------------------------------------------
		// Protagonist laughs.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Happy").LookAt(Reg).WaitAnime();

		// C004 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Reg.PlayAnim(0).Facial("Idle.Angry").LookAt(Player);

		Msg(4014024); // [Reg] Even so... There are primeval creatures this tough around here.

		// C005 ---------------------------------------------------------------
		Reg.PlayAnim(2).Facial("Idle.Normal");

		Msg(4014025); // [Reg] Could Riko reach this deep into the 4th Layer all by herself?

		// C006 ---------------------------------------------------------------
		Reg.PlayAnim(0);

		// Protagonist, thinking
		Adv.MsgClose();
		Player.PlayAnim(15, bLoop: false).WaitAnime();

		// C007 ---------------------------------------------------------------
		Msg(4014026); // [Reg] I think we should stop going any deeper than here.

		// C008 ---------------------------------------------------------------
		Reg.Facial("Idle.Sad");

		Msg(4014027); // [Reg] Let's go back to the Goblets of Giants and search that area carefully once more, just the two of us!

		// Settle quest: Irredeemable Companion 2
		Adv.QuestClear(94);
		// Accept quest: Irredeemable Companion 3
		Adv.QuestOrders(95);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_REG, 5);

		Adv.WarpPlayer(n"EvPos_C401410");
		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"EvReg_C401410"));

		// Update event state
		UpdateEvent();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		// Here, player control becomes available.
		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	Scenario control: release from the map
	//
	//	If they were confined to the map, stop that process.
	//*************************************************************************

}; // class DeepEvent33
