//*****************************************************************************
//	Map30 4th Layer / Goblets of Giants
//
//	MIA_2_007 "Deep" arc: Best Friend 6
//	MIA_3_012 Subquest arc: Cave Raider's Pride 1
//	MIA_3_013 Subquest arc: Cave Raider's Pride 2
//	MIA_4_001 Character Quest arc: Boy Meets Girl
//	MIA_4_002 Character Quest arc: Missing Girl
//	MIA_4_003 Character Quest arc: Whistle Girl
//	MIA_4_009 Character Quest arc: Cooking Girl 3
//	MIA_4_010 Character Quest arc: Girl Meets Boy
//	MIA_4_011 Character quest arc: Reg 1
//	MIA_4_012 Character quest arc: Reg 2
//	MIA_4_013 Character quest arc: Reg 3
//	MIA_4_015 Character quest arc: Reg 5
//	MIA_4_016 Character Quest arc: Nanachi
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;

class DeepEvent30 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_3_012_10Find the attacked Black Whistle
	// MIA_3_012_20Battle with the Orb Piercer
	private		UASPreloadActor		TalkRaider;		// Experienced Cave Raider
	private		UASPreloadActor		EnemyTamaugachi;// Orb Piercer
	// Riko arc, Reg arc
	private		UASPreloadActor		TalkRiko;		// Riko
	private		UASPreloadActor		TalkReg;		// Reg
	// MIA_4_010_10Reencounter a deadly primeval creature
	// MIA_4_015_10"Rescue Riko from a primeval creature"
	private		int					KillCount = 0;	// Number of enemies defeated
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Random map loading
		LoadRandomMap();

		if(false
			// MIA_3_012_10Find the attacked Black Whistle
			|| Sub3012_IsActive(0)
			// MIA_3_012_20Battle with the Orb Piercer
			|| Sub3012_IsActive(1)
			// MIA_3_013_10After the battle with the Orb Piercer
			|| Sub3012_IsActive(2)
		) {
			// Experienced Cave Raider
			TalkRaider = Adv.PreloadTalkActor("0470ExperiencedCaveRaider", "EV", n"EvPos_S301220", false);

			// Orb Piercer
			EnemyTamaugachi = Adv.PreloadEnemyActor("1140Tamaugachi", n"EvPos_S301221", false);
		}

		// Riko and Reg are complicated, so load if in progress
		if(false
			// Riko in progress
			|| !IsEvCleared(EEventValue::CHR_RIKO)
			// Reg in progress
			|| !IsEvCleared(EEventValue::CHR_REG)
		) {
			TalkRiko = Adv.PreloadTalkActor("0010Riko", "EV", n"EvPos_C400110");
			TalkReg  = Adv.PreloadTalkActor("0020Reg" , "EV", n"EvPos_C401030");
		}

		// If there is no event, place the Crimson Splitjaw
		if(true
			&& TalkRaider == nullptr
			&& TalkRiko== nullptr
			&& GetEvFlag(EEventFlag::LOAD_ENEMY_LEVEL)
			&& GetEvVal(EEventValue::RANDOM_MAP_30) == 3
		) {
			// Add enemy sublevel loading
			LoadEnemiesLevel("_D");
		}
		else
		{
			SetEvFlag(EEventFlag::LOAD_ENEMY_LEVEL, false);
		}

		// Prohibit moving to Nanachi's Hideout
		if(!IsEvCleared(EEventValue::CHR_NANACHI))
		{
			FindTargetPoint(n"Travel3100").DestroyActor();
		}

		// Sublevel loading
		Adv.LoadSubLevels(SubLevelList);
	}
	//*************************************************************************
	//	Random map loading
	//*************************************************************************
	private void LoadRandomMap()
	{
		int RandomMap = GetEvVal(EEventValue::RANDOM_MAP_30);

		// If before the draw, run the draw
		if(RandomMap == 0)
		{
			if(false
				// Riko in progress
				|| !IsEvCleared(EEventValue::CHR_RIKO)
				// Reg in progress
				|| !IsEvCleared(EEventValue::CHR_REG)
				// MIA_3_012_10Find the attacked Black Whistle
				|| Sub3012_IsActive(0)
				// MIA_3_012_20Battle with the Orb Piercer
				|| Sub3012_IsActive(1)
				// MIA_3_013_10After the battle with the Orb Piercer
				|| Sub3012_IsActive(2)
			) {
				RandomMap = 3;
			}
			else
			{
				RandomMap = FMath::RandRange(1, 3);
			}

			SetEvVal(EEventValue::RANDOM_MAP_30, RandomMap);
		}

		// Sublevel loading
		SubLevelList.Empty();

		FString BaseName = "/Game/MadeInAbyss/Maps/30/";

		// ARoute
		if( RandomMap == 1 )
		{
			// Add enemy sublevel loading
			LoadEnemiesLevel("_A");

			SubLevelList.Add(BaseName + "M30A_Area04");
			SubLevelList.Add(BaseName + "M30A_Effect");
			SubLevelList.Add(BaseName + "M30A_Gimmick");

			for(int i = 0 ; i <= 3 ; ++ i)
			{
				if(i == 1) continue;
				SubLevelList.Add(FString::Printf("%sM30A_Area03_FT%02d", BaseName, i));
			}
			for(int i = 1 ; i <= 24 ; ++ i)
			{
				SubLevelList.Add(FString::Printf("%sM30A_Area04_FT%02d", BaseName, i));
			}
		}
		// BRoute
		else if( RandomMap == 2 )
		{
			// Add enemy sublevel loading
			LoadEnemiesLevel("_B");

			SubLevelList.Add(BaseName + "M30B_Area04");
			SubLevelList.Add(BaseName + "M30B_Effect");
			SubLevelList.Add(BaseName + "M30B_Gimmick");

			for(int i = 1 ; i <= 32 ; ++ i)
			{
				SubLevelList.Add(FString::Printf("%sM30B_Area04_FT%02d", BaseName, i));
			}
		}
		// CRoute
		else if( RandomMap == 3 )
		{
			// Add enemy sublevel loading
			LoadEnemiesLevel("_C");

			SubLevelList.Add(BaseName + "M30C_Area02");
			SubLevelList.Add(BaseName + "M30C_Area04");
			SubLevelList.Add(BaseName + "M30C_Effect");
			SubLevelList.Add(BaseName + "M30C_Gimmick");

			for(int i = 0 ; i <= 15 ; ++ i)
			{
				if(i >= 8 && i <= 12) continue;
				SubLevelList.Add(FString::Printf("%sM30C_Area01_FT%02d", BaseName, i));
			}
			for(int i = 2 ; i <= 9 ; ++ i)
			{
				SubLevelList.Add(FString::Printf("%sM30C_Area02_FT%02d", BaseName, i));
			}
			for(int i = 4 ; i <= 10 ; ++ i)
			{
				SubLevelList.Add(FString::Printf("%sM30C_Area03_FT%02d", BaseName, i));
			}
		}
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// Delete restore point
		int RandomMap = GetEvVal(EEventValue::RANDOM_MAP_30);
		TArray<AActor> Actors;
			 if(RandomMap == 1) DestroyActorFromFindTag(n"Root_A_Destroy");
		else if(RandomMap == 2) DestroyActorFromFindTag(n"Root_B_Destroy");
		else					DestroyActorFromFindTag(n"Root_C_Destroy");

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
		// MIA_3_012_20Battle with the Orb Piercer
		// MIA_3_013_10After the battle with the Orb Piercer
		if(TalkRaider != nullptr && !Sub3012_IsActive(0))
		{
			TalkRaider.Show().PlayAnim(6, 0.f).Facial("Idle.Whistle");

			auto Enemy = Cast<AMIACharacterBase>(EnemyTamaugachi.Actor);
			Enemy.SetDisable(false);
			EnemyTamaugachi.Show();
		}
		// MIA_3_012_10Find the attacked Black Whistle
		else if(EnemyTamaugachi != nullptr)
		{
			auto Enemy = Cast<AMIACharacterBase>(EnemyTamaugachi.Actor);
			Enemy.SetDisable(true);
		}
		// Riko arc and Reg arc character setup
		RikoReg_TalkSetup();

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// Riko's exclamation mark settings
		if(TalkRiko   != nullptr) TalkRiko  .ShowCaution(EventStatus.GetCautionType(30,  10), false);
		// Reg's exclamation mark settings
		if(TalkReg    != nullptr) TalkReg   .ShowCaution(EventStatus.GetCautionType(30,  20), false);
		// Experienced Cave Raider's exclamation mark settings
		if(TalkRaider != nullptr) TalkRaider.ShowCaution(EventStatus.GetCautionType(30, 470), false);

		// MIA_2_007_80Nanachi's first appearance
		if(GetEventNo() == 200780) EnableCollisionFromFindTag(n"EvOverlap_D200780", true, EMIACautionEnum::Main);

		// MIA_3_012_10Find the attacked Black Whistle
			 if(Sub3012_IsActive(0)) EnableCollisionFromFindTag(n"EvOverlap_S301210", true, EMIACautionEnum::Sub);
		// MIA_3_012_20Battle with the Orb Piercer
		else if(Sub3012_IsActive(1)) EnableCollisionFromFindTag(n"EvOverlap_S301220");

		// MIA_4_001_10Encounter with the girl who got a stomachache
			 if(Chr4001_IsActive(0)) EnableCollisionFromFindTag(n"EvOverlap_C400110");
		// MIA_4_002_10Hand medicinal grass to the girl
		else if(Chr4001_IsActive(1))
		{
			// Medicinal herb
			if(!Adv.CanClearQuest(81)) EnableCollisionFromFindTag(n"EvOverlap_C400111", true, EMIACautionEnum::Sub);
			// Riko
			EnableCollisionFromFindTag(n"EvOverlap_C400110");
		}
		// MIA_4_003_10Riko talks passionately about whistles
		else if(Chr4001_IsActive(2)) EnableCollisionFromFindTag(n"EvOverlap_C400310", true, EMIACautionEnum::Sub);
		// MIA_4_005_10Riko talks passionately about primeval creatures
		else if(Chr4001_IsActive(3)) EnableCollisionFromFindTag(n"EvOverlap_H000033", true, EMIACautionEnum::Sub);
		// MIA_4_009_10Riko's home cooking, part 3
		else if(Chr4001_IsActive(10)) EnableCollisionFromFindTag(n"EvOverlap_C400910", true, EMIACautionEnum::Sub);
		// MIA_4_010_10Reencounter a deadly primeval creature
		else if(Chr4001_IsActive(11)) EnableCollisionFromFindTag(n"EvOverlap_C401010", true, EMIACautionEnum::Sub);
		// MIA_4_010_30Find Reg collapsed
		else if(Chr4001_IsActive(13)) EnableCollisionFromFindTag(n"EvOverlap_C401030");

		// MIA_4_011_10Encounter with the cloaked boy
			 if(Chr4011_IsActive(0)) EnableCollisionFromFindTag(n"EvOverlap_C401110");
		// MIA_4_012_10Reg gets lost
		else if(Chr4011_IsActive(1)) EnableCollisionFromFindTag(n"EvOverlap_C401210", true, EMIACautionEnum::Sub);
		// MIA_4_013_10Meal break with Reg
		else if(Chr4011_IsActive(2)) EnableCollisionFromFindTag(n"EvOverlap_C401310", true, EMIACautionEnum::Sub);
		// MIA_4_014_10"Attacked by a dangerous primeval creature"
		else if(Chr4011_IsActive(3)) EnableCollisionFromFindTag(n"EvOverlap_H000033", true, EMIACautionEnum::Sub);
		// MIA_4_015_10"Rescue Riko from a primeval creature"
		else if(Chr4011_IsActive(5)) EnableCollisionFromFindTag(n"EvOverlap_C401510", true, EMIACautionEnum::Sub);
		// MIA_4_015_30Join up with Riko at Reg's request
		else if(Chr4011_IsActive(7)) EnableCollisionFromFindTag(n"EvOverlap_C401530");
		// MIA_4_015_40Guide to the collapsed Reg
		else if(Chr4011_IsActive(8)) EnableCollisionFromFindTag(n"EvOverlap_C401030");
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
			// MIA_4_002_10Hand medicinal grass to the girl
			if(Adv.CanClearQuest(81)) EnableCollisionFromFindTag(n"EvOverlap_C400111", false);
		}

		return false;
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_2_007_80Nanachi's first appearance
			 if(CallEvNo == 200780) OnExecEvent(n"Deep200780_C001_Seq");
		// MIA_3_012_10Find the attacked Black Whistle
		else if(CallEvNo == 301210 && Sub3012_IsActive(0)) OnExecEvent(n"Sub301210_Adv");
		// MIA_3_012_20Battle with the Orb Piercer
		else if(CallEvNo == 301220 && Sub3012_IsActive(1)) OnExecEvent(n"Sub301220_Adv");

		// MIA_4_001_10Encounter with the girl who got a stomachache
		else if(CallEvNo == 400110 && Chr4001_IsActive( 0)) OnExecEvent(n"Chr400110_Adv");
		// MIA_4_002_10Hand medicinal grass to the girl
		else if(CallEvNo == 400110 && Chr4001_IsActive( 1)) OnExecEvent(n"Chr400210_TalkRiko");
		// MIA_4_003_10Riko talks passionately about whistles
		else if(CallEvNo == 400310 && Chr4001_IsActive( 2)) OnExecEvent(n"Chr400310_C001_Adv");
		// MIA_4_009_10Riko's home cooking, part 3
		else if(CallEvNo == 400910 && Chr4001_IsActive(10)) OnExecEvent(n"Chr400910_C001_Adv");
		// MIA_4_010_10Reencounter a deadly primeval creature
		else if(CallEvNo == 401010 && Chr4001_IsActive(11)) OnExecEvent(n"Chr401010_Seq");
		// MIA_4_010_30Find Reg collapsed
		else if(CallEvNo == 401030 && Chr4001_IsActive(13)) OnExecEvent(n"Chr401030_Seq");

		// MIA_4_011_10Encounter with the cloaked boy
		else if(CallEvNo == 401110 && Chr4011_IsActive(0)) OnExecEvent(n"Chr401110_Adv");
		// MIA_4_012_10Reg gets lost
		else if(CallEvNo == 401210 && Chr4011_IsActive(1)) OnExecEvent(n"Chr401210_Adv");
		// MIA_4_013_10Meal break with Reg
		else if(CallEvNo == 401310 && Chr4011_IsActive(2)) OnExecEvent(n"Chr401310_Adv");
		// MIA_4_015_10"Rescue Riko from a primeval creature"
		else if(CallEvNo == 401510 && Chr4011_IsActive(5)) OnExecEvent(n"Chr401510_Seq");
		// MIA_4_015_30Join up with Riko at Reg's request
		else if(CallEvNo == 401530 && Chr4011_IsActive(7)) OnExecEvent(n"Chr401530_Adv");
		// MIA_4_015_40Guide to the collapsed Reg
		else if(CallEvNo == 401030 && Chr4011_IsActive(8)) OnExecEvent(n"Chr401540_C001_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_4_003_10Riko talks passionately about whistles
		if(Chr4001_IsActive(2))
		{
			InformationEvent(9001022, Overlaped); // [Information] On this map, search for Reg together with Riko!
			return true;
		}
		else if(false
			// ---- Riko
			// MIA_4_005_10Riko talks passionately about primeval creatures
			|| (Chr4001_IsActive(3) && MapNo != 3300)
			// MIA_4_009_10Riko's home cooking, part 3
			|| Chr4001_IsActive(10)
			// MIA_4_010_10Reencounter a deadly primeval creature
			|| Chr4001_IsActive(11)
			// MIA_4_010_30Find Reg collapsed
			|| Chr4001_IsActive(13)
			// ---- Reg
			// MIA_4_012_10Reg gets lost
			|| Chr4011_IsActive(1)
			// MIA_4_013_10Meal break with Reg
			|| Chr4011_IsActive(2)
			// MIA_4_014_10"Attacked by a dangerous primeval creature"
			|| (Chr4011_IsActive(3) && MapNo != 3300)
			// MIA_4_015_10"Rescue Riko from a primeval creature"
			|| Chr4011_IsActive(5)
			// MIA_4_015_30Join up with Riko at Reg's request
			|| Chr4011_IsActive(7)
			// MIA_4_015_40Guide to the collapsed Reg
			|| Chr4011_IsActive(8)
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
		// MIA_4_003_10Riko talks passionately about whistles
			 if(SeqNo == 400310) OnExecEvent(n"Chr400310_C033_Adv");
		// MIA_4_009_10Riko's home cooking, part 3
		else if(SeqNo == 400910) OnExecEvent(n"Chr400910_C023_Adv");
		// MIA_4_010_10Reencounter a deadly primeval creature
		else if(SeqNo == 401010) OnExecEvent(n"Chr401010_BattleStart");
		// MIA_4_010_20Battle with the primeval creature ended
		else if(SeqNo == 401020) OnExecEvent(n"Chr401020_C009_Adv");
		// MIA_4_010_30Find Reg collapsed
		else if(SeqNo == 401030) OnExecEvent(n"Chr401030_BattleStart");
		// MIA_4_010_40Continue guarding the collapsed Reg
		else if(SeqNo == 401040) OnExecEvent(n"Chr401040_BattleStart");
		// MIA_4_015_10"Rescue Riko from a primeval creature"
		else if(SeqNo == 401510) OnExecEvent(n"Chr401520_Adv");
		// MIA_4_015_40Guide to the collapsed Reg
		else if(SeqNo == 401540) OnExecEvent(n"Chr401540_C007_Adv");
		// MIA_2_007_80Nanachi's first appearance
		else if(EvNo  == 200780) OnExecEvent(n"Deep200780_C004_Adv");
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_3_013_10After the battle with the Orb Piercer
		if(Tag == n"Sub301310")
		{
			OnExecEvent(n"Sub301310_Adv");
		}
		// MIA_4_010_10Reencounter a deadly primeval creature
		else if(Tag == n"Chr401010")
		{
			++ KillCount;
			if(KillCount >= 2) OnExecEvent(n"Chr401020_C001_Seq");
		}
		// MIA_4_010_30Find Reg collapsed
		else if(Tag == n"Chr401030")
		{
			++ KillCount;
			if(KillCount >= 3) OnExecEvent(n"Chr401040_Seq");
		}
		// MIA_4_010_40Continue guarding the collapsed Reg
		else if(Tag == n"Chr401040")
		{
			++ KillCount;
			if(KillCount >= 4) OnExecEvent(n"Chr401050_Adv");
		}
	}
	//*************************************************************************
	//	Death by falling
	//*************************************************************************
	bool OnFallingDeathEvent(const int EvNo) override
	{
		// MIA_4_016_10Preparation for "Protagonist collapses near death"
		if(Chr4016_IsActive(0))
		{
			SetEvVal(EEventValue::CHR_NANACHI, 1);

			OnExecEvent(n"Chr401610_C001_Adv");
			return true;
		}

		return false;
	}
//*****************************************************************************
//	MIA_2_007 "Deep" arc: Best Friend 6
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_007_80Nanachi's first appearance
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer, near the entrance of the Goblets of Giants
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you first arrive near the entrance of the Abyss 4th Layer.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Deep200780_C001_Seq()
	{
/*
		Msg(2007122); // [???] Nnaaa...
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklog(2007122);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_2_007_80");

		// After sequence play Deep200780_Adv to
	}
	//-------------------------------------------------------------------------
	//	C004~(ADV)
	//-------------------------------------------------------------------------
	void Deep200780_C004_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Nanachi = Ctrl.SpawnActor(80, "0081Nanachi", true, 1.f);
		Nanachi.PlayAnimNo = 0;
//		Nanachi.OffsetYaw = 140.f;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 42, n"EvCam_D200780_C1");
		Ctrl.CreateSwitcher(2, 43, n"EvCam_D200780_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Nanachi);
		Ctrl.BindSwitcher(1, Player);


		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(2007123); // [???] A child again, huh. Rare things do happen.

		Nanachi.PlayAnim(8);	//BPPlay the montage; no blend, so run it in front of the camera

		Ctrl.BindSwitcher(2, Nanachi);

		Ctrl.SwitchCamera(2);

//		Adv.Wait(0.5f);	//Wait for the transition motion

		Msg(2007124); // [???] One, two, three...

		Nanachi.PlayAnim(0);	//For key advance

		Msg(2007125); // [???] That's the fourth one.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.WarpPlayer(n"EvPlayer_D200780");

		// MIA_2_07_81 to
		SetEventNo(200781);

		// Update event state
		UpdateEvent();

		// Player control becomes possible.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_3_012 Subquest arc: Cave Raider's Pride 1
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_012_10Find the attacked Black Whistle
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//			: * It has been pointed out that, besides the conditions above, the following conditions would be preferable.
	//			: - Because even a veteran Black Whistle is helpless against an Orb Piercer,
	//			: such as possessing 1 specific Relic weapon
	//			: I think it would be better to also give them another condition.
	//	[Location]: Abyss 4th Layer, Goblets of Giants (around the middle?)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When you arrive at a required passage point midway on this map,
	//	 This event occurs.
	//*************************************************************************
	void Sub301210_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer();
		auto ExperiencedCaveRaider = Ctrl.SpawnActor(470, "0470ExperiencedCaveRaider");

		// Wait for loading
		Ctrl.WaitLoading();

		// Show the Orb Piercer on the map even during the event.
		EnemyTamaugachi.bSkipHide = true;

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_S301210_C1");	//Show the protagonist
		Ctrl.CreateSwitcher(2, 26, n"EvCam_S301220_C1");	//Look down
		Ctrl.CreateSwitcher(3, 27, n"EvCam_S301220_C2");	//Look at the Cave Raider and the Orb Piercer

		// Bind to camera
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(3, ExperiencedCaveRaider);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2, false);		//Look down
		pause(); pause(); Adv.FadeIn();

		// ***No voice*** (situation explanation by the system)

		Msg(3012001); // [Information]{NAME}suddenly stopped. It was because they heard something.
		Adv.MsgClose();

		// C002 ---------------------------------------------------------------

		// Whistle sound
		auto AudioComp = Adv.PlaySe(EEventSE::BlackWhistle_Long);
		Adv.Wait(0.5f);
		Player.PlayAnim(23).PlayAnim(11, bLoop: false);
		Adv.Wait(1.5f);
		if(AudioComp != nullptr) AudioComp.FadeOut(0.2f, 0.f);

		// C003 ---------------------------------------------------------------

		// ***No voice*** (situation explanation by the system)

		// Whistle sound
		AudioComp = Adv.PlaySe(EEventSE::BlackWhistle_Long);
		Ctrl.BindSwitcher(1, Player);
		Ctrl.SwitchCamera(1);		//Show the protagonist

		Player.WaitAnime();

		Adv.PlayBgm(31); // Heroic

		Msg(3012002); // [Information] Turning toward the sound of the whistle, you noticed them a short distance away.

		if(AudioComp != nullptr) AudioComp.FadeOut(0.2f, 0.f);

		// C004 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		// C005 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3, false);		//Look at the Cave Raider and the Orb Piercer
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		// Whistle sound
		AudioComp = Adv.PlaySe(EEventSE::BlackWhistle_Long);

		ExperiencedCaveRaider.PlayAnim(6).Facial("Idle.Whistle");

		Adv.Wait(2.f);
		if(AudioComp != nullptr) AudioComp.FadeOut(0.2f, 0.f);

		Adv.BlackFadeOut();

		SetEvVal(EEventValue::SUB_EXPLORERS_PRIDE, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	Scenario control: display the Black Whistle and Orb Piercer
	//
	//	In this timeline, the Experienced Cave Raider and the Orb Piercer are confronting each other
	//	with that kind of atmosphere, place them on the map. As for the location, the previous event
	//	"MIA_3_012_10" It becomes a place a little away from "Find the attacked Black Whistle".
	//	-> Because it relates to the battle after this, placing it is
	//	  Please handle this as a mandatory requirement.
	//*************************************************************************
	//*************************************************************************
	//	MIA_3_012_20Battle with the Orb Piercer
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//	* Besides the conditions above, it has been pointed out that the following conditions would be preferable.
	//	- Because a veteran Black Whistle is helpless against the Orb Piercer,
	//	 such as possessing 1 specific Relic weapon
	//	 I think it would be better to also give it another condition.
	//
	//	[Location]: Abyss 4th Layer, Goblets of Giants (around the middle?)
	//			 ↑ Previous event "MIA_3_012_10" "Find the attacked Black Whistle" from,
	//			  A place a short distance away
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When you move to the battle area with the Orb Piercer,
	//	 This event is expected to occur.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	ADV
	//-------------------------------------------------------------------------
	void Sub301220_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		Adv.ReplayGameBgm(36); // Terror(ADVfrom)

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true);
		auto ExperiencedCaveRaider = Ctrl.SpawnActor(470, "0470ExperiencedCaveRaider", true);

		// Wait for loading
		Ctrl.WaitLoading();

		// Show the Orb Piercer on the map even during the event.
		EnemyTamaugachi.bSkipHide = true;

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvCam_S301220_C4");	//Black Whistle Cave Raider_Near the Orb Piercer
		Ctrl.CreateSwitcher(2, 46, n"EvCam_S301220_C3");	//protagonist_Near the Orb Piercer
		Ctrl.CreateSwitcher(3, 28, n"EvPos_S301221");		// MapOn the Orb Piercer'sPosReference
		Ctrl.CreateSwitcher(4, 35, n"EvCam_S301220_C1");	//Protagonist and Cave Raider confronting the Orb Piercer

		// Bind to camera
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(1, ExperiencedCaveRaider);

		// C001 ---------------------------------------------------------------
		Adv.PlayBgm(36); // Terror

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.70f);		//Cave Raider

		Ctrl.SwitchCamera(1, false);
		ExperiencedCaveRaider.PlayAnim(6, 0.f).Facial("Idle.Whistle");

		// Whistle sound
		auto AudioComp = Adv.PlaySe(EEventSE::BlackWhistle_Long);

		pause(); pause(); Adv.FadeIn();
		Adv.Wait(2.5f);
		if(AudioComp != nullptr) AudioComp.FadeOut(0.2f, 0.f);

		// C002 ---------------------------------------------------------------

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.60f);		//protagonist

		// Bind to camera
		Player.SetPos(-1.f, true);
		ExperiencedCaveRaider.SetPos(1.f, true);

		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(2, ExperiencedCaveRaider);

		Ctrl.SwitchCamera(2,false);
		Player.PlayAnim(8).Facial("Idle.Angry");

		Msg(3012003); // [Experienced Cave Raider] No way...!? A child!?

		// C003 ---------------------------------------------------------------
		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.70f);		//Cave Raider

		// Bind to camera
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(1, ExperiencedCaveRaider);

		ExperiencedCaveRaider.SetPos(0.f, true);

		Ctrl.SwitchCamera(1);
		ExperiencedCaveRaider.PlayAnim(2).Facial("Idle.Angry");

		Msg(3012004); // [Experienced Cave Raider] Do not come! What is here is...
		Adv.MsgClose();

		ExperiencedCaveRaider.PlayAnim(6);
		Adv.Wait(0.6f);

		// C004 ---------------------------------------------------------------
		// C005 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		// Blowing a whistle
		AudioComp = Adv.PlaySe(EEventSE::BlackWhistle_Long);

		// white fade
		auto Pic3015 = Ctrl.SpawnPicture(3015, true).Hide();
		Adv.Wait(2.f);
		Adv.PlaySe(EEventSE::Needle_3);
		Msg(3012005); // [Orb Piercer] Kyuririririri...!

		if(AudioComp != nullptr) AudioComp.FadeOut(0.2f, 0.f);;

		// C006 ---------------------------------------------------------------
		// Attacking Orb Piercer
		Pic3015.PlayAnim(1, 10.f);

		// Attack sound
		Adv.PlaySe(EEventSE::Attack1140);

		// C007 ---------------------------------------------------------------
		// thud
		Adv.PlayForceFeedback(EEventForceFeedback::HeavyHit);
		Adv.PlaySe(EEventSE::HitDamage);

		// C008 ---------------------------------------------------------------

		Msg(3012006); // [Experienced Cave Raider] ...Ughh!?

		// C010 ---------------------------------------------------------------
		Adv.MsgClose();

		// Splash blown away
		Adv.PlaySe(EEventSE::BodyFall_Water1);

		Adv.Wait(0.3f);
		Adv.WhiteFadeOut();
		Ctrl.DestroyPicture(Pic3015);

		// Cave RaiderOUT

		// C011 ---------------------------------------------------------------
		// Bind to camera

		Player.SetPos(0.f, true);
		ExperiencedCaveRaider.SetPos(0.f, false);

		Ctrl.BindSwitcher(4, Player);
		Ctrl.BindSwitcher(4, ExperiencedCaveRaider);

		ExperiencedCaveRaider.PlayAnim(22, 0.f).Facial("Idle.Painful");

		Ctrl.SwitchCamera(4, false);
		Adv.Wait(0.5f);

		//Splashing footsteps
		AudioComp = Adv.PlaySe(EEventSE::Foot_Water);
		Adv.Wait(1.5f);
		if(AudioComp != nullptr) AudioComp.FadeOut(0.2f, 0.f);;
		pause(); pause(); Adv.FadeIn();

		// Protagonist as if shieldingin

		// As is, it transitions to the battle with the Orb Piercer, and in a battle state
		// Player control becomes possible.

//Key wait for camera adjustment
//		Msg(3012006); // [Experienced Cave Raider] ...Ughh!?

		Adv.Wait(3.f);

		Adv.OnEndEvent(true, true);

		Sub301220_BattleStart();
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Sub301220_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		// Delete the experienced Cave Raider and Orb Piercer for the event.
		Adv.DestroyPreloadActor(TalkRaider);
		Adv.DestroyPreloadActor(EnemyTamaugachi);
		TalkRaider = EnemyTamaugachi = nullptr;

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_S301220");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		SetEvVal(EEventValue::SUB_EXPLORERS_PRIDE, 2);

		// Encyclopedia Experienced Cave Raider
		ReleaseCharacter(470, 0);

		ShowBossWall(n"BossField_S301320");

		// Update event state
		UpdateEvent();

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Scenario control: display the Experienced Cave Raider in a fallen state
	//
	//	In this timeline, display the Experienced Cave Raider in a fallen state.
	//	Preferably place them in a corner so they do not get in the way of the battle.
	//*************************************************************************
	//*************************************************************************
	//	Game control: confine to the battle area
	//
	//	In some way, one cannot leave the battle area with the Orb Piercer
	//	it needs to be sealed off.
	//*************************************************************************
//*****************************************************************************
//	MIA_3_013 Subquest arc: Cave Raider's Pride 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_013_10After the battle with the Orb Piercer
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//
	//	[Location]: Abyss 4th Layer, Goblets of Giants (around the middle?)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When the battle with the Orb Piercer ends, fade to black as is,
	//	 This event occurs.
	//*************************************************************************
	void Sub301310_Adv()
	{
		if(!IsAliveAndIdle()) return;

		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		UnloadEnemiesLevel("_S301220");

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto ExperiencedCaveRaider = Ctrl.SpawnActor(470, "0470ExperiencedCaveRaider", true);
		Player.OffsetYaw = -10.f;
		ExperiencedCaveRaider.OffsetYaw = 180.f;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 47, n"EvCam_S301220_C1");
		Ctrl.CreateSwitcher(2, 48, n"EvCam_S301220_C1");
		Ctrl.CreateSwitcher(3, 10, n"EvCam_S301220_C1");

		// Bind to camera
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(1, ExperiencedCaveRaider);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		ExperiencedCaveRaider.PlayAnim(22, 0.f).Facial("Idle.Painful");
		Player.Facial("Idle.Sad");
		pause(); pause(); Adv.FadeIn();

		//Adjust and check delaying lip sync for Japanese only #39
		if(Adv.GI.Option.VoiceLanguage == 1) ExperiencedCaveRaider.LipSyncDelay = 2.f;

		Msg(3013001); // [Experienced Cave Raider] I...can't believe it...
		Msg(3013002); // [Experienced Cave Raider] A child like you... the Crimson Splitjaw...

		// C003 ---------------------------------------------------------------
		ExperiencedCaveRaider.OffsetYaw = 0.f; ExperiencedCaveRaider.SetPos(1.f);

		// Bind to camera
		Ctrl.BindSwitcher(2, ExperiencedCaveRaider);
		Ctrl.SwitchCamera(2);

		// C004 ---------------------------------------------------------------
		Adv.PlayBgm(35); // sadness

		Player.PlayAnim(2).Facial("Idle.Painful");
		ExperiencedCaveRaider.Facial("Idle.Normal");

		Msg(3013003); // [Experienced Cave Raider] ...*cough*! *cough*!

		ExperiencedCaveRaider.Facial("Idle.Painful");

		Msg(3013004); // [Experienced Cave Raider] I... I'm done for...

		Player.Facial("Idle.Sad");

		Msg(3013005); // [Experienced Cave Raider] Plea...se...!

		ExperiencedCaveRaider.Facial("Idle.Normal");

		Msg(3013006); // [Experienced Cave Raider] In my pack... there is... a Relic... a precious...

		ExperiencedCaveRaider.Facial("Idle.Painful");

		Msg(3013007); // [Experienced Cave Raider] Cave Raider...Guild... Please...give them...

		// C009 ---------------------------------------------------------------
		ExperiencedCaveRaider.Facial("Idle.Sleep");

		Msg(3013008); // [Experienced Cave Raider] Please...

		// C011 ---------------------------------------------------------------
		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In();

		// Splash fall
		Adv.PlaySe(EEventSE::BodyFall_Water2);

		// ***No voice*** (situation explanation by the system)

		Msg(3013009); // [Information] Leaving only those words, the experienced Cave Raider breathed their last...

		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1012);

		Player.OffsetYaw = 0.f; Player.SetPos(0.f);
		Player.Hide();

		// Bind to camera
		Ctrl.BindSwitcher(3, Player);
		Ctrl.SwitchCamera(3, false);
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn();

		// Popup: Entrusted Relic
		auto Pic2025 = Ctrl.SpawnPicture(2025, true).In();

		Msg(3013010); // [Information]{NAME}found the requested Relic in his belongings.

		Adv.MsgClose();
		Pic2025.Out().WaitAnime();
		Player.PlayAnim(0, 0.f).PlayAnim(2);
		Ctrl.ExecSeq(SeqIn(Player));

		Msg(3013011); // [Information] Delivering this to the Cave Raider Guild is the wish of the Cave Raider who died.

		Adv.MsgClose();

		// Accept quest: Entrusted Relic
		Adv.QuestOrders(71);
		// Add item: Thousand-Men Wedge
		MIAStatus::PlayerAddItem(3039, 1, true);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::SUB_EXPLORERS_PRIDE, 3);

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
//*****************************************************************************
//	MIA_4_001 Character Quest arc: Boy Meets Girl
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_001_10Encounter with the girl who got a stomachache
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Somewhere in the Abyss 4th Layer, Goblets of Giants (first half assumed)
	//			: ↑ It needs to be kept a little away from where Reg-related events occur.
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When you come near the Riko placed on this map,
	//	 The assumption is that this event occurs forcibly.
	//*************************************************************************
	void Chr400110_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Use Riko on the map as is
		TalkRiko.bSkipHide = true;

		// Create switcher
		Ctrl.CreateSwitcher(1, 1, n"EvCam_C400110_C1");
		Ctrl.CreateSwitcher(2,24, n"EvCam_C400110_C1");
		Ctrl.CreateSwitcher(3,49, n"EvCam_C400110_C1");
		Ctrl.CreateSwitcher(4,50, n"EvCam_C400110_C1");


		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2, false);
		TalkRiko.Facial("Idle.Surprise_One");
		pause(); pause(); Adv.FadeIn();
		TalkRiko.PlayAnim(26);

		Msg(4001001); // [Cave Raider Girl] Hold it! Don't come any closer!

		// C002 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3,false,0.2f);
		TalkRiko.PlayAnim(26).Facial("Idle.Painful");

		Msg(4001002); // [Cave Raider Girl] If you come closer, it'll be a problem, though...

		// C003 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4,false,0.2f);
		TalkRiko.PlayAnim(26).Facial("Idle.Surprise_One");

		Msg(4001003); // [Cave Raider Girl] But please! Help me!!\nI'm in a huge pinch right now!

		// C004 ---------------------------------------------------------------
		TalkRiko.PlayAnim(26).Facial("Idle.Painful");

		// Stomach-growling SE like grrr.
		Adv.PlaySe(EEventSE::Diarrhea);

		Msg(4001004); // [Cave Raider Girl] Ughh...!
		Msg(4001005); // [Cave Raider Girl] At this rate, I'll die of dehydration...

		// C006 ---------------------------------------------------------------
		TalkRiko.Facial("Idle.Normal");

		Msg(4001006); // [Cave Raider Girl] Please...

		// C007 ---------------------------------------------------------------
		TalkRiko.Facial("Idle.Painful");

		Msg(4001007); // [Cave Raider Girl] Please grant me medicinal herbs that work on "diarrhea"...

		// Accept quest: A Girl's Sad Wish
		Adv.QuestOrders(81);

		// C008 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_RIKO, 1);

		Adv.WarpPlayer(n"EvPlayer_C400110");

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	Note: In a state of not having the medicinal herb required to clear,
	//	 When you talk to Riko, a conversation like the following occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Riko conversation
	//-------------------------------------------------------------------------
	void Chr400110_TalkRiko()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Use Riko on the map as is
		TalkRiko.bSkipHide = true;

		// Create switcher
		Ctrl.CreateSwitcher(1, 1, n"EvCam_C400110_C1");
		Ctrl.CreateSwitcher(2,50, n"EvCam_C400110_C1");

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2, false);
		TalkRiko.PlayAnim(26, 0.f).Facial("Idle.Painful");
		pause(); pause(); Adv.FadeIn();

		// Stomach-growling SE like grrr.
		Adv.PlaySe(EEventSE::Diarrhea);

		Msg(4001008); // [Cave Raider Girl] Ughh...!
		Msg(4001009); // [Cave Raider Girl] Please... grant me herbs that work on "the runs"...
		Msg(4001010); // [Cave Raider Girl] I just... got a little adventurous with food...

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.WarpPlayer(n"EvPlayer_C400110");

		// Update event state
		UpdateEvent();

		Adv.OnEndEvent();
	}
//*****************************************************************************
//	MIA_4_002 Character Quest arc: Missing Girl
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_002_10Hand medicinal grass to the girl
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//			: State of holding the "medicinal herbs" required to clear
	//	[Location]: Somewhere in the Abyss 4th Layer, Goblets of Giants (first half assumed)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When you talk to the Riko placed on this map,
	//	 This event is expected to occur.
	//*************************************************************************
	void Chr400210_TalkRiko()
	{
		// Do not have "medicinal herb"
		if(!Adv.CanClearQuest(81))
		{
			Chr400110_TalkRiko();
			return;
		}

		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		TalkRiko.bSkipHide = true;

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Riko   = Ctrl.SpawnActor( 10, "0010Riko", true, 1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo");
		Riko.PlayAnimNo = 3;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C400110_C1");
		Ctrl.CreateSwitcher(2, 11, n"EvPos99");
		Ctrl.CreateSwitcher(3, 50, n"EvCam_C400110_C1");

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3, false);
		TalkRiko.Facial("Idle.Painful").PlayAnim(26, 0.f);
		pause(); pause(); Adv.FadeIn();

		Msg(4002001); // [Cave Raider Girl] That's it!

		// C002 ---------------------------------------------------------------
		Adv.PlayBgm(30); // Daily Life 3
		TalkRiko.Facial("Idle.Happy");

		Msg(4002002); // [Cave Raider Girl] Thanks! If I have that medicinal grass...

		// Settle quest: A Girl's Sad Wish
		Adv.QuestClear(81);

		// C003 ---------------------------------------------------------------
		TalkRiko.PlayAnim(26).Facial("Idle.Surprise_One");

		// Here, stomach-growling SE like grrr.
		Adv.PlaySe(EEventSE::Diarrhea);

		// C004 ---------------------------------------------------------------
		TalkRiko.PlayAnim(26).Facial("Idle.Painful");

		Msg(4002003); // [Cave Raider Girl] Ughh...!

		// C005 ---------------------------------------------------------------
		TalkRiko.PlayAnim(3);

		Msg(4002004); // [Cave Raider Girl] Farewell... to this... and to the fight too...

		// C006 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C007 ---------------------------------------------------------------
		TalkRiko.bSkipHide = false;

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(2, Jiruo);
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Riko, true);
		Riko.Facial("Idle.Sad_Close");
		Adv.TimeElapsed();
		Adv.Wait(0.5f);

		Riko.LookAt(Player).PlayAnim(0).Facial("Idle.Happy");

		Msg(4002005); // [Cave Raider Girl] ...It finally stopped! Thanks to you!

		// C008 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");

		Msg(4002006); // [Cave Raider Girl] I really shouldn't have eaten that egg I found on the ground.

		// C009 ---------------------------------------------------------------
		Riko.PlayAnim(9).NoLook();

		Msg(4002007); // [Cave Raider Girl] I was sure it was a primeval creature's egg, but... that was... yeah.

		// C010 ---------------------------------------------------------------
		Riko.PlayAnim(3).Facial("Idle.BitterSmile").LookAt(Player);

		Msg(4002008); // [Cave Raider Girl] ...just some excrement that looked like an egg...

		// C011 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Normal");

		// Protagonist, surprised
		Adv.MsgClose();
		Player.PlayAnim(2).PlayAnim(6, bLoop: false).Facial("Idle.Surprise_One").WaitAnime();

		// C012 ---------------------------------------------------------------
		Player.Facial("Idle.BitterSmile");
		Riko.PlayAnim(4, bLoop: false).Facial("Idle.Happy");

		Msg(4002009); // [Cave Raider Girl] But that's fine! It had a pretty proper flavor!

		// C012 ---------------------------------------------------------------
		Player.PlayAnim(0).Facial("Idle.Normal");
		Riko.StopAnim().PlayAnim(7);

		Msg(4002010); // [Cave Raider Girl] A journey through the Abyss is a once-in-a-lifetime meeting, after all.

		// C013 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Normal");

		Msg(4002011); // [Riko] So, listen. I'm Riko. What's your name?

		// C014 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.PlayAnim(15, bLoop: false).WaitAnime();
		Player.Facial("Idle.Talk");
		Adv.Wait(1.f);
		Player.Facial("Idle.Normal");

		Riko.PlayAnim(4, bLoop: false).Facial("Idle.Happy");

		Msg(4002012); // [Riko] I see...\n{NAME}is what you're called.

		// C015 ---------------------------------------------------------------
		Riko.StopAnim().PlayAnim(9).Facial("Idle.Normal");

		// Protagonist thinks

		Msg(4002013); // [Riko] What's wrong?

		int sel = Choice(
			// [Choice 1] Are you from Belchero Orphanage?
			4002014,
			// [Choice 2] The legendary Riko?
			4002015
		);

		// C016 ---------------------------------------------------------------
		// [Choice 1] Are you from Belchero Orphanage?
		if(sel == 0)
		{
			Player.PlayAnim(0);
			Riko.PlayAnim(0).PlayAnim(4, bLoop: false);

			Msg(4002016); // [Riko] Yeah, that's right! I'm a Cave Raider who grew up at Belchero Orphanage!
			Msg(4002017); // [Riko] You too?

			// C018 -----------------------------------------------------------
			// The protagonist's character nods
			Adv.MsgClose();
			Player.PlayAnim(4, bLoop: false).WaitAnime();

			// C019 -----------------------------------------------------------
			Riko.StopAnim().PlayAnim(1).Facial("Idle.Surprise_One");

			Msg(4002018); // [Riko] That's amazing!

			// C020 -----------------------------------------------------------
			Riko.Facial("Idle.Happy");

			Msg(4002019); // [Riko] Meeting a kid from the same orphanage this deep in the Abyss is nothing short of a miracle!
		}
		// C021 ---------------------------------------------------------------
		// [Choice 2] The legendary Riko?
		else
		{
			Player.PlayAnim(0);

			Msg(4002020); // [Riko] Huh? The legend...

			// C022 -----------------------------------------------------------
			Riko.PlayAnim(7).Facial("Idle.Happy");

			Msg(4002021); // [Riko] Maybe, up on the surface, I've become a legend as a Cave Raider.!?

			// C023 -----------------------------------------------------------
			Riko.Facial("Idle.Normal");

			// The protagonist's character shakes their head left and right
			Adv.MsgClose();
			Player.PlayAnim(5, bLoop: false).WaitAnime();

			// C024 -----------------------------------------------------------
			Player.Facial("Idle.BitterSmile");
			Riko.PlayAnim(8).Facial("Idle.Surprise_One");

			Msg(4002022); // [Riko] "S-Strung up naked legend"...!

			// C025 -----------------------------------------------------------
			Riko.PlayAnim(3).Facial("Idle.Sad").NoLook();

			Msg(4002023); // [Riko] What the heck! I didn't want to go down in legend for something like that...

			// C026 -----------------------------------------------------------
			Riko.Facial("Idle.Angry");

			Msg(4002024); // [Riko] Muuu! It's gotta be Nat!

			// C027 -----------------------------------------------------------
			Riko.PlayAnim(0).Facial("Idle.Happy").LookAt(Player);

			Msg(4002025); // [Riko] How's he doing?
		}

		// C028 ---------------------------------------------------------------
		Player.PlayAnim(0).Facial("Idle.Normal");
		Riko.PlayAnim(0).Facial("Idle.Normal");

		Msg(4002026); // [Riko] ...Eh? What about Leader?

		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut();

		// C029 ---------------------------------------------------------------
		// Here, flashback-style, "the protagonist told Riko the Leader's story"
		// Perform that staging.
		// Using the background "Belchero Orphanage, classroom", display Jiruo alone.
		Ctrl.SwitchCamera(2, false);

		// Set to daytime
		int AbyssTime = GetAbyssTime();
		Adv.SetAbyssTimeAndReset(11, 0);
		Ctrl.SetLightColorToAllActor(FLinearColor(0.9f, 0.6f, 0.3f, 1.f));


		// Event background: black fill
		auto Pic1071 = Ctrl.SpawnPicture(1071).Show();

		pause(); pause(); Adv.FadeIn();

		Msg(4002027); // [Jiruo] Listen. When you have diarrhea, drink water.
		Msg(4002028); // [Jiruo] Also, eat even if you force it. Chew well.

		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1071);

		// Restore the time
		Adv.SetAbyssTimeAndReset(AbyssTime / 100, AbyssTime % 10);

		// C031 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.Facial("Idle.BitterSmile");
		Adv.ResumeEnvSound();
		pause(); pause(); Adv.FadeIn();

		Msg(4002029); // [Riko] Yeah, yeah! I used to hear that a lot too!

		// C032 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");

		Msg(4002030); // [Riko] There's as much water as we want here, so securing food is what matters.

		// C033 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C034 ---------------------------------------------------------------
		Msg(4002031); // [Riko] By the way,{NAME}. I'm looking for a companion I got separated from.
		Msg(4002032); // [Riko] He's a boy named Reg, dressed in a way that doesn't look like a Cave Raider. Have you seen him anywhere?

		// C036 ---------------------------------------------------------------
		// Protagonist shakes head left and right
		Adv.MsgClose();
		Player.PlayAnim(5, bLoop: false).WaitAnime();

		// C037 ---------------------------------------------------------------
		Riko.PlayAnim(2);

		Msg(4002033); // [Riko] I see... I'm sure they're looking for me, though.

		// C038 ---------------------------------------------------------------
		Riko.PlayAnim(0);

		// Protagonist, some kind of performance. Like talking to Riko.
		Adv.MsgClose();
		Player.PlayAnim(2).Facial("Idle.Talk");
		Adv.Wait(2.f);
		Player.PlayAnim(0).Facial("Idle.Normal");

		// C039 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");

		Msg(4002034); // [Riko] ...Huh? You'll help me search?

		// C040 ---------------------------------------------------------------
		Riko.PlayAnim(1).Facial("Idle.Happy");

		Msg(4002035); // [Riko] Thanks! I’m so grateful!

		// C041 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Happy_EyeOpen");

		Msg(4002036); // [Riko] I'm sure Reg is on this 4th Layer. Let's search every corner!

		// Accept quest: Adventure with Riko 1
		Adv.QuestOrders(82);

		// C042 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_RIKO, 2);

		// Delete Riko
		Adv.DestroyPreloadActor(TalkRiko);
		TalkRiko = nullptr;

		// MIA_4_039If To Ozen is in progress, delete Jiruo
		if(Chr4039_IsActive(1, 40)) Adv.DelEventSupporter();
		// Add Riko as a supporter
		Adv.AddEventSupporter(1);

		// Encyclopedia: Riko
		ReleaseCharacter( 10, 0);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_003 Character Quest arc: Whistle Girl
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_003_10Riko talks passionately about whistles
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Somewhere in the Abyss 4th Layer, Goblets of Giants
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 It is assumed this event occurs when the player moves there under player control.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(ADV)
	//-------------------------------------------------------------------------
	void Chr400310_C001_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Riko   = Ctrl.SpawnActor(10, "0010Riko", true, 1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C400310_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(20); // 4th Layer 1
		pause(); pause(); Adv.FadeIn();

		Msg(4003001); // [Riko] The humidity here is pretty bad, huh?

		// C002 ---------------------------------------------------------------
		// Display the protagonist's character and have them perform a nod.
		Adv.MsgClose();
		Ctrl.ExecSeq(SeqIn(Player, Riko), SeqLookAt(Riko, Player));
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C003 ---------------------------------------------------------------
		Riko.PlayAnim(18).NoLook();

		Msg(4003002); // [Riko] This, you see, is a Goblet of Giants... A Flat-Creeper produces it.

		// C004 ---------------------------------------------------------------
		Riko.PlayAnim(0);

		Msg(4003003); // [Riko] The scenery is blue because the steam this gives off mixes with the force field's light, apparently.

		// C005 ---------------------------------------------------------------
		Riko.PlayAnim(7).LookAt(Player);

		Msg(4003004); // [Riko] A Flat-Creeper, you see. The part supporting it is a different plant.

		// C006 ---------------------------------------------------------------
		Riko.Facial("Idle.SmugFace");

		Msg(4003005); // [Riko] The prey traps of this Flat-Creeper, spread out now, wither every 2000 years, but...
		Msg(4003006); // [Riko] Then the plants below race to grow and make a completely different landscape!

		Adv.OnEndEvent(true, true);

		// C008~(Play sequence)
		Chr400310_C008_Seq();
	}
	//-------------------------------------------------------------------------
	//	C008~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr400310_C008_Seq()
	{
/*
		Msg(4003007); // [Riko] Amazing... this is amazing... I actually made it this far...
		Msg(4003008); // [Riko] It's much... damper than what I saw in my dream.
		Msg(4003009); // [Riko] My voice's echo is so loud! Also, everything smells sour here.
		Msg(4003010); // [Riko] ...Hey,{NAME}?
		Msg(4003011); // [Riko] I've been a little curious, but why do you have 2 whistles?
		Msg(4003012); // [Riko] Did you keep your Red Whistle as a way to remember your training?
		Msg(4003013); // [Riko] Huh? That's not it...?
		Msg(4003014); // [Riko] Not your own Red Whistle, but your friend's whistle?
		Msg(4003015); // [Riko] What do you mean...?
		Msg(4003016); // [Riko] ...!!?
		Msg(4003017); // [Riko] Hey, doesn't this one have a five-star danger rating?
		Msg(4003018); // [Riko] No! Even fighting head-on, it's not an opponent we can beat!
		Msg(4003019); // [Riko] That thing reacts to loud sounds, so let's split into two groups and escape while blowing our whistles at each other!
		Msg(4003020); // [Riko] If it goes after you, you must hide and immediately stop blowing your whistle.
		Msg(4003021); // [Riko] If you can no longer hear the other's whistle, blow yours louder to draw that thing toward you.
		Msg(4003022); // [Riko] ...Got it?
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4003007, 4003022);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_4_003_10", 400310);

		// After sequence play Chr400310_C033_Adv to
	}
	//-------------------------------------------------------------------------
	//	C033~(ADV)
	//-------------------------------------------------------------------------
	void Chr400310_C033_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Riko   = Ctrl.SpawnActor(10, "0010Riko", true, 1.f);
		Riko.PlayAnimNo = 2;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C400311_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);

		// C033 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Player.PlayAnim(2, 0.f).Facial("Idle.Painful");
		Riko.Facial("Idle.Painful");

		//Splashing footsteps
		Adv.PlaySe(EEventSE::Foot_Water);
		Adv.Wait(0.2f);
		Adv.PlaySe(EEventSE::Foot_Water);
		Adv.Wait(1.0f);

		pause(); pause(); Adv.FadeIn(1.5f);
		Riko.LookAt(Player);

		Msg(4003023); // [Riko] *huff huff* It worked!

		// C034 ---------------------------------------------------------------
		Riko.PlayAnim(0);

		// Protagonist nods.
		Adv.MsgClose();
		Player.LookAt(Riko).PlayAnim(0).PlayAnim(4, bLoop: false).WaitAnime();

		// C035 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Riko.PlayAnim(0).Facial("Idle.Normal");

		Msg(4003024); // [Riko] At times like this, a whistle is handy. You can make a loud sound more easily than by shouting.

		// C036 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious
		Riko.PlayAnim(7).Facial("Idle.SmugFace");

		Msg(4003025); // [Riko] That's why all Cave Raiders came to carry whistles, and that became the symbol of Cave Raiders.
		Msg(4003026); // [Riko] They used to use cork-type ones, but they had the flaw that the sound gets quieter when wet...

		// C038 ---------------------------------------------------------------
		Player.Facial("Idle.BitterSmile");

		Msg(4003027); // [Riko] Now they use an improved whistle, so it can produce a stable volume.

		Player.PlayAnim(0);
		Riko.Facial("Idle.SmugFace_Close").LookAtCamera();

		Msg(4003028); // [Riko] And then, and then! Speaking of whistles...

		Adv.MsgClose();
		Player.PlayAnim(5, bLoop: false).NoLook();
		Adv.Wait(1.4f);
		Player.StopAnim(0.8f).PlayAnim(14);
		Adv.Wait(0.5f);
		Player.Facial("Idle.Sad_Close");
		Adv.Wait(1.f);

		// C040 ---------------------------------------------------------------
		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In().WaitAnime();

		Msg(4003029); // [Information] Riko's trivia knowledge continues on and on...

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_RIKO, 3);

		Adv.WarpPlayer(n"EvPos_C400311");

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_009 Character Quest arc: Cooking Girl 3
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_009_10Riko's home cooking, part 3
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer - *Undecided* (a place before the midpoint?)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 It is assumed this event occurs when the player moves there under player control.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(ADV)
	//-------------------------------------------------------------------------
	void Chr400910_C001_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Riko   = Ctrl.SpawnActor(10, "0010Riko", true, 1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C400910_C1");
		Ctrl.CreateSwitcher(2, 59, n"EvCam_C400910_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Riko, true);
		Riko.LookAt(Player);
		Adv.Wait(0.5f);
		Adv.PlayBgm(30); // Daily Life 3
		pause(); pause(); Adv.FadeIn();

		Msg(4009001); // [Riko] Actually...

		// C002 ---------------------------------------------------------------
		// Popup: Rare Fish Meat
		auto Pic2056 = Ctrl.SpawnPicture(2056, true).In(true);

		Riko.PlayAnim(7).Facial("Idle.SmugFace");

		Msg(4009002); // [Riko] It turns out one more of that thing was left...

		// C003 ---------------------------------------------------------------
		Riko.PlayAnim(1).Facial("Idle.Happy");

		Msg(4009003); // [Riko] Maybe I should make it into a hot pot?

		// C004 ---------------------------------------------------------------
		Pic2056.Out();
		Riko.PlayAnim(0).Facial("Idle.Happy_EyeOpen");

		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Happy").WaitAnime();

		// C005 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		Player.Facial("Idle.Happy_EyeOpen");
		Riko.Facial("Idle.Happy");

		int Food = 6614; // Rare fish sashimi
		// CookingSEof play
		PlayCookingSE(Food);
		Adv.Wait(3.f);

		// C006 ---------------------------------------------------------------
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
		Riko.PlayAnim(1);

		Msg(4009004); // [Riko] ...The sashimi was good too, but the hot pot is nice as well!

		// C007 ---------------------------------------------------------------
		// Protagonist nods and smiles.
		Adv.MsgClose();
		FoodPopup.Out();
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Player.PlayAnim(1).Facial("Idle.Happy");
		Adv.Wait(2.f);

		// C008 ---------------------------------------------------------------
		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In().WaitAnime();

		Msg(4009005); // [Information] Riko's home cooking was irredeemably delicious...

		// It would be good if a recipe can be obtained here.
		// -> Not limited to this event, when Riko's cooking is eaten,
		//  Basically, it would be good to obtain a recipe as a reward.

		// Unlock recipe: Rare fish hot pot
		FlagManReleaseRecipe(Food);

		// [Information] "{ITEM}"'s recipe obtained!
		MsgInfo = MIADatabase::GetEventMessage(9001033);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, Food);
		Adv.Msg(9001033, MsgInfo, LogParam: Food);

		// C009 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1012);

		Player.PlayAnim(0, 0.f).Facial("Idle.Normal");
		Riko.PlayAnim(0).Facial("Idle.Normal");

		Adv.TimeElapsed();

		Msg(4009006); // [Riko] By the way, this area looks safe, so I think we should camp here today.
		Msg(4009007); // [Riko] Usually I have Reg stretch out his arm, set a trap, and sleep, but...
		Msg(4009008); // [Riko] Today we have no choice but to take turns on watch while we nap.

		// C012 ---------------------------------------------------------------
		Adv.StopBgm(1.5f);
		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);

		// C013 ---------------------------------------------------------------
		Player.PlayAnim(2, 0.f).Facial("Idle.Angry");
		Riko.Facial("Idle.Angry");
		Adv.Wait(1.f);

		Adv.PlayBgm(36); // Terror
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(0.5f);

		Player.NoLook();
		Riko.NoLook();

		Msg(4009009); // [Riko] That primeval creature seems to be targeting us.

		// C014 ---------------------------------------------------------------
		Player.LookAt(Riko);
		Riko.PlayAnim(2).LookAt(Player);

		Msg(4009010); // [Riko] It's not attacking yet, but it could be looking for the opportunity.

		// C015 ---------------------------------------------------------------
		Riko.PlayAnim(13).NoLook();

		Msg(4009011); // [Riko] What should we do?

		// C016 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Normal").LookAt(Player);

		// The protagonist proposes a plan to Riko.
		Adv.MsgClose();
		Player.PlayAnim(16, bLoop: false).Facial("Idle.Angry_Talk").WaitAnime().Facial("Idle.Angry");

		// C017 ---------------------------------------------------------------
		Riko.PlayAnim(8).Facial("Idle.Surprise_One");

		Msg(4009012); // [Riko] Huh!? You mean distract that thing with a Sun Sphere and take it down in that opening?

		// C018 ---------------------------------------------------------------
		Riko.PlayAnim(2).Facial("Idle.Sad");

		Msg(4009013); // [Riko] A-Are you okay,\n{NAME}?

		// C019 ---------------------------------------------------------------
		// To reassure Riko, the protagonist gives an awkward smile and nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime().PlayAnim(7).Facial("Idle.SmugFace_Close");
//		Player.PlayAnim(4, bLoop: false).WaitAnime().PlayAnim(7).Facial("Idle.Happy");
		Adv.Wait(3.f);

		Adv.OnEndEvent(true, true);

		// C020~(Play sequence)
		Chr400910_C020_Seq();
	}
	//-------------------------------------------------------------------------
	//	C020~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr400910_C020_Seq()
	{
		// Riko throws a Sun Sphere and draws the primeval creature's attention.
		// Seizing that opening, the protagonist dashes out.

/*
		Msg(4006047); // [Riko] ...Hyah!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4006047, 4006047);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_4_009_10", 400910);

		// After sequence play Chr400910_C023_Adv to
	}
	//-------------------------------------------------------------------------
	//	C023~(ADV)
	//-------------------------------------------------------------------------
	void Chr400910_C023_Adv()
	{
		Adv.PlayBgm(31, 0.3f);	//Music playing in the sequence(Lowered volume)
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Riko   = Ctrl.SpawnActor(10, "0010Riko", true, 1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C400910_C1");
		Ctrl.CreateSwitcher(2, 59, n"EvCam_C400910_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);

		// C023 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Player.PlayAnim(2, 0.f).Facial("Idle.Angry");
		Riko.Facial("Idle.Surprise_One");
		pause(); pause(); Adv.FadeIn(1.5f);
		Adv.Wait(0.5f);

		Riko.LookAt(Player);

		Msg(4009014); // [Riko] Amazing! Are you really the same age as me?

		// C024 ---------------------------------------------------------------
		Player.PlayAnim(0).Facial("Idle.Normal").LookAt(Riko);
		Riko.Facial("Idle.Happy");

		Msg(4009015); // [Riko] Thanks,{NAME}!

		// C025 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);

		// C026 ---------------------------------------------------------------
		Adv.SetAbyssTimeAndReset(8, 0);

		// Bind to camera
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(2, Riko);

		Player.PlayAnim(24, 0.f).Facial("Idle.Sleep");
		Riko.PlayAnim(3).Facial("Idle.Sleep").NoLook();
		Ctrl.SwitchCamera(2, false);
		Adv.Wait(2.f);

		Adv.PlayBgm(31); // 3rd Layer 2

		pause(); pause(); Adv.FadeIn(1.f);

		Riko.PlayAnim(31,0.8f);
		Riko.PlayAnim(32,1.5f);
		Adv.Wait(1.f);

		Msg(4009016); // [Riko] Fuwaaah!
		Adv.MsgHide();

		// C027 ---------------------------------------------------------------
		// Bind to camera
		Player.Hide();
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);

		Ctrl.SwitchCamera(1, false);
		Player.PlayAnim(0, 0.f).Facial("Idle.Normal");
		Riko.PlayAnim(0,0.8f).Facial("Idle.Normal");
		Adv.Wait(0.5f);
		Ctrl.ExecSeq(SeqIn(Player, Riko), SeqLookAt(Riko, Player));

		Msg(4009017); // [Riko] Ah, morning!
		Player.Facial("Idle.Normal");

		Msg(4009018); // [Riko] Last night sure was terrible.

		// C028 ---------------------------------------------------------------
		Riko.Facial("Idle.Happy");

		Msg(4009019); // [Riko] We should definitely find Reg today!

		SetEvVal(EEventValue::CHR_RIKO, 11);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_010 Character Quest arc: Girl Meets Boy
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_010_10Reencounter a deadly primeval creature
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Somewhere in the Abyss 4th Layer, Goblets of Giants
	//			:↑MIA_4_003_10Occurs in almost the same place as Riko talks passionately about whistles.
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	It is assumed this event occurs when the player moves there under player control.
	//
	//	* This point and the point where the following event of Reg 5 occurs,
	//	 "While in sight of each other, unless you take the long way around
	//	 Please find and place a structure in the relationship of being unreachable.
	//	 MIA_4_015_10"Rescue Riko from a primeval creature"
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Chr401010_Seq()
	{
/*
		Msg(4010001); // [Riko] This thing again!
		Msg(4010002); // [Riko] You understand? With the whistle, same as before...
//		Msg(4010003); // [Riko] No!
		Msg(4010004); // [Riko] At this rate, I can't use the same trick as before!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4010001, 4010002);
		Adv.AddSequenceBacklog (4010004);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_4_010_10", 401010);

		// After sequence play Chr401010_BattleStart to
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//
	//	If needed, seal the map so you cannot leave this area.
	//
	//	Because they are set as dangerous primeval creatures, the battle clear condition is not "normal victory"
	//	but instead something like a set number of turns has passed or dealt the required damage,
	//	may need to be changed. Around here, the game design side's
	//	No problem if you set it however is convenient.
	//-------------------------------------------------------------------------
	void Chr401010_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();
		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.ReplayGameBgm(36);	//Terror

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_C401010");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();
		KillCount = 0;
		Adv.WarpPlayer(n"EvPos_C401011");
		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"EvPos_C401012"));

		SetEvVal(EEventValue::CHR_RIKO, 12);

		// Update event state
		UpdateEvent();

		ShowBossWall(n"BossField_C401010");

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_4_010_20Battle with the primeval creature ended
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Somewhere in the Abyss 4th Layer, Goblets of Giants
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when the battle with 2 primeval creatures ends.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr401020_C001_Seq()
	{
		if(!IsAliveAndIdle()) return;

		Adv.SequenceSetup(ESoundMode::KEEP, FadeOutSpeed: 0.25f);

		UnloadEnemiesLevel("_C401010");
/*
		Msg(4010005); // [Riko] Waaaaah!?
		Msg(4010006); // [Riko] Guh...! What should I do...!?
		Msg(4010007); // [???] Rikoooooooo!
		Msg(4010008); // [Riko] T-That was...
		Msg(4010009); // [Riko] It's the Incinerator! Reg's!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4010005, 4010009);

		// Play sequence
		Adv.DirectPlaySequence("SEQ_MIA_4_010_20", 401020);

		// After sequence play Chr401020_C009_Adv to
	}
	//-------------------------------------------------------------------------
	//	C009~(ADV)
	//-------------------------------------------------------------------------
	void Chr401020_C009_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Riko   = Ctrl.SpawnActor(10, "0010Riko", false, 1.f);
		auto RikoB  = Ctrl.SpawnActor(11, "0010Riko");
		Riko.PlayAnimNo = 0;
		RikoB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C401010_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, RikoB);

		// C009 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		RikoB.Facial("Idle.Surprise_One");
		pause(); pause(); Adv.FadeIn();
		RikoB.PlayAnim(2);
		Riko.LookAt(Player);

		Msg(4010010, 11); // [Riko] Again, Reg... saved me.

		// C010 ---------------------------------------------------------------
		RikoB.PlayAnim(0).Facial("Idle.Happy");

		Msg(4010011, 11); // [Riko] Just as I thought... Reg is like my prince on a white horse...

		// C011 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(RikoB));
		Riko.Facial("Idle.Normal");
		Ctrl.ExecSeq(SeqIn(Player, Riko), SeqIn(Riko, Player));

		Msg(4010012); // [Riko] We'll find Reg in the direction that the Incinerator was fired from!

		// C012 ---------------------------------------------------------------
		Riko.PlayAnim(2).Facial("Idle.Sad");

		Msg(4010013); // [Riko] If he fires that, Reg will lose consciousness for 2 whole hours...

		// C013 ---------------------------------------------------------------
		Riko.Facial("Idle.Angry");

		Msg(4010014); // [Riko] I have to find Reg quickly and help him!

		// C014 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Angry").WaitAnime();

		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_RIKO, 13);

		// Update event state
		UpdateEvent();
		Adv.WarpPlayer(n"EvPos_C401020");
		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"EvPos_C401021"));

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		// Here, player control becomes available.
		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_4_010_30Find Reg collapsed
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Somewhere in the Abyss 4th Layer, Goblets of Giants
	//			:↑MIA_4_015_10Occurs in almost the same place as Rescue Riko from a primeval creature.
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event is assumed to occur when you examine the collapsed Reg on this map.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Chr401030_Seq()
	{
		Adv.OnBeginEvent(false, true, true, true);

		// Settle quest: Adventure with Riko 3
		Adv.QuestClear(87);

		Adv.OnEndEvent(false, true);
/*
		Msg(4010015); // [Riko] Reg!
		Msg(4010016); // [Riko] I finally found you...
		Msg(4010017); // [Riko] Just as I thought, he's unconscious. I have to protect him until Reg wakes up...!
//		Msg(4010018); // [Riko] Let’s set up camp somewhere safe!
		Msg(4010019); // [Riko] Got it?
		Msg(4010020); // [Riko] Reg won't wake up for two hours...
		Msg(4010021); // [Riko] We have to defend Reg together!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4010015, 4010017);
		Adv.AddSequenceBacklogs(4010019, 4010021);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_4_010_30", 401030);

		// After sequence play Sub401030_BattleStart to
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Chr401030_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.ReplayGameBgm(9);	// generic battle

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_C401030");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();
		KillCount = 0;

		SetEvVal(EEventValue::CHR_RIKO, 14);

		// Encyclopedia: Reg
		ReleaseCharacter( 20, 0);

		// Update event state
		UpdateEvent();

		Adv.WarpPlayer(n"EvPlayer_C401030");

		ShowBossWall(n"BossField_C401030");

		Adv.OnEndEvent(false, true);

		Adv.OnBeginEvent(false, true, true, true);
		Adv.ShowParty();
		pause(); pause(); Adv.FadeIn();

		// Accept quest: Adventure with Riko 4
		Adv.QuestOrders(91);

		Adv.OnEndEvent(false);
	}
	//*************************************************************************
	//	MIA_4_010_40Continue guarding the collapsed Reg
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer, somewhere in the Goblets of Giants (where camp was pitched)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: In some form, count in-game elapsed time, and at about half the set time,
	//	 This event is expected to occur.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Chr401040_Seq()
	{
		if(!IsAliveAndIdle()) return;

		Adv.SequenceSetup(FadeOutSpeed: 0.25f);

		UnloadEnemiesLevel("_C401030");
/*
		Msg(4010022); // [Riko] He still hasn't woken up. The two of us have to protect Reg like this!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklog(4010022);

		// Play sequence
		Adv.DirectPlaySequence("SEQ_MIA_4_010_40", 401040);

		// After sequence play Chr401040_BattleStart to
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Chr401040_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_C401040");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();
		KillCount = 0;

		SetEvVal(EEventValue::CHR_RIKO, 15);

		// Update event state
		UpdateEvent();

		Adv.WarpPlayer(n"EvPlayer_C401040");

		ShowBossWall(n"BossField_C401040");

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_4_010_50Collapsed Reg wakes up
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer, somewhere in the Goblets of Giants (where camp was pitched)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: In some form, count the passage of in-game time, and having kept protecting Reg,
	//	 that situation occurs. When the clear conditions are met, this event
	//	 It is assumed that it will occur.
	//*************************************************************************
	void Chr401050_Adv()
	{
		if(!IsAliveAndIdle()) return;

		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		UnloadEnemiesLevel("_C401040");

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Riko   = Ctrl.SpawnActor(10, "0010Riko", false, -1.f);
		auto Reg    = Ctrl.SpawnActor(20, "0020Reg" , false,  1.f);
		auto RikoB  = Ctrl.SpawnActor(11, "0010Riko", false, -1.f, false);
		Player.OffsetYaw = -15.f;
		Riko.PlayAnimNo = 0;
		RikoB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C401030_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(1, RikoB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(35); // sadness
		
		pause(); pause(); Adv.FadeIn();
		Riko.LookAt(Reg);
		RikoB.LookAt(Player);

		// Settle quest: Adventure with Riko 4
		Adv.QuestClear(91);

		Msg(4010023); // [Reg] Ugh...

		// C002 ---------------------------------------------------------------
		Reg.PlayAnim(3, 0.f).Facial("Idle.Sleep");
		Ctrl.ExecSeq(SeqIn(Reg));

		Reg.PlayAnim(0).PlayAnim(8, bLoop: false).Facial("Idle.Surprise_One");

		Msg(4010024); // [Reg] Wh... where is this...?

		// C003 ---------------------------------------------------------------
		Reg.StopAnim().Facial("Idle.Normal");

		Riko.PlayAnim(22).Facial("Idle.Happy");
		Ctrl.ExecSeq(SeqIn(Riko, Reg), SeqLookAt(Reg, Player));
		
		Msg(4010025); // [Riko] Reg!

		// C004 ---------------------------------------------------------------
		Reg.Facial("Idle.Surprise_One");

		Msg(4010026); // [Reg] Riko...!

		// C005 ---------------------------------------------------------------
		Reg.Facial("Idle.Normal");
		Riko.PlayAnim(0);

		Msg(4010027); // [Riko] Reg, you saved us with your Incinerator!

		// C006 ---------------------------------------------------------------
		Adv.PlayBgm(35); // sadness

		Riko.Facial("Idle.Happy_EyeOpen");
		Reg.PlayAnim(2).Facial("Idle.Happy");

		Msg(4010028); // [Reg] Thank goodness...

		// C007 ---------------------------------------------------------------
		Reg.Facial("Idle.Normal");

		Msg(4010029); // [Reg] It wasn't just Riko; a Cave Raider's figure was beside her, so I believed they would take care of the rest.

		// C008 ---------------------------------------------------------------
		Riko.PlayAnim(17, bLoop: false).Facial("Idle.Happy");

		Msg(4010030); // [Riko] Uh-huh. I'm so happy you're back, Reg...

		// C009 ---------------------------------------------------------------
		Reg.PlayAnim(4, bLoop: false).Facial("Idle.Sad_Close").WaitAnime();
		Reg.PlayAnim(3);

		Msg(4010031); // [Reg] Me too... I didn't feel alive the whole time.
		Msg(4010032); // [Reg] I thought I might never see Riko again...

		// C011 ---------------------------------------------------------------
		Reg.PlayAnim(2);

		Msg(4010033); // [Reg] *sniff*... *sniff*...

		Riko.StopAnim().PlayAnim(2).Facial("Idle.Happy_EyeOpen");

		Msg(4010034); // [Riko] Don't cry, Reg! I'm safe!

		// C013 ---------------------------------------------------------------
		Adv.StopBgm();
		Ctrl.ExecSeq(SeqOut(Riko));
		RikoB.Facial("Idle.Normal");
		Reg.PlayAnim(0).Facial("Idle.Normal");
		Ctrl.ExecSeq(SeqIn(Player, Reg), SeqIn(RikoB, Player), SeqLookAt(Reg, Player));
		Adv.PlayBgm(28); // Daily life 1

		Msg(4010035, 11); // [Riko] ...Hey, Reg.\n{NAME}I'll introduce.

		// C014 ---------------------------------------------------------------
		RikoB.LookAt(Reg);

		Msg(4010036, 11); // [Riko] You were searching for Reg with me the whole time.

		// C015 ---------------------------------------------------------------
		RikoB.PlayAnim(13).Facial("Idle.Painful").NoLook();

		Msg(4010037, 11); // [Riko] ...Wait, that!?!?

		// C016 ---------------------------------------------------------------
		Player.Facial("Idle.Surprise_One").LookAt(RikoB);
		RikoB.PlayAnim(0).Facial("Idle.Normal");
		Reg.LookAt(RikoB);

		Msg(4010038, 11); // [Riko] I feel like I said the same thing before!

		// C017 ---------------------------------------------------------------
		Player.Facial("Idle.BitterSmile");
		RikoB.LookAt(Reg);

		Msg(4010039, 11); // [Riko] Did we already do introductions?
		Reg.PlayAnim(3);
		Msg(4010040); // [Reg] No, Riko. I've only just met them now, though.

		// C019 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Reg.PlayAnim(0);
		RikoB.PlayAnim(13);

		Msg(4010041, 11); // [Riko] That's odd...

		// C020 ---------------------------------------------------------------
		RikoB.PlayAnim(2).Facial("Idle.Surprise_One");

		Msg(4010042, 11); // [Riko] Oh, right! The mirage time at the Garden of the Flowers of Fortitude...!
		Reg.PlayAnim(5, bLoop: false).WaitAnime();
		Msg(4010043); // [Reg] I don’t know what’s going on, but...

		// C022 ---------------------------------------------------------------
		RikoB.PlayAnim(0).Facial("Idle.Normal");

		Player.LookAt(Reg);
		Reg.PlayAnim(1).Facial("Idle.Happy").LookAt(Player);

		Msg(4010044); // [Reg] I'm Reg. Nice to meet you,{NAME}!

		// C023 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Normal");

		Msg(4010045); // [Reg] The Cave Raider who was beside Riko back then was you.

		// C024 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C025 ---------------------------------------------------------------
		Adv.BlackFadeOut(1.f);

		// C026 ---------------------------------------------------------------
		Player.OffsetYaw = 0.f;
		Player.SetPos(-1, true);
		Riko.SetPos(1, true).Show();
		Reg.SetPos(1, false);
		RikoB.Hide();

		Player.LookAt(Riko, true);
		Riko.LookAt(Player).PlayAnim(0);
		Reg.LookAt(Player, true);
		Adv.Wait(2.f);

		Adv.PlayBgm(38); // for the sub-eventBGM
		pause(); pause(); Adv.FadeIn(1.f);

		Reg.PlayAnim(4, bLoop: false).WaitAnime();
		Msg(4010046); // [Reg] ...You've really looked after Riko all this time. Thank you.

		Reg.PlayAnim(1);
		Riko.PlayAnim(2);
		Msg(4010047); // [Riko] Hey,{NAME}. Are you really going to part with us here?

		// C028 ---------------------------------------------------------------
		// Nodding protagonist
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Reg.PlayAnim(0);

		// C029 ---------------------------------------------------------------
		Riko.PlayAnim(15).Facial("Idle.Sad");
		Reg.PlayAnim(3);

		Msg(4010048); // [Riko] I see... It's sad, but it can't be helped.

		// C030 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Normal");
		Reg.PlayAnim(0);

		Msg(4010049); // [Riko] Well then, let's meet again someday, somewhere in the Abyss!

		// C031 ---------------------------------------------------------------
		Riko.PlayAnim(18).Facial("Idle.Happy");
		Reg.PlayAnim(4, bLoop: false).WaitAnime();
		Reg.Facial("Idle.Happy");

		Msg(4010050); // [Riko] We're connected by the Abyss, after all!

		// C032 ---------------------------------------------------------------
		// Nods, then laughs.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Happy").WaitAnime();
		Riko.PlayAnim(0);
		
		// C033 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// "Riko" cleared
		SetEvFlag(EEventFlag::CLEAR_CHR_RIKO);
		EvCleared(EEventValue::CHR_RIKO);

		// No.08 Connected by the Abyss [Cleared Riko's episode]
		ULibUtilities::UnlockAchievement(8);

		// Delete Riko and Reg
		Adv.DestroyPreloadActor(TalkRiko);
		Adv.DestroyPreloadActor(TalkReg);
		TalkRiko = TalkReg = nullptr;

		// Remove Riko from supporters
		Adv.DelEventSupporter();

		// MIA_4_039To Ozen in progress
		if(Chr4039_IsActive(1, 40))
		{
			// Make Jiruo a supporter
			Adv.AddEventSupporter(3);
		}

		Adv.WarpPlayer(n"EvPlayer_C401520");

		// Update event state
		UpdateEvent();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		// Player control becomes available here, and the series of quests is completed.
		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_011 Character quest arc: Reg 1
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_011_10Encounter with the cloaked boy
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Somewhere in the Abyss 4th Layer, Goblets of Giants (second half assumed)
	//			: ↑ It needs to be kept a little away from where Riko-related events occur.
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When you talk to the Reg placed on this map,
	//	 This event is expected to occur.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Reg conversation
	//-------------------------------------------------------------------------
	void Chr401110_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Reg    = Ctrl.SpawnActor(20, "0020Reg");

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C400310_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam_S301210_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(2, Player);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Reg.Facial("Idle.Angry");
		pause(); pause(); Adv.FadeIn();

		Reg.PlayAnim(5, bLoop: false).WaitAnime();
		Reg.PlayAnim(2);

		Msg(4011001); // [Cloaked Boy] ...Damn it! What a failure!

		// C002 ---------------------------------------------------------------
		// - From the brink of the Flat-Creeper, Reg falls.
		Adv.MsgClose();
		Adv.PlayBgm(31); // Heroic
		Adv.BlackFadeOut(1.5f);

		auto Pic1076 = Ctrl.SpawnPicture(1076, true).Show();	//Add one image
		pause(); pause(); Adv.FadeIn(1.5f);

		Adv.Wait(1.5f);

		auto Pic1027 = Ctrl.SpawnPicture(1027, true).Show();
		Ctrl.DestroyPicture(Pic1076);
		pause(); pause(); Adv.FadeIn(1.5f);

		Adv.Wait(1.5f);

		// C003 ---------------------------------------------------------------
		// - Riko is peering down into it from above.
		// - Reg extends his arm but slips without grabbing the edge.
		// (Not using a dynamic depiction)
		auto Pic1028 = Ctrl.SpawnPicture(1028, true).In().WaitAnime();
		Ctrl.DestroyPicture(Pic1027);
		Adv.Wait(1.5f);
		auto Pic1038 = Ctrl.SpawnPicture(1038, true).In().WaitAnime();
		Ctrl.DestroyPicture(Pic1028);
		Adv.Wait(1.5f);

		// C004 ---------------------------------------------------------------
		// - Reg keeps falling as is.
		auto Pic1029 = Ctrl.SpawnPicture(1029, true).In().WaitAnime();
		Ctrl.DestroyPicture(Pic1038);
		Adv.Wait(1.0f);

		Adv.BlackFadeOut(1.5f);

		// C005 ---------------------------------------------------------------
		Reg.Facial("Idle.Normal");
		Pic1029.Hide();

		pause(); pause(); Adv.FadeIn(1.5f);

		Msg(4011002); // [Cloaked Boy] It seems we've fallen quite far down.

		// C006 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Sad");

		Msg(4011003); // [Cloaked Boy] I can't hear Riko's voice either...

		// C007 ---------------------------------------------------------------
		Reg.Facial("Idle.Normal");

		Msg(4011004); // [Cloaked Boy] No. If you shout, you'll draw primeval creatures' attention. So Riko is just staying quiet?

		// C008 ---------------------------------------------------------------
		Reg.PlayAnim(2).Facial("Idle.Angry");

		Msg(4011005); // [Cloaked Boy] Ah, damn it! If I don't join up soon, Riko will...

		Reg.PlayAnim(0).PlayAnim(16, bLoop: false).Facial("Idle.Shout");

		Msg(4011006); // [Cloaked Boy] Rikooo! Rikooooooo!

		// C010 ---------------------------------------------------------------
		// Pause

		// C011 ---------------------------------------------------------------
		Reg.StopAnim().PlayAnim(17).Facial("Idle.Angry");

		Msg(4011007); // [Cloaked Boy] Mmm...! Are they not within earshot?!?

		// C012 ---------------------------------------------------------------
		Reg.Facial("Idle.Sad");

		Msg(4011008); // [Cloaked Boy] If Riko were left all alone somewhere like the 4th Layer, what would happen...

		// C013 ---------------------------------------------------------------
		Reg.PlayAnim(16).Facial("Idle.Shout");

		Msg(4011009); // [Cloaked Boy] Rikooo!

		// C014 ---------------------------------------------------------------
		// Only the background is visible
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		// Running away at a dashSE
		auto AudioComp = Adv.PlaySe(EEventSE::Reg_Run_Water);
		Adv.Wait(3.f);
		if(AudioComp != nullptr) AudioComp.FadeOut(0.2f, 0.f);

		// C015 ---------------------------------------------------------------
		// White flash

		Reg.SetPos(1.f);
		Ctrl.BindSwitcher(2, Reg);
		Adv.PlayBgm(41); // for field 1
		Ctrl.SwitchCamera(2, false);

		// Thud!SE
		Adv.PlaySe(EEventSE::Reg_Collision);

		Player.Facial("Idle.Surprise_One");
		Reg.PlayAnim(3, 0.f).Facial("Idle.Painful");

		Player.LookAt(Reg, true);
		Reg.LookAt(Player, true);

		// C016 ---------------------------------------------------------------
		pause(); pause(); Adv.FadeIn();

		Msg(4011010); // [Cloaked Boy] I-I'm sorry...! I wasn't looking ahead...

		// C017 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Reg.PlayAnim(0).Facial("Idle.Normal");

		Msg(4011011); // [Cloaked Boy] Hm? Are you a Cave Raider?

		// C018 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C019 ---------------------------------------------------------------
		Reg.Facial("Idle.Surprise_One");

		Msg(4011012); // [Cloaked Boy] I'm surprised...!

		// C020 ---------------------------------------------------------------
		Reg.Facial("Idle.Normal");

		Adv.PlayBgm(28); // Daily life 1

		Msg(4011013); // [Cloaked Boy] I didn't think kids other than us would be raiding this far down!
		Msg(4011014); // [Reg] I'm Reg. What's your name?

		Adv.MsgClose();
		Player.PlayAnim(26, bLoop: false).Facial("Idle.Talk").WaitAnime();
//		Adv.Wait(3.f);
		Player.StopAnim().Facial("Idle.Normal");

		Msg(4011015); // [Reg] ......{NAME}\nis that what you're called.
		Msg(4011016); // [Reg] Nice to meet you,{NAME}.

		// C024 ---------------------------------------------------------------
		Reg.PlayAnim(5, bLoop: false).Facial("Idle.Angry");

		Msg(4011017); // [Reg] ...No! There was no time to slowly introduce myself!!!

		// C025 ---------------------------------------------------------------
		Reg.StopAnim().PlayAnim(2);

		Msg(4011018); // [Reg] Have you seen a girl Cave Raider about the same age around here?!?
		Msg(4011019); // [Reg] Her name is Riko!

		// C027 ---------------------------------------------------------------
		// Protagonist shakes head left and right
		Adv.MsgClose();
		Player.PlayAnim(5, bLoop: false).WaitAnime();

		// C028 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Normal");

		Msg(4011020); // [Reg] I-I see... Riko is my companion.
		Msg(4011021); // [Reg] I got separated a little while ago, but I just can't find her!

		// C030 ---------------------------------------------------------------
		Reg.PlayAnim(3).Facial("Idle.Painful");

		Msg(4011022); // [Reg] Aaaah! I have to find them quickly...!

		Adv.MsgClose();
		Player.PlayAnim(2).Facial("Idle.Talk");
		Adv.Wait(2.f);
		Player.PlayAnim(0).Facial("Idle.Normal");

		Reg.PlayAnim(0).Facial("Idle.Normal");

		Msg(4011023); // [Reg] Huh!?\nYou'll help look for Riko too?

		// C032 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C033 ---------------------------------------------------------------
		Reg.PlayAnim(2);

		Msg(4011024); // [Reg] Thank you...! She surely hasn't left this 4th Layer!
		Msg(4011025); // [Reg] Let's search every inch of the 4th Layer!

		// Accept quest: Irredeemable Companion 1
		Adv.QuestOrders(92);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_REG, 1);

		// * From here on, Reg accompanies as a supporter.
		//  If the supporter slots are full, by a system-side process or the like,
		//  I want the user to do a process such as removing anyone other than Reg.

		// MIA_4_039If To Ozen is in progress, delete Jiruo
		if(Chr4039_IsActive(1, 40)) Adv.DelEventSupporter();
		// Add Reg as a supporter
		Adv.AddEventSupporter(2);
		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"EvPos_C401110"));

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_012 Character quest arc: Reg 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_012_10Reg gets lost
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
	//	ADV
	//-------------------------------------------------------------------------
	void Chr401210_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Riko0  = Ctrl.SpawnActor( 10, "0010Riko",   true,   1.f);
		auto Riko1  = Ctrl.SpawnActor( 11, "0011Riko",   true,   1.f);
		auto Reg    = Ctrl.SpawnActor( 20, "0020Reg",    true,   1.f);
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy", false, -1.f);
		auto Nat    = Ctrl.SpawnActor(160, "0161Nat",    false,  1.f);
		Riko0.PlayAnimNo = 0;
		Riko1.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C401210_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvPos99");
		Ctrl.CreateSwitcher(3, 10, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(2, Riko0);
		Ctrl.BindSwitcher(3, Riko1);
		Ctrl.BindSwitcher(3, Shiggy);
		Ctrl.BindSwitcher(3, Nat);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Reg.PlayAnim(3, 0.f).Facial("Idle.Painful");
		pause(); pause(); Adv.FadeIn();

		Msg(4012001); // [Reg] I'm lost...

		// C003 ---------------------------------------------------------------
		// Protagonist, surprised
		Player.PlayAnim(2, 0.f).Facial("Idle.Surprise_One");
		Ctrl.ExecSeq(SeqIn(Player, Reg));

		// C004 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Angry").LookAt(Player);

		Msg(4012002); // [Reg] B-But it's okay!

		// C005 ---------------------------------------------------------------
		Player.PlayAnim(0).Facial("Idle.Normal");
		Reg.PlayAnim(2).Facial("Idle.Happy");

		Msg(4012003); // [Reg] For times like this, there's something Riko taught me!

		// C006 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut();

		Reg.SetPos(-1.f);
		Ctrl.BindSwitcher(2, Reg);
		Ctrl.SwitchCamera(2, false);

		// Set to daytime
		int AbyssTime = GetAbyssTime();
		Adv.SetAbyssTimeAndReset(11, 0);
		Ctrl.SetLightColorToAllActor(FLinearColor(0.9f, 0.6f, 0.3f, 1.f));

		Reg.LookAt(Riko0, true).PlayAnim(0, 0.f).Facial("Idle.Normal");
		Riko0.LookAt(Reg);

		// Event background: Lost Forest
		auto Pic1030 = Ctrl.SpawnPicture(1030).Show();
		Adv.Wait(0.5f);

		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn();

		Msg(4012004); // [Riko] These leaves sure are huge...
		Msg(4012005); // [Reg] Yeah, the smell of greenery got even stronger too.
		Msg(4012006); // [Reg] But it's good for hiding, though I can't see my surroundings at all.

		// C009 ---------------------------------------------------------------
		Riko0.PlayAnim(7).Facial("Idle.SmugFace");

		Msg(4012007); // [Riko] Listen, Reg. This tree is big, but it's kin to the Amagiri.

		// C010 ---------------------------------------------------------------
		Riko0.PlayAnim(0).Facial("Idle.Normal");

		Msg(4012008); // [Reg] Amagiri?

		// C011 ---------------------------------------------------------------
		Riko0.Facial("Idle.Happy");

		Msg(4012009); // [Riko] Yeah! Here, look!

		// C012 ---------------------------------------------------------------
		// Event background: Amagiri
		auto Pic1031 = Ctrl.SpawnPicture(1031, true).In();

		Msg(4012010); // [Riko] Amagiri sprouts, you see. They always face the north of the Abyss.
		Msg(4012011); // [Riko] In the same way. The branches always point toward the center of the Abyss.
		Msg(4012012); // [Reg] Oh?
		Msg(4012013); // [Riko] Because it's reliable when you can't see around you.
		Msg(4012014); // [Riko] It's been said since long ago that if you get lost, follow the Amagiri.
		Msg(4012015); // [Reg] Haaah... You look kind of smart, Riko.

		// C017 ---------------------------------------------------------------
		Riko0.Facial("Idle.Normal");
		Pic1031.Out();

		Msg(4012016); // [Reg] It's a huge difference from when we were on the surface (Orth).

		// C018 ---------------------------------------------------------------
		Riko0.PlayAnim(1).Facial("Idle.Happy");

		Msg(4012017); // [Riko] Hehe...

		// C019 ---------------------------------------------------------------
		Riko0.PlayAnim(13).Facial("Idle.Normal").NoLook();

		Msg(4012018); // [Riko] Huh? I’m being praised, right?

		// C020 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1030);
		Ctrl.DestroyPicture(Pic1031);

		// Restore the time
		Adv.SetAbyssTimeAndReset(AbyssTime / 100, AbyssTime % 10);

		// C021 ---------------------------------------------------------------
		Reg.SetPos(0.f);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.SwitchCamera(1, false);
		Player.Hide();
		Reg.Facial("Idle.Surprise_One").NoLook(true);
		Adv.ResumeEnvSound();
		pause(); pause(); Adv.FadeIn();

		Msg(4012019); // [Reg] ...Hm?

		// C022 ---------------------------------------------------------------
		Reg.PlayAnim(2).Facial("Idle.Normal");

		Msg(4012020); // [Reg] So, where does the Amagiri we're relying on grow... is that it?

		// C023 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Painful");

		Msg_(4012021);// [Reg] ......

		// C024 ---------------------------------------------------------------
		Reg.PlayAnim(2).Facial("Idle.Angry");

		Msg(4012022); // [Reg] Oh no! There's no amagiri nearby!

		int sel = Choice(
			// [Choice 1] I'll follow Senior Riko's example!
			4012023,
			// [Choice 2] You're a robot, Reg!
			4012024
		);

		// [Choice 1]
		// Follow Riko's example!
		if(sel == 0)
		{
			Reg.PlayAnim(0).Facial("Idle.Surprise_One");

			Msg(4012025); // [Reg] ...Follow Senior Riko's example?

			Reg.Facial("Idle.Normal");

			Msg(4012026); // [Reg] True, Riko was always calm while cave raiding...
			Msg(4012027); // [Reg] But how do you know Riko?
		}
		// [Choice 2]
		// You're a robot, Reg!
		else if(sel == 1)
		{
			Reg.PlayAnim(0).Facial("Idle.Normal");

			Msg(4012028); // [Reg] Just as you say, I am a robot.
			Msg(4012029); // [Reg] Why do you know about that?
		}

		// C032 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);
		Adv.StopBgm();

		Player.SetPos(-1.f).Show();
		Reg.SetPos(1.f);
		Player.LookAt(Reg, true);
		Reg.LookAt(Player, true).PlayAnim(0, 0.f).Facial("Idle.Surprise_One");

		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.f);

		Reg.PlayAnim(2);

		Msg(4012030); // [Reg] ...What! You were a Cave Raider from Belchero Orphanage too?!?

		// C033 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Normal");

		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C034 ---------------------------------------------------------------
		Msg(4012031); // [Reg] I see. And so, about me and Riko...
		Msg(4012032); // [Reg] It's true that I'm a robot. But I still get lost and panic all the time.

		// C036 ---------------------------------------------------------------
		Reg.PlayAnim(3);

		Msg(4012033); // [Reg] I dove into the Abyss with Riko because I wanted to know where I came from and what my purpose is...

		// C037 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut();

		// C038 ---------------------------------------------------------------
		Reg.SetPos(-1.f);
		Ctrl.BindSwitcher(3, Reg);
		Ctrl.SwitchCamera(3, false);

		// Set to daytime
		AbyssTime = GetAbyssTime();
		Adv.SetAbyssTimeAndReset(11, 0);
		Ctrl.SetLightColorToAllActor(FLinearColor(0.9f, 0.6f, 0.3f, 1.f));

		Reg.LookAt(Riko1, true).PlayAnim(0, 0.f);
		Riko1.LookAt(Reg);

		// Event background: Riko's room
		auto Pic1032 = Ctrl.SpawnPicture(1032).Show();
		Adv.Wait(0.5f);

		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn();

		Msg(4012034, 11); // [Riko] ...As long as a Cave Raider is human, there's no way to escape the Curse of the Abyss.

		// C041 ---------------------------------------------------------------
		Riko1.PlayAnim(2);

		Msg(4012035, 11); // [Riko] So if you're a robot, the Curse doesn't bother you, right?!!

		// C040 ---------------------------------------------------------------
		Riko1.Facial("Idle.Happy");

		Msg(4012036, 11); // [Riko] In other words, Reg came from the bottom of the Abyss!!!

		// C041 ---------------------------------------------------------------
		Reg.PlayAnim(4, bLoop: false).Facial("Idle.Happy_EyeOpen");

		Msg(4012037); // [Reg] That does make sense, but...

		// C042 ---------------------------------------------------------------
		Reg.StopAnim().Facial("Idle.Sad");

		Msg(4012038); // [Reg] But... then what am I...

		// C043 ---------------------------------------------------------------
		Reg.Facial("Idle.Normal");

		Msg(4012039); // [Reg] I wonder what I came all the way to the surface to do?

		// C044 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Reg), SeqOut(Riko1));
		Riko1.PlayAnim(0).Facial("Idle.Happy_EyeOpen");
		Ctrl.ExecSeq(SeqIn(Shiggy, Ctrl.LookAtCamera()), SeqIn(Nat, Ctrl.LookAtCamera()));

		Shiggy.PlayAnim(15).Facial("Idle.Angry").NoLook();

		Msg(4012040); // [Shiggy] Hmm, indeed.
		Msg(4012041); // [Nat] I wonder what it is?

		// C046 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Shiggy), SeqOut(Nat));

		Ctrl.ExecSeq(SeqIn(Reg, Riko1), SeqIn(Riko1, Reg));

		Msg(4012042, 11); // [Riko] Maybe you're a messenger of peace?

		// C047 ---------------------------------------------------------------
		Riko1.PlayAnim(13).Facial("Idle.Normal").NoLook();

		Msg(4012043, 11); // [Riko] Nah, you have the power to melt through petrified trees...
		Msg(4012044, 11); // [Riko] And a body that wasn't hurt by fire or blades...

		// C049 ---------------------------------------------------------------
		Riko1.PlayAnim(2).Facial("Idle.SmugFace");

		Msg(4012045, 11); // [Riko] I know!

		// C050 ---------------------------------------------------------------
		Riko1.LookAt(Reg);
		Reg.PlayAnim(2);

		Msg(4012046, 11); // [Riko] Maybe Reg was an attack robot who came to invade the surface!

		// C051 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Reg), SeqOut(Riko1));
		Reg.PlayAnim(0, 0.f);
		Riko1.PlayAnim(1).Facial("Idle.Normal");
		Shiggy.PlayAnim(0, 0.f).Facial("Idle.Normal");
		Nat.Facial("Idle.Amazed");
		Ctrl.ExecSeq(SeqIn(Shiggy, Ctrl.LookAtCamera()), SeqIn(Nat, Ctrl.LookAtCamera()));

		Nat.PlayAnim(5, bLoop: false);

		Msg(4012047); // [Nat] Come on, now.

		// C052 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Shiggy), SeqOut(Nat));
		Ctrl.ExecSeq(SeqIn(Reg, Riko1), SeqIn(Riko1, Reg));

		Msg(4012048, 11); // [Riko] But to save a lovely girl, he uses an attack meant for invasion, and loses all his energy and his memories...
		Msg(4012049, 11); // [Riko] And then you got rescued by us, and we started communicating...

		// C054 ---------------------------------------------------------------
		Riko1.PlayAnim(6).Facial("Idle.Happy").NoLook();

		Msg(4012050, 11); // [Riko] That’s right! I awakened to people’s kindness!

		// C055 ---------------------------------------------------------------
		Reg.PlayAnim(3).Facial("Idle.Amazed");

		Msg(4012051); // [Reg] That imagination of yours is irredeemable.
		Msg_(4012052); // [Reg] (After being treated like that, how could one become kind...)

		// C057 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1032);

		// Restore the time
		Adv.SetAbyssTimeAndReset(AbyssTime / 100, AbyssTime % 10);

		// C058 ---------------------------------------------------------------
		Reg.SetPos(1.f);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.SwitchCamera(1, false);

		Player.LookAt(Reg, true);
		Reg.LookAt(Player, true).PlayAnim(0, 0.f).Facial("Idle.Painful");
		Adv.ResumeEnvSound();
		pause(); pause(); Adv.FadeIn();
		Reg.PlayAnim(5, bLoop: false);

		Msg(4012053); // [Reg] ...I still haven't regained my own memories.

		// C059 ---------------------------------------------------------------
		Reg.StopAnim().PlayAnim(2).Facial("Idle.Normal");

		Msg(4012054); // [Reg] Anyway, I have to find Riko and join up as soon as possible!

		// C060 ---------------------------------------------------------------
		Reg.PlayAnim(0);

		Msg(4012055); // [Reg] You seem to have more cave raiding experience than I do.

		// C061 ---------------------------------------------------------------
		Reg.PlayAnim(2);

		Msg(4012056); // [Reg] You take the lead!

		// C062 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_REG, 2);

		Adv.WarpPlayer(n"EvPlayer_C401210");
		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"EvReg_C401210"));

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_013 Character quest arc: Reg 3
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_013_10Meal break with Reg
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer - *Undecided*
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 It is assumed this event occurs when the player moves there under player control.
	//*************************************************************************
	void Chr401310_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Reg    = Ctrl.SpawnActor(20, "0020Reg");

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C401310_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Reg);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Reg.PlayAnim(8, bLoop: false).Facial("Idle.Sad").NoLook(true);
		pause(); pause(); Adv.FadeIn();

		Msg(4013001); // [Reg] ...Riko...

		Reg.StopAnim().PlayAnim(3).Facial("Idle.Painful");

		Msg(4013002); // [Reg] Where on earth are they?!!?

		// C003 ---------------------------------------------------------------
		Adv.MsgClose();
		Ctrl.ExecSeq(SeqOut(Reg));
		Reg.SetPos(1.f);
		Player.PlayAnim(10, bLoop: false).Facial("Idle.Talk");
		Reg.Facial("Idle.Sad");
		Ctrl.ExecSeq(SeqIn(Player, Reg), SeqIn(Reg, Player));
		Adv.Wait(2.f);
		Player.StopAnim().Facial("Idle.Normal");

		// C004 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Normal");

		Msg(4013003); // [Reg] ...Huh!?\nLet's take a short break?

		// C005 ---------------------------------------------------------------
		Reg.PlayAnim(2).Facial("Idle.Angry");

		Msg(4013004); // [Reg] There's no time for that. I have to get to Riko as soon as I can...

		// C006 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Normal");

		Msg(4013005); // [Reg] However, you do look tired. Maybe we should rest...

		// Settle quest: Irredeemable Companion 1
		Adv.QuestClear(92);
		Adv.StopBgm();
		Adv.PlayBgm(28); // Daily life 1
		Reg.PlayAnim(4, bLoop: false);

		Msg(4013006); // [Reg] Understood. As you say, let's rest and quickly finish a meal.
		Msg(4013007); // [Reg] Here, I will follow your advice, as you have abundant experience as a Cave Raider.

		// C010 ---------------------------------------------------------------
		Reg.StopAnim().PlayAnim(2).Facial("Idle.Angry");

		Msg(4013008); // [Reg] ...Leave the cooking to me. I have seen Riko do it many times.

		// C011 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C012 ---------------------------------------------------------------
		Player.Hide();
		Reg.NoLook(true).PlayAnim(0, 0.f).Facial("Idle.Normal");
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn();

		// Event background: Shroombear Meat
		auto Pic2057 = Ctrl.SpawnPicture(2057, true).In(true);

		Reg.PlayAnim(2);

		Msg(4013009); // [Reg] Riko's cooking made good use of the ingredients. So I, too...

		// C013 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Angry");

		Msg(4013010); // [Reg] Here... Skin it...

		// C014 ---------------------------------------------------------------
		Reg.PlayAnim(2).Facial("Idle.Painful");
		Adv.PlayBgm(36); // Fear 1
		Msg(4013011); // [Reg] Ngh!?\nThis is difficult...

		// C015 ---------------------------------------------------------------
		Pic2057.Out();
		Player.PlayAnim(2, 0.f).Facial("Idle.Surprise_One");
		Reg.Facial("Idle.Angry");
		Ctrl.ExecSeq(SeqIn(Player, Reg), SeqLookAt(Reg, Player));

		Msg(4013012); // [Reg] I-I'm all right! You stay seated!

		// C016 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Normal");

		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(0).PlayAnim(4, bLoop: false).Facial("Idle.Normal").WaitAnime();

		// C017 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Player), SeqOut(Reg));
		Reg.SetPos(0.f);
		Ctrl.ExecSeq(SeqIn(Reg));
		Reg.PlayAnim(3).Facial("Idle.Angry");

		Msg(4013013); // [Reg] ...This meat is awfully black. And it stinks.

		// C018 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Painful");

		Msg(4013014); // [Reg] Uhhh...

		// C019 ---------------------------------------------------------------
		Reg.PlayAnim(2).Facial("Idle.Angry");

		Msg(4013015); // [Reg] How did Riko do it... It's okay... Calm down...

		// C020 ---------------------------------------------------------------
		Reg.Facial("Idle.Painful");

		Msg(4013016); // [Reg] Mumble mumble... right, like this...

		// C021 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Normal");

		Msg(4013017); // [Reg] Huh... were the innards first...?

		// C022 ---------------------------------------------------------------
		Reg.PlayAnim(2).Facial("Idle.Painful");

		Msg(4013018); // [Reg] Ugh... Something tore...

		// C023 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Normal");

		Msg_(4013019);// [Reg] ......

		// C024 ---------------------------------------------------------------
		Reg.PlayAnim(3).Facial("Idle.Sad");

		Msg(4013020); // [Reg] This... Should I wash it beforehand...?

		// C025 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		// C026 ---------------------------------------------------------------
		Reg.Hide();

		int Food1 = 6120; // Cooked Shroombear Meat
		// CookingSEof play
		PlayCookingSE(Food1);
		Adv.Wait(3.f);
		pause(); pause(); Adv.FadeIn(1.f);

		// Event background: Reg Roast
		// Food popup
		PrintLog("GetFoodPopup(Food): " + GetFoodPopup(Food1));
		auto FoodPopup1 = Ctrl.SpawnPicture(GetFoodPopup(Food1), true).In(true);
		Adv.PlayBgm(107, 1.f); // Low cooking rating

		// [Information] "{ITEM}is ready!
		auto MsgInfo1 = MIADatabase::GetEventMessage(9001032);
		MsgInfo1.Message = Adv.GI.FTextReplaceItemName(MsgInfo1.Message, Food1);
		Adv.Msg(9001032, MsgInfo1, LogParam: Food1);

		Adv.MsgClose();
		FoodPopup1.Out().WaitAnime();
		Ctrl.DestroyPicture(FoodPopup1);
		Reg.Facial("Idle.Painful");
		Ctrl.ExecSeq(SeqIn(Reg));
		Reg.PlayAnim(5, bLoop: false);

		Msg(4013021); // [Reg] What a pungent smell...!

		// C027 ---------------------------------------------------------------
		// Sudden enlarge(No medium)

		Msg(4013022); // [Reg] And it's nasty...! The smell of excrement fills my mouth...

		// C028 ---------------------------------------------------------------
		Adv.StopBgm();
		Reg.StopAnim().PlayAnim(2).Facial("Idle.Yuck");

		Msg_(4013023); // [Reg] Irredeemable...!!

		// C029 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Reg));
		Reg.SetPos(1.f);
		Player.PlayAnim(0, 0.f).Facial("Idle.Sad");
		Reg.PlayAnim(0, 0.f).Facial("Idle.Sad");
		Ctrl.ExecSeq(SeqIn(Player, Reg), SeqIn(Reg, Player));

		Msg(4013024); // [Reg] ...I'm sorry! I failed completely!

		// C030 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Normal");

		// Protagonist shakes head left and right.
		Adv.MsgClose();
		Player.PlayAnim(5, bLoop: false).Facial("Idle.Normal").WaitAnime();
		
		// C031 ---------------------------------------------------------------
		Msg(4013025); // [Reg] S-so that's it... You'll remake it for me?

		// C032 ---------------------------------------------------------------
		Reg.PlayAnim(3).Facial("Idle.Sad");

		Msg(4013026); // [Reg] I'm sorry, please go for it...

		// C033 ---------------------------------------------------------------
		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In();

		// ***No voice*** (situation explanation by the system)

		Msg(4013027); // [Information] Reg's home cooking was irredeemably awful...

		Adv.MsgClose();
		Adv.BlackFadeOut();
		Pic1012.Hide();
		Reg.PlayAnim(0, 0.f).Facial("Idle.Normal");

		// C034 ---------------------------------------------------------------
		Adv.Wait(1.f);
		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn();

		// Event background: Tenkoume
		auto Pic2028 = Ctrl.SpawnPicture(2068, true).In(true);
		
		Reg.PlayAnim(3).Facial("Idle.Sad");

		Msg(4013028); // [Reg] W-What is that...!?
		Msg(4013029); // [Reg] Don't tell me you're eating it...

		// C036 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Normal");
		Pic2028.WaitAnime().Out();

		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C037 ---------------------------------------------------------------
		Reg.PlayAnim(2).Facial("Idle.Angry");

		Msg(4013030); // [Reg] I-Is that edible?

		// C038 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Normal");

		// Protagonist nods vigorously
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C039 ---------------------------------------------------------------
		Reg.PlayAnim(2).Facial("Idle.Painful");

		Msg(4013031); // [Reg] O-okay. I'll brace myself...
		Msg(4013032); // [Reg] It has to be better than my cooking...

		// C041 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		Reg.PlayAnim(0, 0.f).Facial("Idle.Normal");

		int Food2 = 6614; // Rare fish hot pot
		// CookingSEof play
		PlayCookingSE(Food2);
		Adv.Wait(3.f);

		// C042 ---------------------------------------------------------------
		pause(); pause(); Adv.FadeIn(1.f);

		// Food popup
		PrintLog("GetFoodPopup(Food): " + GetFoodPopup(Food2));
		auto FoodPopup2 = Ctrl.SpawnPicture(GetFoodPopup(Food2), true).In(true);
		Adv.PlayBgm(108, 1.f); // Cooking rating: average

		// [Information] "{ITEM}is ready!
		auto MsgInfo2 = MIADatabase::GetEventMessage(9001032);
		MsgInfo2.Message = Adv.GI.FTextReplaceItemName(MsgInfo2.Message, Food2);
		Adv.Msg(9001032, MsgInfo2, LogParam: Food2);

		// Recover health with cooking
		RecoveryHealth(Food2);

		Adv.PlayBgm(30); // Daily Life 3
		Reg.Facial("Idle.Happy_EyeOpen");

		Msg(4013033); // [Reg] I-It's delicious!

		// C043 ---------------------------------------------------------------
		Reg.PlayAnim(1).Facial("Idle.Happy");

		Msg(4013034); // [Reg] This may even be better than Riko Hodgepodge Stew!

		// C044 ---------------------------------------------------------------
		FoodPopup2.Out();
		Reg.PlayAnim(0).Facial("Idle.Normal");

		Msg(4013035); // [Reg] As I thought, perhaps a Cave Raider must be able to cook.
		Msg(4013036); // [Reg] And if you can't eat just anything...

		Reg.PlayAnim(2);

		Msg(4013037); // [Reg] Before, too, Riko cooked and ate a Corpse-Weeper that had eaten a Cave Raider, without any hesitation.
		Msg(4013038); // [Reg] Also, I hear most of the meat served at the orphanage was hunted by Blue Whistles in the 1st Layer.

		Reg.PlayAnim(0);

		Msg(4013039); // [Reg] I heard those primeval creatures also eat Cave Raiders and outlaws, more or less.

		// C049 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C050 ---------------------------------------------------------------
		Reg.PlayAnim(2);

		Msg(4013040); // [Reg] Riko told me this.
		Msg(4013041); // [Reg] "Dying is sad, but they become the flesh and blood of living creatures, and then they become our strength again."
		Msg(4013042); // [Reg] "We Cave Raiders..."
		Msg(4013043); // [Reg] "That's how Cave Raiders have grown stronger," she said.

		// C054 ---------------------------------------------------------------
		Reg.PlayAnim(0);

		Msg(4013044); // [Reg] ...The Corpse-weeper we ate as part of Riko Stone Roast back then was really delicious.

		// C055 ---------------------------------------------------------------
		Pic1012.In();

		// ***No voice*** (situation explanation by the system)

		Msg(4013045); // [Information] From how Reg describes it, Riko's home cooking sounds irredeemably delicious...

		// Unlock recipe: Cooked Shroombear Meat
		FlagManReleaseRecipe(Food1);

		// [Information] "{ITEM}"'s recipe obtained!
		MsgInfo1 = MIADatabase::GetEventMessage(9001033);
		MsgInfo1.Message = Adv.GI.FTextReplaceItemName(MsgInfo1.Message, Food1);
		Adv.Msg(9001033, MsgInfo1, LogParam: Food1);

		// C056 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1012);

		Adv.Wait(1.f);
		Adv.PlayBgm(32); // Mysterious
		pause(); pause(); Adv.FadeIn();

		Msg(4013046); // [Reg] Come to think of it, it's been on my mind...
		Msg(4013047); // [Reg] Why are you hanging 2 whistles?

		// C058 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.PlayAnim(14, bLoop: false).Facial("Idle.Sad");
		Adv.Wait(2.f);

		// C059 ---------------------------------------------------------------
		Reg.PlayAnim(2).Facial("Idle.Sad");

		Msg(4013048); // [Reg] I see. So it was your best friend's Red Whistle.

		// C060 ---------------------------------------------------------------
		Player.StopAnim().PlayAnim(0).Facial("Idle.Normal");
		Reg.Facial("Idle.Normal");

		Msg(4013049); // [Reg] Searching for that Tiare is also your purpose in diving into the Abyss, huh.

		// C061 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C062 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Surprise_One");

		Msg(4013050); // [Reg] Hm...? If I remember right, before I met you...

		// C063 ---------------------------------------------------------------
		Reg.Facial("Idle.Angry");

		Msg(4013051); // [Reg] While I was searching for Riko, I saw a child's figure. Maybe that was...

		// C064 ---------------------------------------------------------------
		Reg.Facial("Idle.Normal");

		// Protagonist is surprised
		Adv.MsgClose();
		Player.PlayAnim(6, 0.3f).Facial("Idle.Surprise_One");
		Adv.Wait(0.5f);
		Player.PlayAnim(0,0.5f);

		// C065 ---------------------------------------------------------------
		Reg.PlayAnim(5, bLoop: false);

		Msg(4013052); // [Reg] But it clearly wasn't Riko, so I didn't chase that figure.

		Player.Facial("Idle.Normal");

		Msg(4013053); // [Reg] So I don't know where they went, exactly.

		// C067 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C068 ---------------------------------------------------------------
		Reg.PlayAnim(4, bLoop: false);

		Msg(4013054); // [Reg] ...Yeah, got it. Then let's end the break and keep looking for Riko!

		// Accept quest: Irredeemable Companion 2
		Adv.QuestOrders(94);

		SetEvVal(EEventValue::CHR_REG, 3);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_015 Character quest arc: Reg 5
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_015_10"Rescue Riko from a primeval creature"
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Somewhere in the Abyss 4th Layer, Goblets of Giants
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 It is assumed this event occurs when the player moves there under player control.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Chr401510_Seq()
	{
/*
		Msg(4015001); // [???] Aaaaaaah!?
		Msg(4015002); // [Reg] Th-That voice...
		Msg(4015003); // [Reg] This is bad...! We have to make it over there somehow!
		Msg(4015004); // [Reg] A route that can get us there right away...
//		Msg(4015005); // [Reg] No! I can't find it!
		Msg(4015006); // [Reg] Should I stretch out my arms?
		Msg(4015007); // [Reg] ...No good! It's out of range!
		Msg(4015008); // [Reg] No... Riko... Riko...!
		Msg(4015009); // [Reg] Got it,{NAME}! Now's the time...
		Msg(4015010); // [Reg] Now's the time to fire!!!
		Msg(4015011); // [Reg] Rikooo!
//		Msg(4015012); // [Reg] All right! Now to get to Riko...
//		Msg(4015013); // [Reg] Kuh...! When there's no time for this...!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4015001, 4015004);
		Adv.AddSequenceBacklogs(4015006, 4015011);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_4_015_10", 401510);

		// After sequence play Chr401520_Adv to
	}
	//*************************************************************************
	//	MIA_4_015_20Battle with some primeval creature ended
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//
	//	[Location]: Somewhere in the Abyss 4th Layer, Goblets of Giants
	//
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when the battle with the primeval creatures ends.
	//*************************************************************************
	void Chr401520_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Reg    = Ctrl.SpawnActor(20, "0020Reg", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C401030_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Reg);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Adv.PlayBgm(31); // Heroic

		Player.LookAt(Reg, true).Facial("Idle.Angry");
		Reg.LookAt(Player, true).Facial("Idle.Painful");
		pause(); pause(); Adv.FadeIn();
		Reg.PlayAnim(2);

		Msg(4015014); // [Reg] ...I have a request!
		Msg(4015015); // [Reg] Please! After this, protect Riko.!!

		// C003 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C004 ---------------------------------------------------------------
		Player.PlayAnim(0).Facial("Idle.Normal");
		Reg.PlayAnim(0);

		Msg(4015016); // [Reg] I... for a while from now on...

		// C005 ---------------------------------------------------------------
		Player.Facial("Idle.Angry");
		Reg.PlayAnim(3);

		Msg(4015017); // [Reg] Right, I'll be unable to move for about 2 hours. During that time, about Riko...

		// C006 ---------------------------------------------------------------
		Reg.Facial("Idle.Sleep");

		Msg(4015018); // [Reg] Please... protect... I'm counting on you...

		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C007 ---------------------------------------------------------------
		// Reg falls
		Reg.PlayAnim(6);
		Adv.Wait(0.5f);

		// SE: splash
		Adv.PlaySe(EEventSE::BodyFall_Water2);
		Adv.Wait(1.f);

		// C008 ---------------------------------------------------------------
//		Msg(4015019); // [Information] Head to Riko right away and join up with Riko!

		// Settle quest: Irredeemable Companion 3
		Adv.QuestClear(95);
		// Accept quest: Irredeemable Companion 4
		Adv.QuestOrders(96);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_REG, 7);

		// Remove Reg from supporters
		Adv.DelEventSupporter();

		Adv.WarpPlayer(n"EvPlayer_C401520");

		// Update event state
		UpdateEvent();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_4_015_30Join up with Riko at Reg's request
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Somewhere in the Abyss 4th Layer, Goblets of Giants
	//			 ↑"MIA_4_010_10" "Reencounter a deadly primeval creature"
	//			  It becomes the same place where it occurs.
	//
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Until all Reg-related sub-events are cleared,
	//	Keep the collapsed Reg displayed here.
	//
	//	The above <<MIA_4_015_10" Once "Rescue Riko from a primeval creature" is cleared,
	//	Place Riko standing at the position where the next event occurs.
	//
	//	It is assumed this event occurs when you talk to Riko on this map.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	ADV
	//-------------------------------------------------------------------------
	void Chr401530_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Riko   = Ctrl.SpawnActor(10, "0010Riko", true, 1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C401010_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Riko, true);
		Riko.LookAt(Player);
		Adv.Wait(0.5f);
		Adv.PlayBgm(41); // for field 1
		pause(); pause(); Adv.FadeIn();

		Msg(4015020); // [Riko] ...Who are you!?!?

		// C003 ---------------------------------------------------------------
		// Protagonist talks to Riko
		Adv.MsgClose();
		Player.PlayAnim(10, bLoop: false).Facial("Idle.Talk");
		Adv.Wait(3.f);
		Player.StopAnim().Facial("Idle.Normal");

		// C004 ---------------------------------------------------------------
		Riko.PlayAnim(13).Facial("Idle.Surprise_One");

		Msg(4015021); // [Riko] Huh!? Did Reg ask you to come protect me?

		// C005 ---------------------------------------------------------------
		Riko.PlayAnim(2).Facial("Idle.Angry");

		Msg(4015022); // [Riko] ...So that just now really was Reg's Incinerator!

		// C006 ---------------------------------------------------------------
		Adv.PlayBgm(31); // Heroic
		Riko.PlayAnim(8).Facial("Idle.Sad");

		Msg(4015023); // [Riko] Then Reg will pass out and won't be able to move...!

		// C007 ---------------------------------------------------------------
		Riko.PlayAnim(2).Facial("Idle.Angry");

		Msg(4015024); // [Riko] ...Please! Guide me to where Reg is!

		// Settle quest: Irredeemable Companion 4
		Adv.QuestClear(96);
		// Accept quest: Irredeemable Companion 5
		Adv.QuestOrders(97);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_REG, 8);

		// Add Riko as a supporter
		Adv.AddEventSupporter(1);

		// Update event state
		UpdateEvent();

		// Player control becomes possible.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	Scenario control: remove Riko
	//
	//	From here on, keep Riko hidden and do not display her.
	//*************************************************************************
	//*************************************************************************
	//	MIA_4_015_40Guide to the collapsed Reg
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//
	//	[Location]: Somewhere in the Abyss 4th Layer, Goblets of Giants
	//			 ↑""MIA_4_015_10" "Rescue Riko from a primeval creature"
	//			  It becomes the same place where it occurs.
	//
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When you examine the collapsed Reg on this map, this event
	//	 It is assumed that it will occur.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr401540_C001_Seq()
	{
		Adv.OnBeginEvent(false, true, true, true);

		// Settle quest: Irredeemable Companion 5
		Adv.QuestClear(97);

		Adv.OnEndEvent(false, true);
/*
		Msg(4015025); // [Riko] ...Reg!!!
		Msg(4015026); // [Riko] Thanks for saving me...
		Msg(4015027); // [Riko] This time... it's my turn to protect you!
		Msg(4015028); // [Narration] After that, until Reg woke up, you and Riko together protected him to the end.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4015025, 4015028);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_4_015_40", 401540);

		// After sequence play Chr401540_C007_Adv to
	}
	//-------------------------------------------------------------------------
	//	C007~(ADV)
	//-------------------------------------------------------------------------
	void Chr401540_C007_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Riko   = Ctrl.SpawnActor(10, "0010Riko", true, 1.f);
		auto Reg    = Ctrl.SpawnActor(20, "0020Reg",  true, 1.f, false);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C401030_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);

		// C007 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Riko, true);
		Riko.LookAt(Player);
		Reg.LookAt(Player, true);

		Adv.Wait(1.5f);
		Adv.PlayBgm(28); // daily life1
		pause(); pause(); Adv.FadeIn(3.f);

		//Lip-sync adjustment
		Riko.Human.USoundVowelComponent.MorphOpenSpeed = 0.6f;
		Riko.Human.USoundVowelComponent.MorphCloseSpeed = 0.6f;
		Riko.Human.USoundVowelComponent.MorphOpenWait = 1.f;

		Reg.Human.USoundVowelComponent.MorphOpenSpeed = 0.5f;
		Reg.Human.USoundVowelComponent.MorphCloseSpeed = 0.5f;
		Reg.Human.USoundVowelComponent.MorphOpenWait = 1.f;

		Msg(4015029); // [Reg] ...Thank you,\n{NAME}! Thank you for protecting Riko!

		// C008 ---------------------------------------------------------------
		Reg.PlayAnim(1).Facial("Idle.Happy");

		Msg(4015030); // [Reg] We found Riko because you helped. I'm truly grateful.

		// C009 ---------------------------------------------------------------
		Reg.PlayAnim(0).Facial("Idle.Happy_EyeOpen");
	Adv.StopBgm(2.0f);
		Msg(4015031); // [Riko] I wanna thank you too!

		// C010 ---------------------------------------------------------------
		Riko.PlayAnim(1).Facial("Idle.Happy");

		Msg(4015032); // [Riko] It's thanks to you that I got to see Reg again safely...!

		// C011 ---------------------------------------------------------------
		Riko.PlayAnim(0).Facial("Idle.Normal");
		Adv.PlayBgm(38); // for the sub-eventBGM

		Msg(4015033); // [Riko] Are we really going our separate ways from here?

		// C013 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		//Lip-sync adjustment
		Riko.Human.USoundVowelComponent.MorphOpenSpeed = 0.7f;
		Riko.Human.USoundVowelComponent.MorphCloseSpeed = 0.7f;
		Riko.Human.USoundVowelComponent.MorphOpenWait = 1.f;

		Msg(4015034); // [Riko] I understand. That's what you decided.
		Msg(4015035); // [Reg] We'll both keep diving into the Abyss.

		// C015 ---------------------------------------------------------------
		Reg.Facial("Idle.Happy");

		Msg(4015036); // [Reg] Even if we part now, we should meet again somewhere.

		// C015 ---------------------------------------------------------------
		Reg.Facial("Idle.Happy_EyeOpen");
		Riko.Facial("Idle.Happy_EyeOpen");

		//Lip-sync adjustment
		Riko.Human.USoundVowelComponent.MorphOpenSpeed = 0.6f;
		Riko.Human.USoundVowelComponent.MorphCloseSpeed = 0.6f;
		Riko.Human.USoundVowelComponent.MorphOpenWait = 1.f;

		Msg(4015037); // [Riko] Right. We will see each other again.

		// C016 ---------------------------------------------------------------
		Riko.Facial("Idle.Happy");
		Reg.Facial("Idle.Happy");

		Msg(4015038); // [Riko] We Cave Raiders are connected through the Abyss, after all!

		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Happy").WaitAnime();

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// "Reg" cleared
		SetEvFlag(EEventFlag::CLEAR_CHR_REG);
		EvCleared(EEventValue::CHR_REG);

		// No.09 Not Yet, Not Now... [Cleared Reg's episode]
		ULibUtilities::UnlockAchievement(9);

		// Delete Riko and Reg
		Adv.DestroyPreloadActor(TalkRiko);
		Adv.DestroyPreloadActor(TalkReg);
		TalkRiko = TalkReg = nullptr;

		// Remove Reg from supporters
		Adv.DelEventSupporter();

		// MIA_4_039To Ozen in progress
		if(Chr4039_IsActive(1, 40))
		{
			// Make Jiruo a supporter
			Adv.AddEventSupporter(3);
		}

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_016 Character Quest arc: Nanachi
//*****************************************************************************
	//*************************************************************************
	//	Is event occurring(DeepEventBaseDo not move to)
	//*************************************************************************
	bool Chr4016_IsActive(const int Phase)
	{
		return(true
			// [Moon Whistle] or higher(Blue Whistle or above by the time the map can be entered, so no check needed)
			&& IsEvActive(
				 // MIA_4_016"Nanachi" not cleared
				 EEventValue::CHR_NANACHI,
				 // MIA_4_016_10Has not seen "The protagonist collapses near death"
				 Phase
			   )
			// MIA_4_001Riko is not in progress
			&& GetEvVal(EEventValue::CHR_RIKO) <= 0
			// MIA_4_011Reg is not in progress
			&& GetEvVal(EEventValue::CHR_REG) <= 0
		);
	}
	//*************************************************************************
	//	MIA_4_016_10The protagonist collapses near death
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//			:MIA_4_001_10Encounter with the girl who got a stomachache is not in progress
	//			:MIA_4_011_10Encounter with the cloaked boy is not in progress
	//	[Location]: Abyss 4th Layer, Goblets of Giants (anywhere)
	//	[Time]: Not specified (anytime OK)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs under special conditions.
	//	 On death other than Infinite Fall (<- floor-fall death is OK),
	//	 The trigger condition is when it would normally become Exploration Failed!
	//
	//	* Also assumed to be limited to Goblets of Giants on the 4th Layer.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(ADV)
	//-------------------------------------------------------------------------
	void Chr401610_C001_Adv()
	{
		Adv.BlackFadeOut(2.f);

		// HPrecovery
		ULibDebug::SetPlayerHp(GetPlayer().StatusManager.GetMaxLife());
		GetPlayer().StatusManager.ResetRisingLoadTimer();

		auto Ctrl = Adv.OnBeginEvent(false, false, true);

		// Character loading
		auto Nanachi = Ctrl.SpawnActor(80, "0081Nanachi");
		Nanachi.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_D200780_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Nanachi);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).Show();

		Nanachi.Facial("Idle.Surprise_One");
		Adv.Wait(3.f);
		pause(); pause(); Adv.FadeIn();

		Adv.MsgOpen();
		Pic1012.Out();
		Nanachi.PlayAnim(7);

		Msg(4016001); // [Nanachi] Nnaa~. You made quite a flashy mess of that.

		// C003 ---------------------------------------------------------------
		Nanachi.PlayAnim(2);

		Msg(4016002); // [Nanachi] Yeah, this one's done for. All sorts of things have already given out.

		// C004 ---------------------------------------------------------------
		Nanachi.PlayAnim(15).Facial("Idle.Amazed");

		Msg(4016003); // [Nanachi] A normal human's limbs don't bend in weird directions like this.

		// C005 ---------------------------------------------------------------
		Nanachi.PlayAnim(0).Facial("Idle.BitterSmile");

		Msg(4016004); // [Nanachi] If we leave it here, it'll just get eaten up, so for now let's carry it to my place.

		// C006 ---------------------------------------------------------------
		Nanachi.Facial("Idle.Normal");

		Msg(4016005); // [Nanachi] ...It may be some help for my partner.

		// C007 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);

		//scrape scrape... scrapeSE Dragging a corpse
		Adv.PlaySe(EEventSE::Drag_Body);
		Adv.Wait(1.5f);
		Adv.PlaySe(EEventSE::Drag_Body);
		Adv.Wait(1.5f);
		Adv.PlaySe(EEventSE::Drag_Body);
		Adv.Wait(1.5f);

		SetEvVal(EEventValue::CHR_NANACHI, 2);

		Adv.ChangeMap(31);
	}
	//*************************************************************************
	//	Riko arc and Reg arc character setup
	//*************************************************************************
	void RikoReg_TalkSetup()
	{
		if(TalkRiko == nullptr) return;

		const int EvValRiko = GetEvVal(EEventValue::CHR_RIKO);
		const int EvValReg  = GetEvVal(EEventValue::CHR_REG);

		TalkRiko.Hide();
		TalkReg.Hide();
		//---------------------------------------------------------------------
		//	Riko arc
		//---------------------------------------------------------------------
		// MIA_4_001_10Encounter with the girl who got a stomachache
		// MIA_4_002_10Hand medicinal grass to the girl
		if(EvValRiko == 0 || EvValRiko == 1)
		{
			TalkRiko.Teleport(n"EvPos_C400110");
			TalkRiko.Show().Facial("Idle.Painful").PlayAnim(26, 0.f);
		}
		// MIA_4_003_10Riko talks passionately about whistles
		// MIA_4_010_10Reencounter a deadly primeval creature
		// MIA_4_010_20Battle with the primeval creature ended
		// MIA_4_010_30Find Reg collapsed
		// MIA_4_010_40Continue guarding the collapsed Reg
		// MIA_4_010_50Collapsed Reg wakes up
		else if(EvValRiko >=  2 && EvValRiko <= 15)
		{
			// Riko is currently a supporter
		}

		// MIA_4_010_30Find Reg collapsed
		if(EvValRiko == 13)
		{
			// Reg is collapsed
			TalkReg.Show().Facial("Idle.Sleep").PlayAnim(6, 0.f).NoLook();
		}
		// MIA_4_010_40Continue guarding the collapsed Reg
		else if(EvValRiko >= 14)
		{
			// Reg is collapsed in a safe position
			TalkReg.Show().Teleport(n"EvPos_C401040").Facial("Idle.Sleep").PlayAnim(6, 0.f).NoLook();
		}
		//---------------------------------------------------------------------
		//	Reg arc
		//---------------------------------------------------------------------
		// MIA_4_011_10Encounter with the cloaked boy
		if(EvValReg == 0)
		{
			TalkReg.Show().Teleport(n"EvPos_C401110");
		}
		// MIA_4_012_10Reg gets lost
		// MIA_4_013_10Meal break with Reg
		// MIA_4_014_10"Attacked by a dangerous primeval creature"
		// MIA_4_014_20Battle with the primeval creatures ended
		// MIA_4_015_10"Rescue Riko from a primeval creature"
		// MIA_4_015_20Battle with some primeval creature ended
		else if(EvValReg >= 1 && EvValReg <= 6)
		{
			// Reg is currently a supporter
		}
		// MIA_4_015_30Join up with Riko at Reg's request
		else if(EvValReg == 7)
		{
			TalkReg.Show().Teleport(n"EvPos_C401030").Facial("Idle.Sleep").PlayAnim(6, 0.f).NoLook();
			TalkRiko.Show().Teleport(n"EvPos_C401010");
		}
		// MIA_4_015_40Guide to the collapsed Reg
		else if(EvValReg == 8)
		{
			TalkReg.Show().Teleport(n"EvPos_C401030").Facial("Idle.Sleep").PlayAnim(14, 0.f).NoLook();
			TalkRiko.Hide();
		}
	}

}; // class DeepEvent30
