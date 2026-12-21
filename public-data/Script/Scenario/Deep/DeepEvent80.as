//*****************************************************************************
//	Map80 Belchero Orphanage
//
//	MIA_2_001 "Deep" arc: Prologue
//	MIA_2_002 "Deep" arc: Best Friend 1
//	MIA_2_003 "Deep" arc: Best Friend 2
//	MIA_2_004 "Deep" arc: Best Friend 3
//	MIA_2_005 "Deep" arc: Best Friend 4
//	MIA_2_006 "Deep" arc: Best Friend 5
//	MIA_2_007 "Deep" arc: Best Friend 6
//	MIA_2_008 "DeepArc Best Friend 7
//	MIA_2_009 "Deep" arc: Best Friend 8
//	MIA_2_010 "Deep" Arc: Epilogue
//	MIA_3_001 Side Quest arc Relic Collector: Part 1
//	MIA_3_005 Subquest arc: Mysterious Cave Raiding Party 1
//	MIA_3_007 Subquest arc: Mysterious Cave Raiding Party 3
//	MIA_3_017 Subquest arc: A Certain Wish
//	MIA_3_019 Subquest arc: Legendary robot (interference device)
//	MIA_3_021 Subquest arc: Scorching Survival
//	MIA_3_028 Subquest arc: Companions
//	MIA_4_035 Character Quest arc: Orphanage Anniversary
//	MIA_4_036 Character quest arc: Master and Disciple
//	MIA_4_037 Character Quest arc: My Master Lyza
//	MIA_4_038 Character Quest arc: A Certain Girl's Story
//	MIA_4_039 Character quest arc: To Ozen
//	MIA_4_040 Character Quest arc: Nat's Feelings
//	MIA_4_042 Character Quest arc: Friends
//	MIA_4_043 Character quest arc: Shiggy 1
//	MIA_4_044 Character quest arc: Shiggy 2
//	MIA_4_045 Character quest arc: Shiggy 3
//	MIA_4_046 Character quest arc: Kiyui 1
//	MIA_4_048 Character quest arc: Kiyui 3
//*****************************************************************************
import Scenario.Deep.DeepEvent80_Com;

class DeepEvent80 : DeepEvent80_COMMON
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Deeparc start
	//*************************************************************************
	void DeepStart()
	{
		// Set progress
		Adv.GI.EventProgress = 0;

		// Seal Reg chapter
		EvCleared(EEventValue::CHR_REG);

		// Encyclopedia Belchero
		ReleaseCharacter(130, 0);
		// Encyclopedia Jiruo
		ReleaseCharacter(140, 0);
	}
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// MIA_3_014_10Start forgotten-item retrieval request
		if(EvNo == 200780 && GetEvVal(EEventValue::SUB_LOST_AND_FOUND) == 0)
		{
			SetEvVal(EEventValue::SUB_LOST_AND_FOUND, 1);
		}

		Super::OnLevelSetup(EvNo);

		// Swap sublevel
		ChangeSubLevel(EvNo);
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// Weather reinitialization
		Adv.GI.ReinitializeWeatherOnSubLoaded();

		// Allow Belchero's desk to be examined
		ShowEventMakeSure(n"BelcheroDesk");

		// Hide the save point diary in Riko's room
		Adv.RemoteEvent(n"Hide_HelloDiary");

		// Menu control(Status cannot open during the bell whistle)
		Adv.PC.bCanOpenMenu = EvNo >= 200130;

		// MIA_2_001_00Opening event
		if(EvNo == 200100)
		{
			// Deeparc start
			DeepStart();

			// Play sequence
			OnExecEvent(n"Deep200100_Seq");
			return true;
		}
		// MIA_2_001_10The protagonist is introduced
		else if(EvNo == 200110)
		{
			// Debug Only
			OnExecEvent(n"Deep200110_C001_Seq");
			return true;
		}
		// MIA_3_001_21Return to the orphanage
		else if(Sub3001_IsActive(2))
		{
			Sub300121_Adv();
			return true;
		}
		// MIA_3_017_30Report request completion
		else if(Sub3017_IsActive(2))
		{
			OnExecEvent(n"Sub301730_Adv");
			return true;
		}
		// MIA_4_042_20Return to the orphanage with Nat and Dorothea
		else if(Chr4040_IsActive(4))
		{
			Chr404220_Adv();
			return true;
		}
		// Report in orphanage clothes
		else if(IsExplorationReport(EvNo))
		{
			// To orphanage clothes
			GetPlayer().ChangeClothes(false);
			Adv.WarpPlayer(n"FromSt00_0");

			// Update event state
			UpdateEvent();

			Adv.Wait(2.f);
			return false;
		}

		// Update event state
		UpdateEvent();

		// When starting from the destination selection
		if(!bIsLoadGame || GetEvFlag(EEventFlag::IS_SELECT_DESTINATION))
		{
			Adv.PlayGameBgm(GetMapBgm());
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
		// MIA_2_001_20Meeting the companions
		if(EvNo == 200120) Adv.WarpPlayer(n"EvPos07");

		Common_TalkSetup();
		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision() override
	{
		const int EvNo = GetEventNo();

		// Jiruo's exclamation mark settings
		TalkJiruo   .ShowCaution(EventStatus.GetCautionType(80, 140));
		// Nat's exclamation mark settings
		TalkNat     .ShowCaution(EventStatus.GetCautionType(80, 160));
		// Shiggy's exclamation mark settings
		TalkShiggy  .ShowCaution(EventStatus.GetCautionType(80, 150));
		// Kiyui's exclamation mark settings
		TalkKiyui   .ShowCaution(EventStatus.GetCautionType(80, 170));
		// Belchero's exclamation mark settings
		TalkBelchero.ShowCaution(EventStatus.GetCautionType(80, 130));
		// Kanoa's exclamation mark settings
		if(TalkKanoa != nullptr) TalkKanoa.ShowCaution(EventStatus.GetCautionType(80, 490));
		// Bulletin board exclamation mark settings
		ShowEventMakeSure(n"EvBulletinBoard", EventStatus.GetCautionType(80, 900) != EMIACautionEnum::Sub);
	}
	//*************************************************************************
	//	Swap sublevel
	//*************************************************************************
	void ChangeSubLevel(const int EvNo)
	{
		FString BasePath = "/Game/MadeInAbyss/Maps";

		SubLevelList.Empty();

		// Children's room
		TArray<FString> ChildRoom;
		ChildRoom.Add(BasePath + "/82/M82_Room");
		ChildRoom.Add(BasePath + "/89/M89_Orphanage_Room");
		ChildRoom.Add(BasePath + "/89/M89_Orphanage_Room2");
		ChildRoom.Add(BasePath + "/90/M90_MyRoom");

		// Director's office
		TArray<FString> Office;
		Office.Add(BasePath + "/83/M83_Office_Orphanage");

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

		// MIA_2_001_20Up through "Meeting the companions"
		if(EvNo <= 200120)
		{
			// Director's office
			Adv.LoadSubLevels(Office);
			// appearance
			Adv.LoadSubLevels(Appearance);
		}
		// MIA_2_001_30Listen to the explanation of the town facilities (system) onward
		else
		{
			// Delete appearance
			Adv.UnloadSubLevels(Appearance);
			// Children's room
			Adv.LoadSubLevels(ChildRoom);
			// Director's office
			Adv.LoadSubLevels(Office);
		}
	}
	//*************************************************************************
	//	Character conversation event
	//*************************************************************************
	bool CharaTalkEvent(const int EvNo, const int CharaID) override
	{
		// High-priority sub-scenario
		if(Checking_PreCommonTalkEvent(CharaID)) return true;

		// MIA_2_001_20Meeting the companions
			 if(EvNo <= 200120) return Deep200120_TalkEvent(CharaID);
		// MIA_2_001_30Listen to the explanation of the town facilities (system)
		else if(EvNo <= 200130) return Deep200130_TalkEvent(CharaID);
		// MIA_2_002_10Spot a dangerous primeval creature
		// MIA_2_002_20"Companion Raul nearly falls off a cliff"
		else if(EvNo <= 200220) return Common_TalkEvent(CharaID);
		// MIA_2_003_10Report the fall accident to Jiruo
		else if(EvNo <= 200310) return Deep200310_TalkEvent(CharaID);
		// MIA_2_003_20"Encounter with a dangerous primeval creature"
		else if(EvNo <= 200320) return Checking_PostCommonTalkEvent(CharaID);
		// MIA_2_003_80Return to the orphanage
		else if(EvNo <= 200380) return Deep200380_TalkEvent(CharaID);
		// MIA_2_003_81"Return to the orphanage" (Move)
		else if(EvNo <= 200381) return Checking_PostCommonTalkEvent(CharaID);
		// MIA_2_004_10Search for materials together with Tiare
		else if(EvNo <= 200410) return Deep200410_TalkEvent(CharaID);
		// MIA_2_004_20"Get materials together with Tiare"
		else if(EvNo <= 200420) return Checking_PostCommonTalkEvent(CharaID);
		// MIA_2_004_30"Clear the request together with Tiare"
		else if(EvNo <= 200430) return Deep200430_TalkEvent(CharaID);
		// MIA_4_035_10Birth Festival preparations
		else if(Chr4035_IsActive(0, CharaID))
		{
			OnExecEvent(n"Chr403510_TalkJiruo");
			return true;
		}
		// MIA_4_035_20Birth Festival held
		else if(Chr4035_IsActive(1, CharaID))
		{
			OnExecEvent(n"Chr403520_TalkJiruo");
			return true;
		}
		// MIA_2_004_31"Clear the request together with Tiare" (Move)
		else if(EvNo <= 200431) return Checking_PostCommonTalkEvent(CharaID);
		// MIA_2_005_10Tiare is missing
		else if(EvNo <= 200510) return Deep200510_TalkEvent(CharaID);
		// MIA_2_005_20"Discover Tiare's Red Whistle"
		else if(EvNo <= 200520) return Checking_PostCommonTalkEvent(CharaID);
		// MIA_2_005_30Return to the orphanage and talk to Jiruo
		else if(EvNo <= 200530) return Deep200530_TalkEvent(CharaID);
		// MIA_2_005_31Return to the orphanage and talk to Jiruo (move)
		else if(EvNo <= 200531) return Checking_PostCommonTalkEvent(CharaID);
		// MIA_2_006_10Accept the promotion quest to Blue Whistle
		else if(EvNo <= 200610) return Deep200610_TalkEvent(CharaID);
		// MIA_2_006_11Accept the promotion quest to Blue Whistle (move)
		else if(EvNo <= 200611) return Checking_PostCommonTalkEvent(CharaID);
		// MIA_2_006_20Complete the promotion quest to Blue Whistle
		else if(EvNo <= 200620) return Deep200620_TalkEvent(CharaID);
		// MIA_2_006_30Promote to Blue Whistle
		else if(EvNo <= 200630) return Deep200630_TalkEvent(CharaID);
		// MIA_2_007_10Dangerous primeval creature investigation request
		else if(EvNo <= 200710) return Deep200710_TalkEvent(CharaID);
		// MIA_2_007_11Decide to search for Tiare
		else if(EvNo <= 200711) return Checking_PostCommonTalkEvent(CharaID);
		// MIA_2_007_20"Discover a dangerous primeval creature"
		else if(EvNo <= 200720) return Checking_PostCommonTalkEvent(CharaID);
		// MIA_2_007_40Report on the primeval creatures and Tiare
		else if(EvNo <= 200740) return Deep200740_TalkEvent(CharaID);
		// MIA_2_007_41Report on the primeval creatures and Tiare (move)
		else if(EvNo <= 200741) return Checking_PostCommonTalkEvent(CharaID);
		// MIA_2_007_50Accept the promotion quest to Moon Whistle
		else if(EvNo <= 200750) return Deep200750_TalkEvent(CharaID);
		// MIA_2_007_51Accept the Moon Whistle promotion quest (move)
		else if(EvNo <= 200751) return Checking_PostCommonTalkEvent(CharaID);
		// MIA_2_007_60Promote to Moon Whistle
		else if(EvNo <= 200760) return Deep200760_TalkEvent(CharaID);
		// MIA_2_007_80Nanachi's first appearance
		else if(EvNo <= 200780) return Checking_PostCommonTalkEvent(CharaID);
		// MIA_2_007_81Nanachi's first appearance (move)
		// MIA_2_008_10Accept the Black Whistle promotion quest
		// MIA_2_008_11Accept the Black Whistle promotion quest (move)
		// MIA_2_008_20Promote to Black Whistle
		// MIA_2_008_30Reunion with best friend Tiare
		// MIA_2_009_10Final battle with Tiare
		// MIA_2_009_20After the battle with Tiare
		// MIA_2_010_10Epilogue
		else return Checking_PostCommonTalkEvent(CharaID);
	}
	//*************************************************************************
	//	Generic character conversation event considering sub-scenarios(Higher priority than main)
	//*************************************************************************
	bool Checking_PreCommonTalkEvent(const int CharaID)
	{
		const int EvNo = GetEventNo();

		// --- Report
		// MIA_3_007_10Deliver the recovered Relic
			 if(Sub3005_IsActive(3, CharaID)) OnExecEvent(n"Sub300710_TalkJiruo");
		// MIA_3_028_40Report defeating the Head-tail
		else if(Sub3028_IsActive(3, CharaID)) OnExecEvent(n"Sub302840_TalkJiruo");
		// MIA_4_043_20Report the primeval creature to Shiggy
		else if(Chr4043_IsActive(1, CharaID)) OnExecEvent(n"Chr404320_TalkShiggy");
		// MIA_4_044_20Report the primeval creature to Shiggy
		else if(Chr4044_IsActive(1, CharaID)) OnExecEvent(n"Chr404420_TalkShiggy");
		else return false;

		return true;
	}
	//*************************************************************************
	//	Generic character conversation event considering sub-scenarios(Lower priority than main)
	//*************************************************************************
	bool Checking_PostCommonTalkEvent(const int CharaID)
	{
		const int EvNo = GetEventNo();

		// --- Accept
		// MIA_3_005_10Accept a high-grade Relic recovery request
			 if(Sub3005_IsActive(0, CharaID)) OnExecEvent(n"Sub300510_TalkJiruo");
		// MIA_3_021_10Accept the high-temperature region ecology survey
		else if(Sub3021_IsActive(0, CharaID)) OnExecEvent(n"Sub302110_TalkJiruo");
		// MIA_3_028_10Accept request to defeat a Head-tail
		else if(Sub3028_IsActive(0, CharaID)) OnExecEvent(n"Sub302810_TalkJiruo");
		// MIA_4_036_10Jiruo accompanies the cave raid
		else if(Chr4036_IsActive(0, CharaID)) OnExecEvent(n"Chr403610_TalkJiruo");
		// MIA_4_039_10Accompany Jiruo to Seeker Camp
		else if(Chr4039_IsActive(0, CharaID)) OnExecEvent(n"Chr403910_TalkJiruo");
		// MIA_4_040_10Asked by Nat for help
		else if(Chr4040_IsActive(0, CharaID)) OnExecEvent(n"Chr404010_TalkNat");
		// MIA_4_043_10Primeval creature survey request from Shiggy
		else if(Chr4043_IsActive(0, CharaID)) OnExecEvent(n"Chr404310_TalkShiggy");
		// MIA_4_044_10Relic survey request from Shiggy
		else if(Chr4044_IsActive(0, CharaID)) OnExecEvent(n"Chr404410_TalkShiggy");
		// -- small talk
		// MIA_4_037_10Hear about Lyza from Jiruo
		else if(Chr4037_IsActive(0, CharaID)) OnExecEvent(n"Chr403710_TalkJiruo");
		// MIA_4_038_10Hear about Riko from Jiruo
		else if(Chr4038_IsActive(0, CharaID)) OnExecEvent(n"Chr403810_TalkJiruo");
		// MIA_4_045_10Obtain primeval creature info from Shiggy
//		else if(Chr4045_IsActive(0, CharaID)) OnExecEvent(n"Chr404510_TalkShiggy");
		// MIA_4_046_10Talk to Kiyui
		else if(Chr4046_IsActive(0, CharaID)) OnExecEvent(n"Chr404610_TalkKiyui");
		// MIA_4_048_10Give an item to Kiyui
		else if(Chr4048_IsActive(0, CharaID)) OnExecEvent(n"Chr404810_TalkKiyui");
		else return Common_TalkEvent(CharaID);

		return true;
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_2_003_10Show Tiare, who was hidden in Report the fall accident to Jiruo
		if(EvNo == 200320) TalkTiare0.Show();
		// MIA_3_014_10Start forgotten-item retrieval request
		if(EvNo == 200780 && GetEvVal(EEventValue::SUB_LOST_AND_FOUND) == 0)
		{
			TalkKanoa.Show();
			SetEvVal(EEventValue::SUB_LOST_AND_FOUND, 1);
		}

		// MIA_3_016_11Cleanup of "Hold in the classroom for a while"
		if(MapNo == 8001 && Sub3014_IsActive(6))
		{
			// Delete the event Kanoa
			if(TalkKanoa != nullptr)
			{
				Adv.DestroyPreloadActor(TalkKanoa);
				TalkKanoa = nullptr;
			}
			// Forgotten Item cleared
			EvCleared(EEventValue::SUB_LOST_AND_FOUND);
		}

		// MIA_3_028_40Cleanup after "Report the Head-tail subjugation"
		if(MapNo == 8001 && TalkRaider != nullptr && !Sub3028_IsActive(3))
		{
			// Delete the Aloof Cave Raider
			Adv.DestroyPreloadActor(TalkRaider);
			TalkRaider = nullptr;
		}

		// MIA_2_001_20Meeting the companions
		if(EvNo == 200120)
		{
			OnExecEvent(n"Deep200120_TravelEvent");
		}
		// MIA_2_004_30"Clear the request together with Tiare"
		// MIA_2_007_40Report on the primeval creatures and Tiare
		// MIA_2_007_60Promote to Moon Whistle
		// Movement from the classroom is forbidden until reporting
		else if(IsExplorationReport(EvNo))
		{
			InformationEvent(9001026, Overlaped); // [Information] Report to the Leader.
			return true;
		}
		else if(MapNo >= 6000 && (false
			// MIA_2_003_81"Return to the orphanage" (Move)
			// 1st Layer survey quest accepted
			|| (EvNo == 200381 && !Adv.HasOrderQuest(38, true))
			// MIA_2_004_31"Clear the request together with Tiare" (Move)
			// Acceptance of Town Request 1
			|| (EvNo == 200431 && IsEvCleared(EEventValue::CHR_ANNIVERSARY) && !Adv.HasOrderQuest(40, true))
			// MIA_2_007_41Report on the primeval creatures and Tiare (move)
			// 2nd Layer survey quest accepted
			|| (EvNo == 200741 && !Adv.HasOrderQuest(45, true))
		)) {
			OnExecEvent(n"NextQuestInformation");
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
		// Bulletin board
		else if(Target.UUID == 301710)
		{
			// MIA_3_017_10Accept a request to offer a Relic
			if(Sub3017_IsActive(0)) OnExecEvent(n"Sub301710_Adv");
			else return false;

			return true;
		}
		return false;
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_2_001_00Opening event
			 if(EvNo == 200100) Deep200100_Making();
		// MIA_2_001_10The protagonist is introduced
		else if(EvNo == 200110) Deep200110_C015_Adv();
		// MIA_2_001_20Meeting the companions
		else if(EvNo == 200120) Deep200120_C023_Adv();
	}
	//*************************************************************************
	//	System message for waiting for time to pass
	//*************************************************************************
	void NextQuestInformation()
	{
		Adv.OnBeginEvent(false, false, true, true);
		int EvNo = GetEventNo();

		// 1st Layer survey quest accepted
		if(EvNo == 200381 && !Adv.HasOrderQuest(38, true))
		{
			Adv.Msg(9001006); // [Information] Spend some time looking for Relics in the 1st Layer.

			// Accept quest: 1st Layer Survey
			Adv.QuestOrders(38);
		}
		// Spend time by accepting quest requests in town.
		else if(EvNo == 200431 && IsEvCleared(EEventValue::CHR_ANNIVERSARY) && !Adv.HasOrderQuest(40, true))
		{
			Adv.Msg(9001005); // [Information] Spend time by accepting quest requests in town.

			// Accept quest: Town Request 1
			Adv.QuestOrders(40);
			SetEvVal(EEventValue::CLEARED_QUEST_COUNT, 0);
			EventStatus.EventCleared(140, true);

			// Update event state
			UpdateEvent();
		}
		// 2nd Layer survey quest accepted
		else if(EvNo == 200741 && !Adv.HasOrderQuest(45, true))
		{
			Adv.Msg(9001007); // [Information] Spend some time looking for Relics in the 2nd Layer.

			// Accept quest: 2nd Layer Survey
			Adv.QuestOrders(45);
		}

		Adv.OnEndEvent(false);
		Adv.TravelEvent(0);
	}
	//*************************************************************************
	//	Special event
	//*************************************************************************
	bool OnExtraEvent(const int EvNo, const EExEventType EventType, const int ID) override
	{
		if(!Adv.bIsLevelInitialized) return false;

		// Update Kiyui's exclamation mark
		if(true
			// Item possession count changed
			&& EventType == EExEventType::QUEST_UPDATE
			// Can the quest be accepted?
			&& IsQuestOpened(170)
			// [Blue Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Blue)
		) {
			// Update event state
			UpdateEvent();
		}
		return Super::OnExtraEvent(EvNo, EventType, ID);
	}
//*****************************************************************************
//	MIA_2_001 "Deep" arc: Prologue
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_001_00Opening event
	//
	//	Note: For the first time "Deep Abyss" mode
	//	 Scenario called right after startup
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Deep200100_Seq()
	{
/*
		Msg(2001001); // [Narration] A remote island on the southern sea of Beoluska...
		Msg(2001002); // [Narration] With this world's last remaining Abyss as the stage, many stories are born...
		Msg(2001003); // [Narration] ...and disappear.
		Msg(2001004); // [Narration] Those who appear in these stories are mesmerized by the power of the Abyss and aim for the bottom of the Abyss.
		Msg(2001005); // [Narration] The story about to be told is the cave-raiding tale of someone nameless, taking place in another Abyss.
		Msg(2001006); // [Narration] That day, someone newly aiming to become a Cave Raider came to the city of Orth.
		Msg(2001007); // [Narration] It was an appearance that fit a child better than a youth.
		Msg(2001008); // [Narration] Features that still hold a trace of youth, and eyes hiding a strong will.
		Msg(2001009); // [Narration] The budding Cave Raider's name is...
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2001001, 2001009);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::STOP, true, -1.f);
		Adv.DirectPlaySequence("SEQ_MIA_2_001_00");

		// After sequence play Deep200100_Making to
	}
	//*************************************************************************
	//	Game control: Character Create
	//*************************************************************************
	void Deep200100_Making()
	{
		auto Ctrl = Adv.OnBeginEvent(false);

		// Character making
		Adv.Widget.CharacterMaking();
		while(Adv.Widget.IsScreenBusy()) pause();

		// MIA_2_001_10To "The protagonist is introduced"
		SetEventNo(200110);

		// C001~C014(Play sequence)
		Deep200110_C001_Seq();

		Adv.OnEndEvent(true, true);
	}
	//*************************************************************************
	//	MIA_2_001_10The protagonist is introduced
	//
	//	[Location]: Belchero Orphanage, somewhere (where Belchero is)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	*"Deep Abyss" arc's character creation has ended, and
	//	 When the character is spawned, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~C014(Play sequence)
	//-------------------------------------------------------------------------
	void Deep200110_C001_Seq()
	{
/*
//		Msg(2001010); // [Belchero] -- "{NAME}", huh.
//		Msg(2001011); // [Belchero] I'm Belchero. I'm the one who runs this orphanage.
		Msg(2001012); // [Belchero] Let's see... show me your face properly.
		Msg(2001013); // [Belchero] Not bad.
		Msg(2001014); // [Belchero] Hmm, your body looks a little weak.
		Msg(2001015); // [Belchero] ...Well, fine. We'll look after you here.
		Msg(2001016); // [Belchero] I'll leave the rest to you, Jiruo.
		Msg(2001017); // [Jiruo] Understood, Director.
		Msg(2001018); // [Belchero] Listen,{NAME}?
		Msg(2001019); // [Belchero] First, you're a Cave Raider Apprentice... Bell rank.
		Msg(2001020); // [Belchero] Become a Red Whistle soon, so you can earn properly.
		Msg(2001021); // [Jiruo] ...Follow me,{NAME}.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2001012, 2001021);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_2_001_10");

		// After sequence play Deep200110_C015_Adv to
	}
	//-------------------------------------------------------------------------
	//	C015~C026(ADV)
	//-------------------------------------------------------------------------
	void Deep200110_C015_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo" , true,  0.f);
		auto Nat    = Ctrl.SpawnActor(160, "0161Nat"   , true,  1.f);
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy", true, -1.f);

		Nat.PlayAnimNo = 30;
		Shiggy.PlayAnimNo = 30;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale_Dark);
		Jiruo.SetLightScale(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 13, n"EvCam05_C1");		//Placement for Shiggy and the others to sit

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(2, Nat);
		Ctrl.BindSwitcher(2, Shiggy);

		// C015 -----------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(2001022); // [Jiruo] ...I'll introduce the newcomer.\n{NAME}is.

		Jiruo.PlayAnim(7);

		Msg(2001023); // [Jiruo] They're still unfamiliar with a lot, so please teach them various things.

		// C017 -----------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Adv.PlayBgm(28); // Daily life 1

		Shiggy.Facial("Idle.Normal");

		Msg(2001024); // [Shiggy] ...Huh. Another new kid.

		Nat.LookAt(Shiggy);
		Shiggy.LookAt(Nat);

		Nat.Human.SetLookAtClampForEyes(16, 8);	// prevent crossed eyes
		Shiggy.Human.SetLookAtClampForEyes(16, 8);	// prevent crossed eyes

		Shiggy.Facial("Idle.Normal");

		Msg(2001025); // [Shiggy] Just the other day, three people had only just joined.
		Msg(2001026); // [Nat] Yeah, that's unusual. Lots of people want to join our orphanage, but...

		Nat.Facial("Idle.BitterSmile");

		Msg(2001027); // [Nat] Newcomers showing up one after another like this.

		Nat.Facial("Idle.Normal");

		Msg(2001028); // [Shiggy] Since Riko and Reg dropped out, maybe they're recruiting more people?

		Nat.Facial("Idle.Sad");

		Msg_(2001029);// [Nat] ......

		Nat.Facial("Idle.Normal");

		Msg(2001030); // [Nat] Those guys... I wonder how far down they've gone by now.
		Msg(2001031); // [Shiggy] From what Habo said, it seems they had almost reached the 2nd Layer.

		Nat.Facial("Idle.BitterSmile");

		Msg(2001032); // [Nat] ...So that means we Red Whistles will never see you again.

		Nat.Facial("Idle.Normal");

		Msg_(2001033);// [Shiggy] ......

		Shiggy.Facial("Idle.BitterSmile");

		Msg(2001034); // [Shiggy] ...Yeah. We can only cave raid the 1st Layer.

		Shiggy.Facial("Idle.Normal");

		Msg_(2001035);// [Nat] ......

		Nat.Facial("Idle.BitterSmile");

		Msg(2001036); // [Nat] ...Welp, there's no point worrying about them.

		Nat.Facial("Idle.Happy");

		Msg(2001037); // [Nat] Knowing those guys, I'm sure they're doing fine.

		Nat.Facial("Idle.Normal");
		Shiggy.Facial("Idle.Happy");

		Msg(2001038); // [Shiggy] Yeah. That's right.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Nat.Human.ResetLookAtClampForEyes();	// Remove strabismus countermeasure
		Shiggy.Human.ResetLookAtClampForEyes();	// Remove strabismus countermeasure

		// MIA_2_001_20 to
		SetEventNo(200120);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();

		// Menu control(Status cannot open during the bell whistle)
		Adv.PC.bCanOpenMenu = false;
	}
	//*************************************************************************
	//	MIA_2_001_20Meeting the companions
	//
	//	[Condition]: [Bell] (Egg) Initial state for this event only
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Deep200120_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Deep200120_C001_Adv");
		// Generic character conversation event considering sub-scenarios
		else return Checking_PostCommonTalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Confine to the map and do not allow full-fledged play
	//-------------------------------------------------------------------------
	void Deep200120_TravelEvent()
	{
		auto Ctrl = Adv.OnBeginEvent(true, false, true);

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

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Jiruo.Facial("Idle.Angry").PlayAnim(7, 0.f);
		pause(); pause(); Adv.FadeIn();

		Msg(2001039); // [Jiruo] Where are you going? I'm still in the middle of introducing you.

		Adv.OnEndEvent();
		Adv.GimmickReOverlaped();

		// Menu control(Status cannot open during the bell whistle)
		Adv.PC.bCanOpenMenu = false;
	}
	//-------------------------------------------------------------------------
	//	C001~C020(ADV)
	//-------------------------------------------------------------------------
	void Deep200120_C001_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo"   , true ,  0.f);
		auto Nat    = Ctrl.SpawnActor(160, "0161Nat"     , true ,  1.f);
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy"  , true , -1.f);
		auto Raoul  = Ctrl.SpawnActor(400, "0400Raoul"   , false, -1.f);
		auto Tiare  = Ctrl.SpawnActor(380, "0380Tiare"   , false,  0.f);
		auto Doroth = Ctrl.SpawnActor(390, "0390Dorothea", false,  1.f);
		Tiare.PlayAnimNo = 0;
		Doroth.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale_Dark);
		Player.SetLightScale(RoomDayTimeScale);
		Jiruo.SetLightScale(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam05_C1");

		// Bind to camera
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(2, Nat);
		Ctrl.BindSwitcher(2, Shiggy);
		Ctrl.BindSwitcher(2, Raoul);
		Ctrl.BindSwitcher(2, Tiare);
		Ctrl.BindSwitcher(2, Doroth);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(2001040); // [Jiruo] Lately, several Cave Raider applicants like you have been entering our orphanage.

		Jiruo.PlayAnim(9);

		Msg(2001041); // [Jiruo] Hey, Nat! Shiggy!
		Msg(2001042); // [Jiruo]{NAME}introduce them to the Bell-rank newcomers!
		Msg(2001043); // [Nat] Yes! Understood, Leader!

		// C005 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C006 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2, false);
		Nat   .LookAtCamera(true);
		Shiggy.LookAtCamera(true);
		Tiare.LookAtCamera();
		Doroth.LookAtCamera();
		Adv.Wait(1.f);
		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn();

		Nat.Facial("Idle.Happy");

		Msg(2001044); // [Nat] ...Yo, newcomer! I'm Nat. Nice to meet you!

		Nat.Facial("Idle.Normal");

		Msg(2001045); // [Shiggy] Nice to meet you,{NAME}. I'm Shiggy.
		Msg(2001046); // [Shiggy] Right now, there are 3 other Bells about our age. That is, new Cave Raiders besides you.
		Msg(2001047); // [Shiggy] The other kids with Bells are all still just little kids.
		Msg(2001048); // [Nat] ...Raul! Dorothea! Tiare! Come over here for a second!

		// C009 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Nat), SeqOut(Shiggy));
		Ctrl.ExecSeq(
			SeqIn(Raoul , Ctrl.LookAtCamera()),
			SeqIn(Tiare , Ctrl.LookAtCamera()),
			SeqIn(Doroth, Ctrl.LookAtCamera())
		);

		Msg(2001049); // [Raul] Hey, I'm Raul!

		Raoul.Facial("Idle.Happy");

		Msg(2001050); // [Raul] I'm just a Bell right now, but my dream is to become a great Cave Raider someday! Nice to meet you!

		Raoul.Facial("Idle.Normal");
		Doroth.Facial("Idle.Happy");

		Msg(2001051); // [Dorothea] I'm Dorothea! I'll make a legend, just like Senior Riko! Nice to meet you!

		Doroth.Facial("Idle.Normal");
		Tiare.Facial("Idle.Happy");

		Msg(2001052); // [Tiare] I'm Tiare. You're the first junior I've had since I came here. I'm happy.

		// C013 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Raoul), SeqOut(Tiare), SeqOut(Doroth));
		Ctrl.ExecSeq(
			SeqIn(Nat   , Ctrl.LookAtCamera()),
			SeqIn(Shiggy, Ctrl.LookAtCamera())
		);

		Msg(2001053); // [Nat] ...Listen,{NAME}. You and these three are comrades who joined together.

		Nat.Facial("Idle.Happy");

		Msg(2001054); // [Nat] We'll probably be acting together more, so everyone get along.

		// C015 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Nat), SeqOut(Shiggy));
		Ctrl.ExecSeq(
			SeqIn(Raoul , Ctrl.LookAtCamera()),
			SeqIn(Tiare , Ctrl.LookAtCamera()),
			SeqIn(Doroth, Ctrl.LookAtCamera())
		);

		Doroth.Facial("Idle.Happy");
		Tiare.Facial("Idle.Normal");

		Msg(2001055); // [Dorothea] Sure thing, Nat!

		// C016 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Raoul), SeqOut(Tiare), SeqOut(Doroth));
		Ctrl.ExecSeq(
			SeqIn(Nat   , Ctrl.LookAtCamera()),
			SeqIn(Shiggy, Ctrl.LookAtCamera())
		);

		Nat.Facial("Idle.Normal");

		Msg(2001056); // [Shiggy] Well then, I'll show you around the orphanage, so come with us,{NAME}.

		Adv.OnEndEvent(true, true);

		// C021~C022(Play sequence)
		Deep200120_C021_Seq();
	}
	//-------------------------------------------------------------------------
	//	C021~C022(Play sequence)
	//-------------------------------------------------------------------------
	void Deep200120_C021_Seq()
	{
		// Promote to Red Whistle
		SetWhistle(EWhistleRank::WR_Red);
/*
		Msg(2001057); // [Narration] --And thus,{NAME}became a student of Belchero Orphanage, and came to aim to be a Cave Raider...
		Msg(2001058); // [Narration] Until their first cave raid, everyone is a Bell, and is treated as a Cave Raider egg.
		Msg(2001059); // [Narration] After classes and training, once you are recognized as a Cave Raider Apprentice, you can obtain a Red Whistle.
		Msg(2001060); // [Narration]{NAME}came to the orphanage, and some time passes...
		Msg(2001061); // [Narration] The leaves gradually changed color, and in no time, 2 months had passed.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2001057, 2001061);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_2_001_20");

		// After sequence play Deep200120_C023_Adv to
	}
	//-------------------------------------------------------------------------
	//	C023~C026(ADV)
	//-------------------------------------------------------------------------
	void Deep200120_C023_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo", true,  0.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);

		// C023 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn(1.5f);

		Msg(2001062); // [Jiruo] Now, take this.

		Adv.MsgClose();
		Adv.Wait(0.5f);

		// C024 ---------------------------------------------------------------
		// Popup: Red Whistle
		auto Pic2014 = Ctrl.SpawnPicture(2014, true).In(true);
		Adv.PlayBgm(102, 1.f); // Whistle rank up

		// No.02 Red Whistle Cave Raider [Became a Red Whistle]
		ULibUtilities::UnlockAchievement(2);

		Adv.Wait(2.f);
		Pic2014.Out().WaitAnime();
		Ctrl.DestroyPicture(Pic2014);
		Adv.StopBgm();

		// C025 ---------------------------------------------------------------
		Msg(2001063); // [Jiruo] This is your Red Whistle. Today, you finally graduate from Bell.
		Msg(2001064); // [Jiruo] From now on, I'll have you take on your first cave raiding, but...
		Msg(2001065); // [Jiruo] Before you head out cave raiding, do a final check of everything.
		Msg(2001066); // [Jiruo] Shiggy and Nat know the details. Ask the two of them first.

		// Accept quest: Preparation Before Cave Raiding
		Adv.QuestOrders(30);

		// C026 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_2_001_30 to
		SetEventNo(200130);

		// Swap sublevel
		ChangeSubLevel(200130);
		Adv.WaitSubLevelLoading();

		// Weather earliest initialization
		Adv.GI.ReinitializeWeatherOnSubLoaded();

		// Make the player a Red Whistle
		GetPlayer().ModularCharacterComponent.SyncChangeWhistle(
			EWhistleRank::WR_Red, false
		);

		// Classmates also become Red Whistles
		TalkTiare0.ChangeWhistle(EWhistleRank::WR_Red);
		TalkDoroth0.ChangeWhistle(EWhistleRank::WR_Red);
		TalkRaoul.ChangeWhistle(EWhistleRank::WR_Red);

		// Encyclopedia Shiggy
		ReleaseCharacter(150, 0);
		// Encyclopedia Nat
		ReleaseCharacter(160, 0);
		// Encyclopedia Tiare
		ReleaseCharacter(380, 0);
		// Encyclopedia Dorothea
		ReleaseCharacter(390, 0);
		// Encyclopedia Raul
		ReleaseCharacter(400, 0);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_001_30Listen to the explanation of the town facilities (system)
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage, hallway (or a classroom?)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Deep200130_TalkEvent(const int id)
	{
		// Nat, Shiggy
		if(id == 161 || id == 151) OnExecEvent(n"Deep200130_TalkNatShiggy");
		// Generic character conversation event considering sub-scenarios
		else return Checking_PostCommonTalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Nat and Shiggy conversation
	//-------------------------------------------------------------------------
	void Deep200130_TalkNatShiggy()
	{
		auto Ctrl = Adv.OnBeginEvent();

		auto Nat    = Ctrl.SpawnActor(160, "0161Nat"   , true,  1.f);
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy", true, -1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale_Dark);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam51_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Nat);
		Ctrl.BindSwitcher(1, Shiggy);

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);

		// C001 -----------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Nat.LookAt(LookTarget1, true).Facial("Idle.Happy");;
		Shiggy.LookAt(LookTarget1, true);

		pause(); pause(); Adv.FadeIn();

		Msg(2001082); // [Shiggy] ...Hey,{NAME}. How do you feel before your first cave raiding?

		Nat.Facial("Idle.Normal");

		Msg(2001083); // [Nat] You look nervous. Well, I get how you feel, though.

		Nat.PlayAnim(2).Facial("Idle.BitterSmile");

		Msg(2001084); // [Nat] I remember being super nervous on my first cave raid too.

		Nat.PlayAnim(0).Facial("Idle.Happy");

		Msg(2001085); // [Nat] If there's anything you don't get, just ask.

		Nat.Facial("Idle.Normal");

		Msg(2001086); // [Shiggy] Before your first cave raid, let me explain once more about this orphanage and the facilities of Orth.

		// C006 -----------------------------------------------------------
		// Here, it is assumed a game system explanation comes in.
		// * HelloNot unlocked in the arc
		// * Introduce Orth's facilities (system).

		if(Adv.IsShowedTutorial(281, false))
		{
			Adv.MsgClose();

			// cancel skip
			Ctrl.CancelEventSkip();
			// HelpOUT
			Adv.Widget.EventHelpOut();
			// black barOUT
			Adv.Widget.EventBeltOut();

			Ctrl.bIsSystem = true;
			Adv.OnDrawTutorial(281); // Tutorial: City of Orth
			Ctrl.bIsSystem = false;

			// HelpIN
			Adv.Widget.EventHelpIn();
			// black barIN
			Adv.Widget.EventBeltIn();
		}

		// C007 -----------------------------------------------------------
		Msg(2001087); // [Shiggy] ...That's about it.
		Msg(2001088); // [Nat] The rest you'll just have to learn while actually cave raiding.

		Nat.Facial("Idle.Happy");

		Msg(2001089); // [Nat] In the beginning, it's important to just get used to cave raiding,{NAME}.

		// Settle quest: Preparation Before Cave Raiding
		Adv.QuestClear(30);

		// Accept quest: Entrance to the Abyss
		Adv.QuestOrders(31);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_2_002To Best Friend 1
		SetEventNo(200210);

		// Update event state
		UpdateEvent();

		// Make Tiare, Dorothea, and Raul supporters.
		Adv.AddEventSupporter(9, 10, 11);

		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_2_003 "Deep" arc: Best Friend 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_003_10Report the fall accident to Jiruo
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage, classroom (where Jiruo is)
	//	[Time]: Night (<- not a requirement, but image-wise)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: On the map of Jiruo's fixed position, when you talk to Jiruo,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Deep200310_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Deep200310_TalkJiruo");
		// Generic character conversation event considering sub-scenarios
		else return Checking_PostCommonTalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Jiruo conversation
	//-------------------------------------------------------------------------
	void Deep200310_TalkJiruo()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(140);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true,  1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo", true, -1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 16, n"EvCam01_C2");
		Ctrl.CreateSwitcher(3, 38, n"EvCam01_C1");			//report camera(Wide shot)
		Ctrl.CreateSwitcher(4, 39, n"EvCam01_C1");			//report camera(Close-up animation)

		// C000 --------------------------------------------------------------- Additional cut
		Ctrl.BindSwitcher(3, Jiruo);
		Ctrl.BindSwitcher(3, Player);
		Jiruo.Facial("Idle.Problem");
		Player.PlayAnim(2).Facial("Idle.Problem");
		Ctrl.SwitchCamera(3, false);
		pause(); pause(); Adv.FadeIn();


		// Bind to camera
		Ctrl.BindSwitcher(4, Jiruo);				//report camera(Close-up animation)Shift position to
		Ctrl.BindSwitcher(4, Player);
		Ctrl.SwitchCamera(4, false, 3.f);		//Camera animation

		Adv.Wait(3.f);

		Adv.BlackFadeOut();

		// C001 ---------------------------------------------------------------
		Jiruo.SetPos(0.f);
		Player.SetPos(0.f);
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(2, Player);
		Ctrl.SwitchCamera(1, false);
		Adv.Wait(1.f);

		Adv.PlayBgm(34);	// farewell
		pause(); pause(); Adv.FadeIn();

		Msg(2003001); // [Jiruo] ...I see. Good work on the report.
		Msg(2003002); // [Jiruo] I'll contact the director and the Cave Raider Guild from my end.

		// C003 ---------------------------------------------------------------
		Jiruo.PlayAnim(7);

		Msg(2003003); // [Jiruo] Your job is done here.

		// Settle quest: Sad Report
		Adv.QuestClear(33);
		// Settle quest: Cave Raiding at the Abyss Gate
		Adv.QuestClear(32);

		if(Adv.IsShowedTutorial(381, false))
		{
			Adv.MsgClose();

			// cancel skip
			Ctrl.CancelEventSkip();
			// HelpOUT
			Adv.Widget.EventHelpOut();
			// black barOUT
			Adv.Widget.EventBeltOut();

			Ctrl.bIsSystem = true;
			Adv.OnDrawTutorial(381); // Cave Raider level
			Adv.OnDrawTutorial(391); // Skill points
			Ctrl.bIsSystem = false;

			// HelpIN
			Adv.Widget.EventHelpIn();
			// black barIN
			Adv.Widget.EventBeltIn();
		}

		// C004 ---------------------------------------------------------------
		Jiruo.PlayAnim(0).Facial("Idle.Problem");

		Msg(2003004); // [Jiruo] ...Hm? What's wrong?

		// C005 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Player.PlayAnim(15).Facial("Idle.Painful");

		Msg(2003005); // [Jiruo] You look like you have something you want to say.

		int sel = Choice(
			// [Choice 1] I'm sorry...
			2003006,
			// [Choice 2] It's my fault.
			2003007
		);

		// C006 ---------------------------------------------------------------
		// [Choice 1] I'm sorry...
		if(sel == 0)
		{
			Ctrl.SwitchCamera(1);
			Jiruo.PlayAnim(2).Facial("Idle.Angry");

			Msg(2003008); // [Jiruo] Why do you need to apologize? Are you saying you hid some major fault in the report just now?

			// C007 -----------------------------------------------------------
			Ctrl.SwitchCamera(2);

			// Protagonist shakes head left and right.
			Adv.MsgHide();
			Player.PlayAnim(2).PlayAnim(5, bLoop: false).WaitAnime();

			// C008 -----------------------------------------------------------
			Ctrl.SwitchCamera(1);
			Jiruo.PlayAnim(0).PlayAnim(4, bLoop: false).Facial("Idle.Normal");

			Msg(2003009); // [Jiruo] Right? If that report is accurate, there is nothing you should be blamed for.
		}
		// C009 ---------------------------------------------------------------
		// [Choice 2] It's my fault.
		else
		{
			Ctrl.SwitchCamera(1);
			Jiruo.PlayAnim(7).Facial("Idle.Angry");

			Msg(2003010); // [Jiruo] Why would it be your fault? Was the report a lie? Did you push him off the cliff?

			// C010 -----------------------------------------------------------
			Ctrl.SwitchCamera(2);

			// Protagonist shakes head left and right.
			Adv.MsgHide();
			Player.PlayAnim(0).PlayAnim(5, bLoop: false).WaitAnime();

			// C011 -----------------------------------------------------------
			Ctrl.SwitchCamera(1);
			Jiruo.PlayAnim(0).PlayAnim(4, bLoop: false).Facial("Idle.Normal");

			Msg(2003011); // [Jiruo] Right? You only feel overly responsible because you saw a comrade die in front of you.
		}

		// C012 ---------------------------------------------------------------
		Jiruo.StopAnim().PlayAnim(7);

		Msg(2003012); // [Jiruo] ...Listen. Listen carefully,{NAME}.

		// C013 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Angry");

		Msg(2003013); // [Jiruo] Who ordered Raul on this cave raid?
		Msg(2003014); // [Jiruo] If there is someone responsible for his death...

		// C015 ---------------------------------------------------------------
		Jiruo.PlayAnim(2).Facial("Idle.Normal");

		Msg(2003015); // [Jiruo] That's me.

		// C016 ---------------------------------------------------------------
		Jiruo.PlayAnim(0).Facial("Idle.Sad_Close");

		Msg(2003016); // [Jiruo] It was my failure to judge that Raul's ability would be enough.
		Msg(2003017); // [Jiruo] So you don't need to feel guilty. Just honestly accept that you survived.

		// C018 ---------------------------------------------------------------
		Jiruo.PlayAnim(0).Facial("Idle.Angry");

		Msg(2003018); // [Jiruo] That is... the reality of diving into the Abyss.

		// C019 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Normal");

		Msg(2003019); // [Jiruo] The only way to come to terms with reality is to gain experience as a Cave Raider.
		Msg(2003020); // [Jiruo] To that end, I'll give you the next mission. Focus on the mission before you, and don't think about unnecessary things.
		Msg(2003021); // [Jiruo] As your next objective mission, I will have you explore the "unexplored region".
		Msg(2003022); // [Jiruo] Listen. In the Abyss, even the 1st Layer...

		// C023 ---------------------------------------------------------------
		Jiruo.PlayAnim(6);

		Msg(2003023); // [Jiruo] Sometimes a section no one has set foot in yet, an unexplored region, is discovered.

		// C024 ---------------------------------------------------------------
		Jiruo.PlayAnim(0);

		Msg(2003024); // [Jiruo] Go find one.

		// C025 ---------------------------------------------------------------
		// The "***Undecided***" parts below will later follow the map structure
		// and plan to revise the wording accordingly.
		// -> In some cases, display the game system's map,
		// Showing the destination with a UI arrow or the like is clearer
		// might be easier. In this case, handle it with the following lines.
		// [Jiruo]
		// The place most likely to find it is,
		// It should be around here on the 1st Layer.

		// C026 ---------------------------------------------------------------
		Msg(2003025); // [Jiruo] The place most likely to find it is probably around "***Undecided***".

		// C027 ---------------------------------------------------------------
		Jiruo.PlayAnim(7);

		Msg(2003026); // [Jiruo] Center on that sector and search it thoroughly.

		// C028 ---------------------------------------------------------------
		Jiruo.PlayAnim(0).Facial("Idle.Angry");

		Msg(2003027); // [Jiruo] Listen. Even if it is an unexplored region, the danger while cave raiding is nothing beyond the 1st Layer.

		// C029 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Normal");

		Msg(2003028); // [Jiruo] To accomplish this mission, what you need is to search patiently, and...
		Msg(2003029); // [Jiruo] The rest is "luck".
		Msg(2003030); // [Jiruo] Only continuing to search without giving up will open the path to the unexplored region.

		// C032 ---------------------------------------------------------------
		Jiruo.PlayAnim(4, bLoop: false);

		Msg(2003031); // [Jiruo] You understand, don't you? I judged that you could carry out this survey.

		Jiruo.StopAnim();

		Msg(2003032); // [Jiruo] Prepare thoroughly, so my judgment does not turn out wrong yet again.

		// Accept quest: Unexplored Area
		Adv.QuestOrders(34);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_2_003_20 to
		SetEventNo(200320);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_003_80Return to the orphanage
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage, classroom (where Jiruo is)
	//	[Time]: Night (<- not a requirement, but image-wise)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: On the map of Jiruo's fixed position, when you talk to Jiruo,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Deep200380_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Deep200380_TalkJiruo");
		// Generic character conversation event considering sub-scenarios
		else return Checking_PostCommonTalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Jiruo conversation
	//-------------------------------------------------------------------------
	void Deep200380_TalkJiruo()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo");
		auto Tiare0 = Ctrl.SpawnActor(380, "0380Tiare", true, 1.f);
		auto Tiare1 = Ctrl.SpawnActor(381, "0381Tiare", true, 1.f);
		Tiare0.PlayAnimNo = 0;
		Tiare1.PlayAnimNo = 2;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomNightScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam01_C2");
		Ctrl.CreateSwitcher(3, 10, n"EvCam60_C1");
		Ctrl.CreateSwitcher(4, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(3, Tiare0);
		Ctrl.BindSwitcher(2, Tiare1);

		// Switcher-only look-at
		auto LookTarget2 = Ctrl.LookAtCamera(2, 1);

		// C001 ---------------------------------------------------------------
		Adv.StopBgm(1.5f);
		Ctrl.SwitchCamera(1, false);
		Player.PlayAnim(2, 0.f).Facial("Idle.Painful").LookAt(LookTarget2, true);
		Tiare1.Facial("Idle.Painful").LookAt(LookTarget2);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(2003140); // [Jiruo] ...I see. So you encountered "***Undecided***".

		// C002 ---------------------------------------------------------------
		Jiruo.PlayAnim(7);

		Msg(2003141); // [Jiruo] Indeed, as you are now, you would hardly be a match.

		// C003 ---------------------------------------------------------------
		Adv.PlayBgm(29); // Daily life 2
		Ctrl.SwitchCamera(2);

		Msg(2003142, 381); // [Tiare] We managed to escape, but... we fell into an unexplored region and couldn't get out.

		// C004 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Jiruo.Facial("Idle.Angry");

		Msg_(2003143);// [Jiruo] ......

		// C005 ---------------------------------------------------------------
		Jiruo.PlayAnim(0).Facial("Idle.Normal");

		Msg(2003144); // [Jiruo] ...I understand the situation. For today, get some proper rest.

		// C006 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Player.PlayAnim(0).PlayAnim(4, bLoop: false).Facial("Idle.Sad");
		Tiare1.PlayAnim(0).PlayAnim(4, bLoop: false).Facial("Idle.Sad");

		Msg(2003145, 381); // [Tiare] Yes.

		// C007 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Jiruo.PlayAnim(7).Facial("Idle.Angry");

		Msg(2003146); // [Jiruo] This incident must have been quite a harsh experience for all of you.

		// C008 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Normal");

		Msg(2003147); // [Jiruo] For the time being, I will not assign an objective mission, so you may use your time freely.

		// C009 ---------------------------------------------------------------
		Jiruo.PlayAnim(0);

		Msg(2003148); // [Jiruo] Go cave raiding as much as you like. However...
		Msg(2003149); // [Jiruo] I will not allow reckless cave raiding beyond your ability. Understood?

		// C011 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Player.PlayAnim(0).PlayAnim(4, bLoop: false);
		Tiare1.PlayAnim(0).PlayAnim(4, bLoop: false);

		Msg(2003150, 381); // [Tiare] Yes, Leader.

		// C012 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Msg(2003151); // [Jiruo] I'll be monitoring you. When I decide you are ready, I will assign a new mission.

		// Settle quest: Unexplored Area Survey
		Adv.QuestClear(34);

		// C013 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// To casual clothes
		Ctrl.DestroyActor(Player);
		GetPlayer().ChangeClothes(true);
		Player = Ctrl.SpawnPlayer(true, -1.f);
		// Wait for loading
		Ctrl.WaitLoading();

		// C014 ---------------------------------------------------------------
		Ctrl.BindSwitcher(3, Player);
		Adv.StopBgm();
		Ctrl.SwitchCamera(3, false);
		Player.StopAnim(0.f).PlayAnim(0, 0.f).Facial("Idle.Normal").LookAt(Tiare0, true);
		Tiare0.Facial("Idle.Normal");
		Adv.SetAbyssTimeAndReset(20, 0);
		Ctrl.SetLightScaleToAllActor(RoomNightScale);
		Adv.TimeElapsed();
		Tiare0.PlayAnim(1);

		Msg(2003152); // [Tiare] Ah... I'm so glad...!

		// C015 ---------------------------------------------------------------
		Tiare0.PlayAnim(0).LookAt(Player);

		Msg(2003153); // [Tiare] You finally made it back alive, but I was on edge thinking you'd be strung up naked.

		// C016 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C017 ---------------------------------------------------------------
		Tiare0.PlayAnim(0).PlayAnim(5, bLoop: false).Facial("Idle.Painful");

		Msg(2003154); // [Tiare] But...

		// C018 ---------------------------------------------------------------
		Adv.PlayBgm(29); // Daily life 2
		Player.Facial("Idle.Angry");

		Msg(2003155); // [Tiare] We could return safely because it was the two of us.

		// C019 ---------------------------------------------------------------
		Tiare0.StopAnim().PlayAnim(2).Facial("Idle.Angry");

		Msg(2003156); // [Tiare] Let's do our best to become White Whistles together!

		// C020 ---------------------------------------------------------------
		Tiare0.PlayAnim(0).Facial("Idle.Happy");

		Msg(2003157); // [Tiare] Okay? This is a special promise just between the two of us, right?

		while(true)
		{
			int sel = Choice(
				// [Choice 1] Got it.
				2003158,
				// [Choice 2] I can't promise that...
				2003159
			);

			// C022 -----------------------------------------------------------
			// [Choice 1] Got it.
			if(sel == 0)
			{
				Adv.MsgClose();
				Player.PlayAnim(4, bLoop: false).Facial("Idle.Normal").WaitAnime();
				Tiare0.PlayAnim(0).Facial("Idle.Normal");

				Msg(2003160); // [Tiare] Thanks! This promise...

				Tiare0.PlayAnim(1).Facial("Idle.Happy");

				Msg(2003161); // [Tiare] It'll be something I'll never forget!

				break;
			}
			// C024 -----------------------------------------------------------
			// [Choice 2] I can't promise that...
			else
			{
				Adv.MsgClose();
				Player.PlayAnim(5, bLoop: false).Facial("Idle.Normal").WaitAnime();
				Tiare0.PlayAnim(3).Facial("Idle.Sad");

				Msg(2003162); // [Tiare] Come on! Don't say that. Promise we'll aim for White Whistle together...!

				// Note: After this, redisplay the choice process. Unless choice 1 is selected,
				// Loops forever and does not proceed.
			}
		}

		// C025 ---------------------------------------------------------------
		Msg(2003163); // [Tiare] Well, good night.

		// C026 ---------------------------------------------------------------
		// The following process occurs only from the 2nd playthrough onward.
		// Merge into the 1st playthrough(MIA_Scenario1Playthrough /2Playthrough merge plan_210726.docx)
		// Do not show Detchuanga's form; their identity must be hidden.
		{
			Adv.MsgClose();
			Adv.BlackFadeOut();
			Adv.StopBgm();

			// Set to daytime
			int AbyssTime = GetAbyssTime();
			Adv.SetAbyssTimeAndReset(11, 0);

			Ctrl.SwitchCamera(4, false);
			// Event background: black fill
			auto Pic1012 = Ctrl.SpawnPicture(1012, true).Show();
			Adv.TimeElapsed();

			Msg(2003164); // [???] ...I'm surprised. To think you'd become this healthy.
			Msg(2003165); // [???] Hey, Tiare. I have a suggestion for you.
			Msg(2003166); // [???] Why not go to the Abyss? And you will become a Cave Raider. Aim for White Whistle.
			Msg(2003167); // [???] Your story still goes on. I want you to show it to me until the very end.
		}

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// When the blackout clears, show that it is the next morning (day).
		// Player control becomes available in the morning state.
		Adv.SetAbyssTimeAndReset(6, 0);

		// MIA_2_003_81 to
		SetEventNo(200381);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.WarpPlayer(n"FromSt00_3");
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_003_81"Return to the orphanage" (Move)
	//*************************************************************************
	//*************************************************************************
	//	Scenario control: a certain amount of game time has passed
	//
	//	Note: Clear 3 quests
	//*************************************************************************
//*****************************************************************************
//	MIA_2_004 "Deep" arc: Best Friend 3
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_004_10Search for materials together with Tiare
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage, classroom (where Jiruo is)
	//	[Time]: Morning (not a requirement, but the intended image)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: On the map of Jiruo's fixed position, when you talk to Jiruo,
	//	This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Deep200410_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Deep200410_TalkJiruo");
		// Generic character conversation event considering sub-scenarios
		else return Checking_PostCommonTalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Jiruo conversation
	//-------------------------------------------------------------------------
	void Deep200410_TalkJiruo()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(140);

		// Character loading
		auto Player = Ctrl.SpawnPlayer();
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo");
		auto Tiare  = Ctrl.SpawnActor(380, "0380Tiare", false, 1.f);
		Tiare.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam01_C2");
		Ctrl.CreateSwitcher(3, 10, n"EvCam71_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(2, Tiare);

		// Switcher-only look-at
		auto LookTarget2 = Ctrl.LookAtCamera(2, 1);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(LookTarget2, true);
		Tiare.LookAt(LookTarget2);
		pause(); pause(); Adv.FadeIn();

		Msg(2004014); // [Jiruo] ...{NAME}huh.

		// C002 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg(2004015); // [Jiruo] Do you know Tiare? I have business with the two of you...

		// C003 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Player));
		Player.SetPos(-1.f);
		Ctrl.ExecSeq(SeqIn(Player, Tiare), SeqIn(Tiare, LookTarget2));

		Msg(2004016); // [Tiare] ...Yes, Leader. I just arrived.

		// C004 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Jiruo.PlayAnim(7);
		Player.LookAt(LookTarget2, true);

		Msg(2004017); // [Jiruo] Actually... a request has come in for primeval creature materials.

		// C005 ---------------------------------------------------------------
		// *** Here, "game UI" or "voiceless
		// in Game information, the request contents
		// Assumed to be displayed. Currently, the following is assumed.
		// Material "something from a silkfang" (thread, forelegs, antennae... or the like?)

		// Accept quest: 2-Person Material Search
		Adv.QuestOrders(39);

		// C006 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg(2004018); // [Jiruo] The two of you will handle this request. It is a mission for the two of you to complete.

		// C007 ---------------------------------------------------------------
		Tiare.Facial("Idle.Surprise_One");

		Msg(2004019); // [Tiare] Together?

		// C008 ---------------------------------------------------------------
		Tiare.Facial("Idle.Normal");

		Msg(2004020); // [Jiruo] Yes. It is judged difficult for a Red Whistle alone.
		Msg(2004021); // [Tiare] It's a difficult mission, isn't it...

		// C010 ---------------------------------------------------------------
		Tiare.PlayAnim(4, bLoop: false);

		Msg(2004022); // [Tiare] But,{NAME}and me, the two of us can surely do it!

		// C011 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Jiruo.PlayAnim(7);

		Msg(2004023); // [Jiruo] Confidence is fine, but... never let your guard down.
		Msg(2004024); // [Jiruo] Don't cause another search party trouble like last time.

		// C013 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Tiare.PlayAnim(4, bLoop: false);

		Msg(2004025); // [Tiare] Y-Yes...

		// C014 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C015 ---------------------------------------------------------------
		Ctrl.BindSwitcher(3, Player);
		Ctrl.BindSwitcher(3, Tiare);
		Ctrl.SwitchCamera(3, false);
		Player.LookAt(Tiare, true);
		Tiare.LookAt(Player).StopAnim().PlayAnim(0);
		Adv.Wait(1.5f);
		pause(); pause(); Adv.FadeIn(3.f);

		Msg(2004026); // [Tiare] ...Let's see it through together, just the two of us, so the leader doesn't complain.

		// C016 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C017 ---------------------------------------------------------------
		Msg(2004027); // [Tiare] Then, once preparations are done...

		// C018 ---------------------------------------------------------------
		Tiare.Facial("Idle.Happy_EyeOpen");

		Msg(2004028); // [Tiare] Let's dive into the Abyss.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_2_004_20 to
		SetEventNo(200420);

		// Make Tiare a supporter
		Adv.AddEventSupporter(9);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.WarpPlayer(n"FromSt00_3");
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_004_30"Clear the request together with Tiare"
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage, classroom (where Jiruo is)
	//	[Time]: Night (<- not a requirement, but image-wise)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: On the map of Jiruo's fixed position, when you talk to Jiruo,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Deep200430_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Deep200430_TalkJiruo");
		// Generic character conversation event considering sub-scenarios
		else return Checking_PostCommonTalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Jiruo conversation
	//-------------------------------------------------------------------------
	void Deep200430_TalkJiruo()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo");
		auto Tiare  = Ctrl.SpawnActor(380, "0381Tiare");
		auto Tiare0 = Ctrl.SpawnActor(381, "0380Tiare");
		Tiare.PlayAnimNo = 0;
		Tiare0.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam01_C2");
		Ctrl.CreateSwitcher(3, 10, n"EvCam32_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(2, Tiare);
		Ctrl.BindSwitcher(3, Tiare0);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(2004034); // [Jiruo] ...It seems that you completed your mission.

		// C002 ---------------------------------------------------------------
		Adv.StopBgm(1.5f);
		Jiruo.PlayAnim(7);

		Msg_(2004035);// [Jiruo] ......
		Msg_(2004036); // [Jiruo] (If they keep growing steadily, both should soon be within reach of Blue Whistle...)

		// C004 ---------------------------------------------------------------
		Jiruo.PlayAnim(0).Facial("Idle.Angry");

		Msg(2004037); // [Jiruo] The two of you...
		Msg(2004038); // [Jiruo] Be aware that you are still very inexperienced.

		// C006 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Normal");

		Msg(2004039); // [Jiruo] The more you think you are used to cave raiding, the more you can fall into a fatal situation. ...Do you understand?

		// C007 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Tiare.PlayAnim(4, bLoop: false);

		Msg(2004040); // [Tiare] Yes. I'll remember that, Leader.

		// C008 ---------------------------------------------------------------
		Player.Show();
		Tiare.SetPos(1.f);
		Ctrl.SwitchCamera(1);
		Player.LookAt(Tiare);
		Tiare.LookAt(Player).StopAnim();

		// Jiruo nods, then the character disappears
		MsgHide();
		Jiruo.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(1.f);

		// Settle quest: 2-Person Material Search
		Adv.QuestClear(39);

		// C009 ---------------------------------------------------------------
		// Display the protagonist's character.
		Ctrl.SwitchCamera(2);

		// C010 ---------------------------------------------------------------
		Adv.PlayBgm(29); // Daily life 2
		Tiare.PlayAnim(1);

		Msg(2004041); // [Tiare] ...You handled the mission pretty well this time, right?

		// C011 ---------------------------------------------------------------
		Tiare.Facial("Idle.Normal");

		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C012 ---------------------------------------------------------------
		Tiare.PlayAnim(3).Facial("Idle.Amazed");

		Msg(2004042); // [Tiare] But don't you think the Leader only says harsh things...?

		// C013 ---------------------------------------------------------------
		Tiare.PlayAnim(0).Facial("Idle.Normal");

		Msg(2004043); // [Tiare] Actually, my goal right now is to be praised by the Leader as amazing.
		Msg(2004044); // [Tiare] So, next...

		// C015 ---------------------------------------------------------------
		Tiare.Facial("Idle.Happy");

		Msg(2004045); // [Tiare] I'll try taking on even tougher missions. Let's both do our best.

		// C016 ---------------------------------------------------------------
		Player.Facial("Idle.Happy");
		Tiare.PlayAnim(1);

		Msg(2004046); // [Tiare] ...Good night!

		// C017 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C018 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3, false);
		Tiare0.Facial("Idle.Painful");

		// set to night
		Adv.SetAbyssTimeAndReset(20, 0);
		Ctrl.SetLightScaleToAllActor(RoomNightScale);
		Adv.StopBgm(1.5f);
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn();

		Msg_(2004047); // [Tiare] ...
		Msg_(2004048); // [Tiare] ...I'm no longer just dreaming about what I long for.
		Msg_(2004049); // [Tiare] I'm living in the same world as the stories I read in bed.
		Msg_(2004050); // [Tiare] Since coming to this orphanage...\n{NAME}and I'm really glad I got to meet you.

		// C021 ---------------------------------------------------------------
		Tiare0.Facial("Idle.Normal");

		Msg_(2004051); // [Tiare] From now on, let's always be friends...

		// C022 ---------------------------------------------------------------
		Tiare0.PlayAnim(4, bLoop: false);

		Msg_(2004052); // [Tiare] And then... once we become White Whistles, we...

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_2_004_31 to
		SetEventNo(200431);

		// Remove Tiare from supporters
		Adv.DelEventSupporter();

		// To casual clothes
		GetPlayer().ChangeClothes(true);
		Adv.WarpPlayer(n"FromSt00_3");

		// Update event state
		UpdateEvent();

		// When the blackout clears, show that it is the next morning (day).
		// Player control becomes available in the morning state.
		// Set to daytime
		Adv.SetAbyssTimeAndReset(11, 0);
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_004_31"Clear the request together with Tiare" (Move)
	//*************************************************************************
	//*************************************************************************
	//	Scenario control: a certain amount of game time has passed
	//
	//	Clear the following quests
	//		MIA_3_001"Relic Collector: Part 1"
	//		MIA_3_002"Relic Collector: Part 2"
	//*************************************************************************
//*****************************************************************************
//	MIA_2_005 "Deep" arc: Best Friend 4
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_005_10Tiare is missing
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage, classroom (where Jiruo is)
	//	[Time]: Morning (not a requirement, but the intended image)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: On the map of Jiruo's fixed position, when you talk to Jiruo,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Deep200510_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Deep200510_TalkJiruo");
		// Generic character conversation event considering sub-scenarios
		else return Checking_PostCommonTalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Jiruo conversation
	//-------------------------------------------------------------------------
	void Deep200510_TalkJiruo()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(140);

		// Character loading
		auto Player = Ctrl.SpawnPlayer();
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo");

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam01_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(2, Player);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Jiruo.Facial("Idle.Painful");
		pause(); pause(); Adv.FadeIn();
		Adv.StopBgm(2.0f);

		Msg(2005001); // [Jiruo] ...I have some bad news.

		Adv.PlayBgm(29); // Daily life 2

		Msg(2005002); // [Jiruo] A few days ago, I gave Tiare a cave-raiding objective mission, but he has not returned yet.
		Msg(2005003); // [Jiruo] Do you have any idea about their whereabouts?

		// C004 ---------------------------------------------------------------
		Player.Facial("Idle.Sad_Close");
		Ctrl.SwitchCamera(2);

		//Protagonist, after thinking a little, shakes their head left and right.
		Adv.MsgHide();
		Player.PlayAnim(15);
		Adv.Wait(3.f);
		Player.PlayAnim(0).PlayAnim(5, bLoop: false).WaitAnime().Facial("Idle.Sad");
		Adv.Wait(1.f);

		// C005 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Normal");
		Ctrl.SwitchCamera(1);
		Jiruo.PlayAnim(4, bLoop: false);

		Msg(2005004); // [Jiruo] I see...
		Msg(2005005); // [Jiruo] If it has come to this, let us search for Tiare with every available whistle holder.
		Msg(2005006); // [Jiruo] You'll join the search party too,\n{NAME}.

		// C008 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Jiruo.StopAnim(0.f);

		// Here, protagonist nod performance.
		Adv.MsgHide();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C009 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Jiruo.PlayAnim(7);

		Msg(2005007); // [Jiruo] As soon as you are ready, you may set out to search. Take a supporter if needed.
		Msg(2005008); // [Jiruo] ...Hurry!

		// Settle quest: Town Request 1
//		Adv.QuestClear(40);
		// Accept quest: Search for Tiare
		Adv.QuestOrders(41);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Make Nat and Dorothea supporters
		Adv.AddEventSupporter(5, 10);

		// MIA_2_005_20 to
		SetEventNo(200520);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_005_30Return to the orphanage and talk to Jiruo
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage, classroom (where Jiruo is)
	//	[Time]: Night (<- not a requirement, but image-wise)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: On the map of Jiruo's fixed position, when you talk to Jiruo,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Deep200530_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Deep200530_TalkJiruo");
		// Generic character conversation event considering sub-scenarios
		else return Checking_PostCommonTalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Jiruo conversation
	//-------------------------------------------------------------------------
	void Deep200530_TalkJiruo()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer();
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo");

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
//		Ctrl.SetLightScaleToAllActor(RoomNightScale);

		// Character brightness scale(in the cave/night)
		Ctrl.SetLightScaleToAllActor(0.5f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam01_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(2, Player);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();
		Jiruo.PlayAnim(7);

		Msg(2005075); // [Jiruo] There you are. Good work.
		Msg(2005076); // [Jiruo] I inquired with the Cave Raider Guild, but there seems to be no particular report of a lost Red Whistle.

		// C003 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious
		Jiruo.PlayAnim(2).Facial("Idle.Painful");

		Msg(2005077); // [Jiruo] The Red Whistle you found was still new. It must be Tiare's.
		Msg(2005078); // [Jiruo] It seems certain that Tiare was caught up in some kind of accident.

		// C005 ---------------------------------------------------------------
		Jiruo.PlayAnim(7).Facial("Idle.Normal");

		Msg(2005079); // [Jiruo] But I am not convinced. With Tiare's physical ability...
		Msg(2005080); // [Jiruo] I highly doubt he'd meet a fatal accident in a place like that...

		// C006 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Jiruo.PlayAnim(2, 0.f);

		// Display the protagonist's character. With a sad expression.
		Adv.MsgHide();
		Player.Facial("Idle.Sad");
		Adv.Wait(3.f);

		// C007 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Msg(2005081); // [Jiruo] With this, the search for Tiare will be called off.

		// Settle quest: Search for Tiare
		Adv.QuestClear(41);

		// C008 ---------------------------------------------------------------
		Jiruo.PlayAnim(0).Facial("Idle.Painful");

		Msg(2005082); // [Jiruo] But you, who got along well with Tiare...

		// C009 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Normal");

		Msg(2005083); // [Jiruo] Personally, I will not forbid you even from searching for clues.
		Msg(2005084); // [Jiruo] As long as it does not get in the way of your usual cave raiding, keep an eye on it from now on.

		// C011 ---------------------------------------------------------------
//		Player.Facial("Idle.Normal");
		Ctrl.SwitchCamera(2);

		// The protagonist's character nods.
		Adv.MsgHide();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C012 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Jiruo.PlayAnim(7);

		Msg(2005085); // [Jiruo] But be sure you never forget.
		Msg(2005086); // [Jiruo] No matter whose life it is, the Abyss swallows it without the slightest hesitation.

		// C014 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Angry");

		Msg(2005087); // [Jiruo] That...
		Msg(2005088); // [Jiruo] This is the reality of the Abyss. Always be prepared.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Remove Nat and Dorothea from supporters
		Adv.DelEventSupporter();

		// MIA_2_005_31 to
		SetEventNo(200531);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_005_31Return to the orphanage and talk to Jiruo (move)
	//*************************************************************************
	//*************************************************************************
	//	Scenario control: a certain amount of game time has passed
	//
	//	To some extent, in-game narrative time has passed since the previous event,
	//	Please prepare a structure like that.
	//
	//	The previous event refers to the following event.
	//	MIA_2_005_30Return to the orphanage and talk to Jiruo
	//
	//	For the flag conditions, similar conditions were set before, so
	//	Please set it accordingly.
	//
	//	* For this quest's trigger conditions, from a game-design standpoint
	//	Also factor in the condition that the criteria to become a Blue Whistle have been met when triggering this.
	//*************************************************************************
//*****************************************************************************
//	MIA_2_006 "Deep" arc: Best Friend 5
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_006_10Accept the promotion quest to Blue Whistle
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage, classroom (where Jiruo is)
	//	[Time]: Morning (not a requirement, but the intended image)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: On the map of Jiruo's fixed position, when you talk to Jiruo,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Deep200610_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Deep200610_TalkJiruo");
		// Generic character conversation event considering sub-scenarios
		else return Checking_PostCommonTalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Jiruo conversation
	//-------------------------------------------------------------------------
	void Deep200610_TalkJiruo()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(140);

		// Character loading
		auto Player = Ctrl.SpawnPlayer();
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo");

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam01_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(2, Player);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Adv.PlayBgm(32, 2.f); // Mysterious

		Jiruo.PlayAnim(7);

		Msg(2006001); // [Jiruo] ...Listen carefully. I have a request I want to entrust to you.

		// MIA_3_019_10Merged with "Survey request about a mysterious entity"
		// C001 ---------------------------------------------------------------
		Msg(3019001); // [Jiruo] Lately, there are reports of attacks by an unknown foe in the lower part of the 1st Layer.
		Msg(3019002); // [Jiruo] There is talk it may be a new species of primeval creature, but no solid information yet.

		// C003 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Angry");
		
		Msg(3019003); // [Jiruo] Probably, by my hunch...

		// C004 ---------------------------------------------------------------
		// Jiruo shakes his head
		Jiruo.PlayAnim(0).Facial("Idle.Normal");
		
		Msg(3019004); // [Jiruo] No, giving a preconceived notion is not good.
		Msg(3019005); // [Jiruo] If you encounter some "special being" on the 1st Layer, report it to me.

		Jiruo.PlayAnim(7);

		Msg(2006002); // [Jiruo] You must complete this request alone.
		Msg(2006003); // [Jiruo] If you can complete the request by yourself...
		Msg(2006004); // [Jiruo] I'll allow you to graduate from being a Red Whistle. Understood?

		// C005 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		// Protagonist nods
		Adv.MsgHide();
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(1.f);

		// C006 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Jiruo.PlayAnim(0);

		Msg(2006005); // [Jiruo] You can take your time. But don't push yourself.

		// Accept quest: Blue Whistle Trial
		Adv.QuestOrders(42);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_2_006_11 to
		SetEventNo(200611);

		// MIA_3_019Start: Legendary robot (interference device)
		SetEvVal(EEventValue::SUB_LEGENDARY_ROBOT, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_006_11Accept the promotion quest to Blue Whistle (move)
	//*************************************************************************
	//*************************************************************************
	//	MIA_2_006_20Complete the promotion quest to Blue Whistle
	//
	//	[Condition]: State of having cleared the promotion quest to Blue Whistle
	//	[Location]: Belchero Orphanage, classroom (where Jiruo is)
	//	[Time]: Evening (not a requirement, but the intended image)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: On the map of Jiruo's fixed position, when you talk to Jiruo,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Deep200620_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Deep200620_TalkJiruo");
		// Generic character conversation event considering sub-scenarios
		else return Checking_PostCommonTalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Jiruo conversation
	//-------------------------------------------------------------------------
	void Deep200620_TalkJiruo()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(1, Player);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Player.LookAt(Jiruo, true);
		Jiruo.LookAt(Player, true);
		pause(); pause(); Adv.FadeIn();

		// MIA_3_019_40Merged with "Report on the 1st Layer interference device"
		Msg(3019008); // [Jiruo] ...I understand.
		Msg(3019009); // [Jiruo] The opponent you fought on the 1st Layer is, without a doubt, the "special being" from the report.
		Msg(3019010); // [Jiruo] At least it's clear it isn't a primeval creature.
		Msg(3019011); // [Jiruo] It may be... a Relic that moves on its own. Something like a robot.

		// C005 ---------------------------------------------------------------
		// Here, show the protagonist and act as if thinking.
		Adv.MsgClose();
		Player.PlayAnim(15);
		Adv.Wait(1.5f);

		// C006 ---------------------------------------------------------------
		Jiruo.PlayAnim(5, bLoop: false);
		Adv.MsgOpen();
		Player.PlayAnim(0).Facial("Idle.Normal");

		Msg(3019012); // [Jiruo] True, there is no report of such a Relic.
		
		// C007 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious
		Jiruo.PlayAnim(2).Facial("Idle.Angry");

		Msg(3019013); // [Jiruo] But I have a hunch. Most likely...

		// C008 ---------------------------------------------------------------
		Jiruo.PlayAnim(0).Facial("Idle.Normal");

		Msg(3019014); // [Jiruo] No, never mind.
		Msg(3019015); // [Jiruo] Actually, even in the 2nd Layer and the layers below, there are sometimes reports of attacks by an unidentified foe.
		Msg(3019016); // [Jiruo] From here on, you may encounter guys like that. Be prepared.

//		Msg(2006008); // [Jiruo] ...It seems you were able to complete the request.
		Msg(2006009); // [Jiruo] As promised, you have graduated from Red Whistle. Your Blue Whistle is ready.
		Msg(2006010); // [Jiruo] Go to the Director.

		// Settle quest: Blue Whistle Trial
		Adv.QuestClear(42);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_2_006_30 to
		SetEventNo(200630);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_006_30Promote to Blue Whistle
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage, Director's office
	//	[Time]: Night
	//	[Weather]: unspecified
	//
	//	Note: On the map of Belchero's fixed position, when you talk to Belchero,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Deep200630_TalkEvent(const int id)
	{
		// Belchero
		if(id == 130) OnExecEvent(n"Deep200630_TalkBelchero");
		// Generic character conversation event considering sub-scenarios
		else return Checking_PostCommonTalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Belchero conversation
	//-------------------------------------------------------------------------
	void Deep200630_TalkBelchero()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Make the player a Blue Whistle
		GetPlayer().ModularCharacterComponent.SyncChangeWhistle(
			EWhistleRank::WR_Blue, true
		);

		// Character loading
		auto Player   = Ctrl.SpawnPlayer();
		auto Belchero = Ctrl.SpawnActor(130, "0130Belchero");
		Belchero.PlayAnimNo = 20;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomNightScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam40_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam40_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Belchero);
		Ctrl.BindSwitcher(2, Player);

		// C001 ---------------------------------------------------------------
		Adv.PlayBgm(28); // Daily life 1
		Ctrl.SwitchCamera(1, false);

		Player.Facial("Idle.Surprise_One");
		Adv.Wait(0.1f);
		pause(); pause(); Adv.FadeIn(2.f);

		Msg(2006012); // [Belchero] I’ve heard from Jiruo...
		Msg(2006013); // [Belchero] I hear you cleared the Blue Whistle trial.

		// C003 ---------------------------------------------------------------
		Msg(2006014); // [Belchero] Come on, take it. This is your Blue Whistle.
		Adv.MsgClose();

		// C004 ---------------------------------------------------------------
		// Here, display the Blue Whistle graphic as a cut-in.
		// Popup: Blue Whistle
		auto Pic2015 = Ctrl.SpawnPicture(2015, true).Hide();

		Belchero.PlayAnim(29);
		Adv.Wait(0.5f);

		Pic2015.In(true);
		Adv.PlayBgm(102, 1.f); // Whistle rank up

		// No.03 Blue Whistle Cave Raider [Became a Blue Whistle]
		ULibUtilities::UnlockAchievement(3);

		Adv.Wait(2.f);
		Pic2015.Out();

		// C005 ---------------------------------------------------------------
		Belchero.PlayAnim(20);
		Adv.PlayBgm(28); // Daily life 1
		Adv.Wait(0.5f);

		Msg(2006015); // [Belchero] Do you understand what it means to be a Blue Whistle?
		Msg(2006016); // [Belchero] From now on, you're not an Apprentice Red Whistle, but a full-fledged Cave Raider.
		Msg(2006017); // [Belchero] In other words...
		Msg(2006018); // [Belchero] It means earn more. Being in the red is strictly forbidden.

		// C009 ---------------------------------------------------------------
		Belchero.Facial("Idle.Amazed");

		Msg(2006019); // [Belchero] Just because you became a Blue Whistle doesn't mean you can escape... being strung up naked, you know?

		// C010 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		// Display the protagonist's character, surprised
		Adv.MsgHide();
		Player.PlayAnim(2);
		Adv.Wait(2.f);

		// C011 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Msg(2006020); // [Belchero] Exemption from being strung up naked starts at Moon Whistle.

		// C012 ---------------------------------------------------------------
		Belchero.Facial("Idle.Normal");

		Msg(2006021); // [Belchero] Outrageous failures, and swiping Relics...

		// C013 ---------------------------------------------------------------
		Belchero.Facial("Idle.Angry_Close");

		Msg(2006022); // [Belchero] Also, a huge loss means being strung up naked!

		// C014 ---------------------------------------------------------------
		Belchero.Facial("Idle.Normal");

		Msg(2006023); // [Belchero] Remember this very, very well. From now on, earn more.

		// C015 ---------------------------------------------------------------
		Belchero.Facial("Idle.Amazed");

		Msg(2006024); // [Belchero] I expect earnings befitting a Blue Whistle.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Promote to Blue Whistle
		SetWhistle(EWhistleRank::WR_Blue);
		// Remove item: Red Whistle
		MIAStatus::PlayerDecItem(4307, 1, true);
		// Add item: Blue Whistle
		MIAStatus::PlayerAddItem(4308, 1, true);

		// MIA_2_007_10 to
		SetEventNo(200710);

		EventStatus.EventCleared(140);

		// Update Shiggy quest on whistle rank up
		UpdateShiggyQuest();
		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_2_007 "Deep" arc: Best Friend 6
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_007_10Dangerous primeval creature investigation request
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: Morning (not a requirement)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: On the map of Jiruo's fixed position, when you talk to Jiruo,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Deep200710_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Deep200710_TalkJiruo");
		// Generic character conversation event considering sub-scenarios
		else return Checking_PostCommonTalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Jiruo conversation
	//-------------------------------------------------------------------------
	void Deep200710_TalkJiruo()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(140);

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

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(2007020); // [Jiruo] ...You came at a good time.
		Msg(2007021); // [Jiruo] I just happened to have a request I wanted to leave to you.

		// C003 ---------------------------------------------------------------
		// *** Display the request contents in Information
		// > To verify one of the rumors,
		// > ecological survey of (rather dangerous) primeval creatures
		// > The protagonist accepts.
		// Plan 1: find the colony, so
		// Arrive at a specific point
		// Plan 2: a point where that primeval creature can be observed
		// Find
		// Plan 3: a primeval animal's dung (<- item)
		// Find it and bring it back
		// For now, in the scenario, "a specific point in the 2nd Layer"
		// Assume that arriving there is the next flag.

		// Accept quest: 2nd Layer Survey
		Adv.QuestOrders(44);

		// C004 ---------------------------------------------------------------
		Jiruo.PlayAnim(7);

		Msg(2007022); // [Jiruo] You were only just promoted to Blue Whistle. This difficulty is about right for you.
		Msg(2007023); // [Jiruo] First, aim for the "2nd Layer".
		Msg(2007024); // [Jiruo] You are probably not yet used to cave raiding around there, so do not neglect thorough preparation.

		// C007 ---------------------------------------------------------------
		Jiruo.PlayAnim(0).Facial("Idle.Sad_Close");

		Msg(2007025); // [Jiruo] If you cannot complete this mission either, you may have to give back your Blue Whistle.

		// C008 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Normal");

		Msg(2007026); // [Jiruo] Keep that in mind as you go cave raiding.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_2_007_11 to
		SetEventNo(200711);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_007_40Report on the primeval creatures and Tiare
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Belchero Orphanage, classroom (where Jiruo is)
	//	[Time]: Night (<- not a requirement)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: On the map of Jiruo's fixed position, when you talk to Jiruo,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Deep200740_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Deep200740_TalkJiruo");
		// Generic character conversation event considering sub-scenarios
		else return Checking_PostCommonTalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Jiruo conversation
	//-------------------------------------------------------------------------
	void Deep200740_TalkJiruo()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Jiruo, true).PlayAnim(14, 0.f).Facial("Idle.Sad");
		Jiruo.LookAt(Player, true);
		pause(); pause(); Adv.FadeIn(1.f);

		Player.PlayAnim(0);

		Msg(2007063); // [Jiruo] ...You're back. It seems you completed the request.

		// Settle quest: 2nd Layer Survey
		Adv.QuestClear(44);

		// C002 ---------------------------------------------------------------
		Adv.PlayBgm(31); // Heroic
		Adv.MsgHide();
		Player.PlayAnim(14).Facial("Idle.Sad_Close");
		Adv.Wait(1.f);

		Jiruo.PlayAnim(2);

		Msg(2007064); // [Jiruo] Hmm? What about Tiare?

		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		Player.PlayAnim(0, 0.f).Facial("Idle.Sad");
		Jiruo.PlayAnim(0, 0.f).Facial("Idle.Sad");
		Adv.Wait(2.f);
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(2007065); // [Jiruo] So that happened...
		Msg_(2007066);// [Jiruo] ......

		Player.Facial("Idle.Normal");
		Jiruo.PlayAnim(7).Facial("Idle.Normal");

		Msg(2007067); // [Jiruo] Tiare's physical ability was high to begin with, but to think it was to this extent...
		Msg(2007068); // [Jiruo] If he grew that much in this short a time, it might have something to do with a Relic.

		Jiruo.Facial("Idle.Angry");

		Msg(2007069); // [Jiruo] I'll report to the proper authorities about this...

		Jiruo.Facial("Idle.Normal");

		Msg(2007070); // [Jiruo] I will keep it secret from the orphanage students. Do not tell anyone else.

		Jiruo.PlayAnim(0);

		Msg(2007071); // [Jiruo] Tiare was still a Red Whistle. For him to have dove as far as the 2nd Layer means...

		Jiruo.Facial("Idle.Sad");

		Msg(2007072); // [Jiruo] It is treated as suicide. From now on, no search will be conducted.

		Jiruo.Facial("Idle.Normal");

		Msg(2007073); // [Jiruo] In addition to Riko and Reg, if yet another Cave Raider is treated as a suicide...
		Msg(2007074); // [Jiruo] Everyone will be unsettled. I want to avoid that. You understand?

		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		Msg(2007075); // [Jiruo] However, you are a Blue Whistle. Searching for Tiare within the depth limit is no problem.
		Msg(2007076); // [Jiruo] But make sure it does not interfere with regular cave raiding.
		Msg(2007077); // [Jiruo] ...That is the end of what I have to say.

		Adv.MsgClose();
		Adv.BlackFadeOut(2.f);

		// MIA_2_007_41 to
		SetEventNo(200741);

		// Reset the number of cleared event quests.
		EventStatus.EventCleared(140);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_007_41Report on the primeval creatures and Tiare (move)
	//*************************************************************************
	//*************************************************************************
	//	Scenario control: a certain amount of game time has passed
	//
	//	Specifically, what condition to set is up to game design convenience
	//	I'd like you to decide, but to some extent, from the previous event, in the game
	//	Please prepare a structure in which "story time" has elapsed.
	//
	//	The previous event refers to the following event.
	//	MIA_2_007_40Report on the primeval creatures and Tiare
	//
	//	For the flag conditions, similar conditions were set before, so
	//	Please set it accordingly.
	//*************************************************************************
	//*************************************************************************
	//	MIA_2_007_50Accept the promotion quest to Moon Whistle
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//			:MIA_4_021_10Face-to-face with Ozen already cleared
	//			:MIA_4_036_20Jiruo evaluates the cave raiding is not in progress
	//			:MIA_4_040_10Asked by Nat for help is not in progress
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: Morning (<- not a requirement)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you talk to Jiruo.
	//
	//	*Occurrence conditions
	//	 Also factor in the condition that the criteria to become a Moon Whistle have been met when triggering this.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Deep200750_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Deep200750_TalkJiruo");
		// Generic character conversation event considering sub-scenarios
		else return Checking_PostCommonTalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Jiruo conversation
	//-------------------------------------------------------------------------
	void Deep200750_TalkJiruo()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(140);

		// Character loading
		auto Player = Ctrl.SpawnPlayer();
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo");

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam01_C2");

		// Bind to camera
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(1, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Jiruo.Facial("Idle.Angry");
		pause(); pause(); Adv.FadeIn();

		Jiruo.PlayAnim(7,0.6f);

		Msg(2007080); // [Jiruo] ...The request I want to entrust to you this time will be quite difficult.

		// C002 ---------------------------------------------------------------
		// *** Game information
		// Display the request contents.
		// Basically, go to the inner area of the Abyss 2nd Layer, and
		// It is to accomplish some kind of mission.

		// Accept quest: Moon Whistle Trial
		Adv.QuestOrders(47);

		// C003 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious
		Msg(2007081); // [Jiruo] If you are able to complete this mission...

		Jiruo.Facial("Idle.Normal");

		Msg(2007082); // [Jiruo] I intend to recommend you for promotion to Moon Whistle.

		Jiruo.PlayAnim(0);

		Msg(2007083); // [Jiruo] You understand what I mean, right?

		// C006 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		// Protagonist nods
		Adv.MsgHide();
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(1.f);

		// C007 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Msg(2007084); // [Jiruo] Graduation from the Blue Whistle depends on this request's success or failure.

		Jiruo.PlayAnim(7).Facial("Idle.Angry");

		Msg(2007085); // [Jiruo] Put the strength you've built so far to full use and show me.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_2_007_51 to
		SetEventNo(200751);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_007_51Accept the Moon Whistle promotion quest (move)
	//
	//	Regarding this, we will not prepare a scenario in particular. Therefore,
	//	Please make the quest complete by the game-side process alone.
	//*************************************************************************
	//*************************************************************************
	//	MIA_2_007_60Promote to Moon Whistle
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//			: State of having cleared the promotion quest to Moon Whistle
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: Night (<- not a requirement)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: On the map of Jiruo's fixed position, when you talk to Jiruo,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Deep200760_TalkEvent(const int id)
	{
		// Jiruo
		if(id == 140) OnExecEvent(n"Deep200760_TalkJiruo");
		// Generic character conversation event considering sub-scenarios
		else return Checking_PostCommonTalkEvent(id);

		return true;
	}
	//-------------------------------------------------------------------------
	//	Jiruo conversation
	//-------------------------------------------------------------------------
	void Deep200760_TalkJiruo()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer();
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo");

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam01_C2");

		// Bind to camera
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(1, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		// Settle quest: Moon Whistle Trial
		Adv.QuestClear(47);

		Msg(2007088); // [Jiruo] ...I see. Were you able to complete the mission safely?

		Jiruo.PlayAnim(7);

		Msg(2007089); // [Jiruo] Honestly, I thought this time would be difficult.

		Jiruo.PlayAnim(0);

		Msg(2007090); // [Jiruo] For a while longer, you need to gain cave raiding experience as a Blue Whistle, I thought.

		Jiruo.Facial("Idle.Angry");

		Msg(2007091); // [Jiruo] But...

		Jiruo.Facial("Idle.Normal");

		Msg(2007092); // [Jiruo] It seems that you surpassed my expectations.

		// C006 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		MsgHide();

		// Here, display the Moon Whistle graphic as a cut-in.
		Adv.Wait(0.5f);
		auto Pic2016 = Ctrl.SpawnPicture(2016, true).In(true);
		Adv.PlayBgm(102, 1.f); // Whistle rank up

		// No.04 Moon Whistle Cave Raider [Became a Moon Whistle]
		ULibUtilities::UnlockAchievement(4);

		Adv.Wait(2.f);
		Pic2016.Out();

		Msg(2007093); // [Jiruo] ...Take this. This is your Moon Whistle.

		Adv.PlayBgm(Adv.GameBgmNo);

		Msg(2007094); // [Jiruo] I arranged it just in case, but it did not go to waste.

		// C009 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Msg(2007095); // [Jiruo] I had no idea that you would become a Moon Whistle.
		Msg(2007096); // [Jiruo] From now on, you and I... are not teacher and student.
		Msg(2007097); // [Jiruo] The same Moon Whistle... it becomes a senior and junior relationship.
		Msg(2007098); // [Jiruo] You must realize that you are now an example to your companions at the orphanage, and that you should guide them.

		// Accept quest: 3rd Layer Survey
		Adv.QuestOrders(48);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Promote to Moon Whistle
		SetWhistle(EWhistleRank::WR_Moon);
		// Remove item: Blue Whistle
		MIAStatus::PlayerDecItem(4308, 1, true);
		// Add item: Moon Whistle
		MIAStatus::PlayerAddItem(4309, 1, true);

		// Make the player a Moon Whistle
		GetPlayer().ModularCharacterComponent.SyncChangeWhistle(
			EWhistleRank::WR_Moon, true
		);

		// MIA_2_007_80 to
		SetEventNo(200780);

		// Reset the number of cleared event quests.
		EventStatus.EventCleared(140);

		// Update Shiggy quest on whistle rank up
		UpdateShiggyQuest();
		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_007_81Nanachi's first appearance (move)
	//*************************************************************************
	//*************************************************************************
	//	Scenario control: meet the conditions for promotion to Black Whistle
	//
	//	In game-design terms, once the conditions for promotion to Black Whistle are met, the next event
	//	It becomes possible to occur.
	//*************************************************************************
//*****************************************************************************
//	MIA_2_008 "DeepArc Best Friend 7
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_008_11Accept the Black Whistle promotion quest (move)
	//*************************************************************************
	//*************************************************************************
	//	Scenario control: meet the conditions for promotion to Black Whistle
	//
	//	In game-design terms, once the conditions for promotion to Black Whistle are met,
	//	The next event can occur.
	//*************************************************************************
//*****************************************************************************
//	MIA_3_001 Side Quest arc Relic Collector: Part 1
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_001_21Return to the orphanage
	//*************************************************************************
	void Sub300121_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Relic Collector: Part 1 cleared
		EvCleared(EEventValue::SUB_RELIC_COLLECTOR_1);
		EventStatus.EventCleared();

		Adv.WarpPlayer(n"FromSt00_3");

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent(false);
	}
//*****************************************************************************
//	MIA_3_005 Subquest arc: Mysterious Cave Raiding Party 1
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_005_10Accept a high-grade Relic recovery request
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Jiruo on this map, this event occurs.
	//*************************************************************************
	void Sub300510_TalkJiruo()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(140);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Jiruo, true);
		Jiruo.LookAt(Player, true);
		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn();

		Msg(3005001); // [Jiruo] ...{NAME}huh.
		Msg(3005002); // [Jiruo] A Relic recovery request has come in. Are you interested?

		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		Msg(3005003); // [Jiruo] It is a request from a cave raiding party that left a Relic behind in the 2nd Layer.
		Msg(3005004); // [Jiruo] Apparently they were attacked by a primeval creature and had to leave it behind.

		Jiruo.PlayAnim(8);

		Msg(3005005); // [Jiruo] The Relic to recover is unappraised, but it is estimated to be a Grade-3 or Grade-2 Relic.
		Msg(3005006); // [Jiruo] The recovery point information was provided by the cave raiding party.

		Jiruo.PlayAnim(0);

		Msg(3005007); // [Jiruo] As for the reward, we agreed to split the earnings in half.

		Jiruo.PlayAnim(7);

		Msg(3005008); // [Jiruo] Once you are ready, head to the 2nd Layer.

		// Accept quest: Relic Recovery Request
		Adv.QuestOrders(59);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.StopBgm();

		SetEvVal(EEventValue::SUB_CAVE_RAIDER, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_3_007 Subquest arc: Mysterious Cave Raiding Party 3
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_007_10Deliver the recovered Relic
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: Evening (-> not a requirement, but image-wise)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Jiruo on this map, this event occurs.
	//*************************************************************************
	void Sub300710_TalkJiruo()
	{
		Adv.StopBgm(1.5f);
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

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(3007001); // [Jiruo] ...I see. Those Cave Raiders are probably a group that came from a foreign country.
		Msg(3007002); // [Jiruo] Indeed, legally, ownership of a Relic is finalized only when it is finally brought back to the surface.

		Jiruo.PlayAnim(7);

		Adv.PlayBgm(32); // Mysterious

		Msg(3007003); // [Jiruo] But Cave Raiders belonging to the Cave Raider Guild in Orth don't think that way.
		Msg(3007004); // [Jiruo] By tacit agreement, it goes to whoever found it first.
		Msg_(3007005); // [Jiruo] (That said, depending on the Relic's grade, fights to seize them often break out)

		Jiruo.PlayAnim(0);

		Msg(3007006); // [Jiruo] ...Well, fine. The Relic retrieval mission I gave you is now complete.
		Msg(3007007); // [Jiruo] Here’s your reward.

		// Settle quest: Relic Recovery Request
		Adv.QuestClear(59);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// "Mysterious Cave Raiding Party" cleared
		EvCleared(EEventValue::SUB_CAVE_RAIDER);
		EventStatus.EventCleared(140);

		Adv.StopBgm();

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_3_017 Subquest arc: A Certain Wish
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_017_10Accept a request to offer a Relic
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//			:MIA_2_004_10"Search for materials together with Tiare" already cleared
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you examine the bulletin board in the classroom.
	//*************************************************************************
	void Sub301710_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		HideEventMakeSure(n"EvBulletinBoard");

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 29, n"EvCam_S301710_C1");		//Bulletin board only camera29

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);

		Adv.PlayBgm(28); // Daily life 1

		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(3017001); // [Bulletin Board] Once again this year, the death anniversary of my husband, who was a Cave Raider, draws near.
		Msg(3017002); // [Bulletin Board] I ask this every year, but please offer a Relic where the Wind-Riding Windmill can be seen well.
		Msg(3017003); // [Bulletin Board] My husband lost his life there. If you offer the Relic he loved, I'm sure it will make him happy.
		Msg(3017004); // [Bulletin Board] Please, I kindly ask this of you.
		Msg(3017005); // [Information] It seems a Relic to offer to the deceased is placed together on the bulletin board.

		int sel = Choice(
			// [Choice 1] Accept this request.
			3017006,
			// [Choice 2] Ignore request (For now).
			3017007
		);

		// [Choice 1] Accept this request.
		if(sel == 0)
		{
			// Popup: Relic to offer(4907)
			auto Pic2039 = Ctrl.SpawnPicture(2039, true).In();

			Msg(3017008); // [Information]{NAME}picked up the Relic placed on the bulletin board.

			Pic2039.Out();

			Msg(3017009); // [Information] You decided to dive into the Abyss, aiming for the Wind-Riding Windmill of the 1st Layer.

			// Here, player control becomes available.
			// This means this request has been accepted.

			SetEvVal(EEventValue::SUB_WISH, 1);

			// Accept quest: To the Wind-Riding Windmill
			Adv.QuestOrders(53);
			// Add item: Relic to offer
			MIAStatus::PlayerAddItem(4907, 1, false);

			// Update event state
			UpdateEvent();
		}
		// [Choice 2] Ignore request (For now).
		else
		{
			// Player control becomes available as is.
			// -> It does not count as accepting the request, and when you check the bulletin board,
			// It starts again from this event's first process.
			Adv.StopBgm();

			Adv.MsgClose();
			Adv.BlackFadeOut();

			HideEventMakeSure(n"EvBulletinBoard", false);
		}

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_3_017_30Report request completion
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you examine the bulletin board in the classroom.
	//*************************************************************************
	void Sub301730_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 29, n"EvCam_S301710_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(3017013); // [Jiruo] ...So it's already the season for that request, huh.

		// C002 ---------------------------------------------------------------
//		Ctrl.ExecSeq(SeqIn(Jiruo, Player));
		Player.LookAt(Jiruo);
		Jiruo.PlayAnim(7);

		Msg(3017014); // [Jiruo] You finished placing the Relic down there?

		// C003 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C004 ---------------------------------------------------------------
		Msg(3017015); // [Jiruo] That client must have cared deeply about her husband.
		Msg(3017016); // [Jiruo] Year after year... I heard it has continued for nearly 20 years.

		// C006 ---------------------------------------------------------------
		// Protagonist surprise

		// C007 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Jiruo.PlayAnim(0).LookAt(Player);

		Msg(3017017); // [Jiruo] Let me get you the reward.

		// Settle quest: To the Wind-Riding Windmill
		Adv.QuestClear(53);

		// "A Certain Wish" cleared
		EvCleared(EEventValue::SUB_WISH);
		EventStatus.EventCleared();

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.WarpPlayer(n"EvCam_S301710_C1");

		// Update event state
		UpdateEvent();

		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_3_019 Subquest arc: Legendary robot (interference device)
//*****************************************************************************
	// Merged into the promotion quest to Blue Whistle
	//*************************************************************************
	//	MIA_3_019_10Survey request about a mysterious entity
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Jiruo on this map, this event occurs.
	//
	//	Once the event above is cleared, the interference device placed on the 1st Layer
	//	Set it to be displayed. Battle becomes possible.
	//	However, regarding the interference devices on the layers from the 2nd Layer to the 5th Layer,
	//	do not place them yet.
	//*************************************************************************
	//*************************************************************************
	//	MIA_3_019_40Report on the 1st Layer interference device
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Jiruo on this map, this event occurs.
	//*************************************************************************
//*****************************************************************************
//	MIA_3_021 Subquest arc: Scorching Survival
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_021_10Accept the high-temperature region ecology survey
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Jiruo on this map, this event occurs.
	//*************************************************************************
	void Sub302110_TalkJiruo()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(140);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Player.LookAt(Jiruo, true);
		Jiruo.LookAt(Player, true);

		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn();

		Msg(3021001); // [Jiruo] ...Hm?\n{NAME}huh.
		Msg(3021002); // [Jiruo] Good timing. I have a small favor to ask.
		Msg(3021003); // [Jiruo] Something urgent came up, and the request I accepted likely won't be finished in time.

		// C004 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Problem");

		Msg(3021004); // [Jiruo] I'm looking for a replacement. It would be reassuring if you did it. How about it?

		// C005 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		Jiruo.PlayAnim(7).Facial("Idle.Normal");

		Msg(3021005); // [Jiruo] The request is an ecology survey of primeval creatures in the high-temperature area of the 3rd Layer.
		Msg(3021006); // [Jiruo] There's not much time until the deadline.

		// C007 ---------------------------------------------------------------
		Jiruo.PlayAnim(8);

		Msg(3021007); // [Jiruo] The details are summarized. Dive right away.

		// Accept quest: High-Temperature Region Ecology Survey
		Adv.QuestOrders(65);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::SUB_BURNING_SURVIVAL, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_3_028 Subquest arc: Companions
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_028_10Accept request to defeat a Head-tail
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Jiruo on this map, this event occurs.
	//*************************************************************************
	void Sub302810_TalkJiruo()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(140);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Player.LookAt(Jiruo, true);
		Jiruo.LookAt(Player, true).Facial("Idle.Angry");

		Jiruo.PlayAnim(2, 0.f);

		Adv.PlayBgm(31); // Mysterious
		pause(); pause(); Adv.FadeIn();


		Msg(3028001); // [Jiruo] A bad situation has occurred. A Head-tail was confirmed on the 4th Layer.

		// C002 ---------------------------------------------------------------
		Player.PlayAnim(2).Facial("Idle.Angry");

		Msg(3028002); // [Jiruo] A subjugation squad has already headed out, but the situation doesn't look good.

		// C003 ---------------------------------------------------------------
		Jiruo.PlayAnim(7);

		Msg(3028003); // [Jiruo] To provide support, our orphanage will also send out a hunting party.
		Msg(3028004); // [Jiruo] You will lead the subjugation squad. Head to the site at once.

		// Accept quest: Hunting Party
		Adv.QuestOrders(68);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::SUB_FRIEND, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_3_028_40Report defeating the Head-tail
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Jiruo on this map, this event occurs.
	//*************************************************************************
	void Sub302840_TalkJiruo()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Jiruo              = Ctrl.SpawnActor(140, "0140Jiruo",              true, 1.f);
		auto SolitaryCaveRaider = Ctrl.SpawnActor(530, "0530SolitaryCaveRaider", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 11, n"EvCam01_C4");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(2, SolitaryCaveRaider);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Player.LookAt(Jiruo, true);
		Jiruo.LookAt(Player, true);

		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn();

		Msg(3028014); // [Jiruo] Looks like you managed to defeat the Head-tail.

		// Settle quest: Hunting Party
		Adv.QuestClear(68);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C002 ---------------------------------------------------------------
		Jiruo.SetPos(-0.3f, false);
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(2, Jiruo);
		Ctrl.SwitchCamera(2, false);

		Player.LookAt(SolitaryCaveRaider, true);
		Jiruo.LookAt(SolitaryCaveRaider, true).PlayAnim(1, 0.f);
		SolitaryCaveRaider.LookAt(Jiruo, true).Facial("Idle.Happy");

		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn();
		SolitaryCaveRaider.PlayAnim(1);

		Msg(3028015); // [Solitary Cave Raider] Thanks to you sending backup, I barely made it out alive.

		// C003 ---------------------------------------------------------------
		SolitaryCaveRaider.PlayAnim(0).Facial("Idle.Normal");

		Msg(3028016); // [Jiruo] I see. But this kind of thing goes both ways.
		Msg(3028017); // [Lone Cave Raider] Even so, you folks seem to be raising some pretty skilled Cave Raiders.

		// C005 ---------------------------------------------------------------
		SolitaryCaveRaider.Facial("Idle.Happy").LookAt(Player);

		Msg(3028018); // [Lone Cave Raider] With this one, I'd like to team up.

		// C006 ---------------------------------------------------------------
		Jiruo.PlayAnim(7).LookAt(Player);

		Msg(3028019); // [Jiruo] ...So they say. What will you do,{NAME}?

		// C007 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C008 ---------------------------------------------------------------
		SolitaryCaveRaider.PlayAnim(1).Facial("Idle.Happy");

		Msg(3028020); // [Lone Cave Raider] All right. I'm counting on you!

		// C009 ---------------------------------------------------------------
		Player.Facial("Idle.Happy");
		SolitaryCaveRaider.PlayAnim(0).Facial("Idle.Happy_EyeOpen");

		Msg(3028021); // [Lone Cave Raider] If you need my help, call me anytime!

		// *** No voice *** (information display by the system / delete if unnecessary)

//		Msg(3028022); // [Information] A new supporter was added!

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// "Friends" cleared
		EvCleared(EEventValue::SUB_FRIEND);
		EventStatus.EventCleared(140);

		// Update event state
		UpdateEvent();

		// Show the Aloof Cave Raider
		TalkRaider.Show();
		Adv.StoreTalkActorShowFlag();

		// Player control becomes available here, and the series of quests is completed.
		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_035 Character Quest arc: Orphanage Anniversary
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_035_10Birth Festival preparations
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//			:MIA_2_004Best Friend 3 cleared
	//			:MIA_2_005Best Friend 4 not occurred
	//	Place: Belchero Orphanage
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: On the map of Jiruo's fixed position, when you talk to Jiruo,
	//	 This event occurs.
	//*************************************************************************
	void Chr403510_TalkJiruo()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(140);

		// Character loading
		auto Player   = Ctrl.SpawnPlayer(false, 0.f);
		auto Jiruo    = Ctrl.SpawnActor(140, "0140Jiruo"   , true ,  1.f);
		auto Shiggy   = Ctrl.SpawnActor(150, "0151Shiggy"  , true , -1.f);
		auto Kiyui    = Ctrl.SpawnActor(170, "0170Kiyui"   , true ,  0.f);
		auto Nat      = Ctrl.SpawnActor(160, "0161Nat"     , true ,  1.f);
		auto Doroth   = Ctrl.SpawnActor(390, "0390Dorothea", false, -1.f);
		auto Tiare    = Ctrl.SpawnActor(380, "0380Tiare"   , false,  1.f);
		Doroth.PlayAnimNo = 15;
		Tiare.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam01_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(1, Doroth);
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(2, Shiggy);
		Ctrl.BindSwitcher(2, Kiyui);
		Ctrl.BindSwitcher(2, Nat);
		Ctrl.BindSwitcher(2, Tiare);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Kiyui.LookAt(Nat, true);
		Shiggy.LookAt(Kiyui, true);
		Nat.Facial("Idle.Happy").LookAt(Kiyui, true);
		pause(); pause(); Adv.FadeIn();

		Jiruo.PlayAnim(7);

		Msg(4035001); // [Jiruo] This year too, the Birth Festival season has come.

		// C002 ---------------------------------------------------------------
		Adv.PlayBgm(30); // Daily Life 3
		Doroth.Show();
		Ctrl.SwitchCamera(2);

		Doroth.LookAt(Jiruo);
		Jiruo.PlayAnim(0, 0.f);

		Msg(4035002); // [Nat] Alright! We get to eat something good again this year! Looking forward to it, Kiyui.

		// C003 ---------------------------------------------------------------
		Kiyui.Facial("Idle.Happy");
		Nat.Facial("Idle.Happy_EyeOpen");

		Msg(4035003); // [Kiyui] Yay, I want to eat something yummy

		// C004 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Doroth.PlayAnim(15);
		Shiggy.LookAt(Ctrl.LookAtCamera(Shiggy.SwitchNo), true);
		Nat.LookAt(Ctrl.LookAtCamera(Nat.SwitchNo), true);

		Msg(4035004); // [Dorothea] Um... what is the Birth Festival?

		// C005 ---------------------------------------------------------------
		Jiruo.LookAt(Doroth);
		Doroth.PlayAnim(0);

		Msg(4035005); // [Jiruo] Come to think of it, was this your first time?

		// C006 ---------------------------------------------------------------
		Jiruo.PlayAnim(6);

		Msg(4035006); // [Jiruo] The Birth Festival is an event our orphanage holds every year, to celebrate the children's birthdays.

		// C007 ---------------------------------------------------------------
		Jiruo.PlayAnim(0);

		Msg(4035007); // [Jiruo] In principle, it would be better to do it every month, but...

		// C008 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Sad_Close").NoLook();

		Msg(4035008); // [Jiruo] Quite a few people here don't know their own birthday.

		// C009 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Normal");

		Msg(4035009); // [Jiruo] That is why we set one day a year to celebrate birthdays like this.

		// C010 ---------------------------------------------------------------
		Doroth.PlayAnim(0).PlayAnim(4, bLoop: false);
		Doroth.PlayAnim(1);

		Msg(4035010); // [Dorothea] Huh, is that so.

		// C011 ---------------------------------------------------------------
		Ctrl.BindSwitcher(2, Doroth);
		Doroth.Hide();
		Kiyui.Hide();
		Ctrl.SwitchCamera(2);
		Nat.Facial("Idle.Happy");
		Jiruo.SetPos(0.f).NoLook(true);

		Msg(4035011); // [Nat] There's going to be lots of good food we don't usually get to eat!

		// C012 ---------------------------------------------------------------
		Shiggy.PlayAnim(15).NoLook();
		Nat.Facial("Idle.Happy_EyeOpen");

		Msg(4035012); // [Shiggy] Well, we have to go get those materials ourselves, though...

		// C013 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Jiruo.PlayAnim(7);
		Shiggy.PlayAnim(0, 0.f).LookAt(Ctrl.LookAtCamera(Shiggy.SwitchNo), true);

		Msg(4035013); // [Jiruo] That's how it is. I'll have you all go gather materials too.

		// C014 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Jiruo.PlayAnim(0, 0.f);
		Doroth.LookAtCamera();
		Tiare.LookAtCamera();

		Msg(4035014); // [Jiruo] Nat, Shiggy, go get Soft Meat and Fish Meat.

		// C015 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Shiggy), SeqOut(Nat), SeqIn(Player));

		Msg(4035015); // [Jiruo]{NAME}is 5 Bird Eggs.

		// C016 ---------------------------------------------------------------
		Doroth.PlayAnim(8);
		Ctrl.ExecSeq(SeqOut(Player), SeqIn(Doroth, Ctrl.LookAtCamera()), SeqIn(Tiare, Ctrl.LookAtCamera()));

		Msg(4035016); // [Dorothea] Leader! What about me and Tiare?

		// C017 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Doroth.PlayAnim(1);
		Jiruo.PlayAnim(4, bLoop: false);

		Msg(4035017); // [Jiruo] You and Tiare will prepare the hall.

		// C018 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Doroth.PlayAnim(4, bLoop: false);

		Msg(4035018); // [Dorothea] Okay! Understood!

		Doroth.StopAnim().PlayAnim(8).NoLook();
		Tiare.NoLook();

		Msg(4035019); // [Dorothea] Hey,{NAME}? Looking forward to the Birth Festival*
		Msg(4035020); // [Dorothea] Leave the venue preparations to me, and be sure to bring back the materials!

		// Accept quest: Orphanage Anniversary
		Adv.QuestOrders(73);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_ANNIVERSARY, 1);

		// Update event state
		UpdateEvent();

		// Here, fade to black and end the event. Player control becomes available.
		// -> The next flag is to bring 5 "bird eggs" to Jiruo
		// Talking to him.
		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_4_035_11Birth Festival preparations(Waiting for quest completion)
	//*************************************************************************
	void Chr403511_TalkJiruo()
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

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();
		Jiruo.PlayAnim(7);

		Msg(4035021); // [Jiruo] What is it. Have you gathered 5 Bird Eggs?

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_4_035_20Birth Festival held
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//			:MIA_2_004_10Best Friend 3 cleared
	//			:MIA_2_005_10Best Friend 4 not occurred
	//	Place: Belchero Orphanage
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: On the map of Jiruo's fixed position, while holding 5 "bird eggs"
	//	 This event occurs when you talk to Jiruo.
	//*************************************************************************
	void Chr403520_TalkJiruo()
	{
		// Have not gathered the collectibles
		if(!Adv.CanClearQuest(73))
		{
			Chr403511_TalkJiruo();
			return;
		}

		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player   = Ctrl.SpawnPlayer(true, -1.f);
		auto Jiruo    = Ctrl.SpawnActor(140, "0140Jiruo"   , true , 1.f);
		auto Tiare    = Ctrl.SpawnActor(380, "0380Tiare"   , false, 1.f);
		auto Belchero = Ctrl.SpawnActor(130, "0130Belchero", true , 0.f);
		auto Nat      = Ctrl.SpawnActor(160, "0161Nat"     , true , 0.f);
		auto Shiggy   = Ctrl.SpawnActor(150, "0151Shiggy"  , false, 0.f);
		auto Dorothea = Ctrl.SpawnActor(390, "0390Dorothea", false, 1.f);
		auto Kiyui    = Ctrl.SpawnActor(170, "0170Kiyui"   , true , 0.f);
		Tiare.PlayAnimNo = 0;
		Belchero.PlayAnimNo = 0;
		Dorothea.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam30_C2");
		Ctrl.CreateSwitcher(3, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(4, 10, n"EvCam05_C1");
		Ctrl.CreateSwitcher(5, 10, n"EvCam01_C1");
		Ctrl.CreateSwitcher(6, 10, n"EvCam01_C1");
		Ctrl.CreateSwitcher(7, 10, n"EvCam06_C1");
		Ctrl.CreateSwitcher(8, 10, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(2, Tiare);
		Ctrl.BindSwitcher(3, Belchero);
		Ctrl.BindSwitcher(4, Shiggy);
		Ctrl.BindSwitcher(4, Nat);
		Ctrl.BindSwitcher(4, Dorothea);
		Ctrl.BindSwitcher(6, Kiyui);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Player.LookAt(Jiruo, true);
		Jiruo.LookAt(Player, true);

		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn();
		Jiruo.PlayAnim(7);

		Msg(4035022); // [Jiruo] You're back. Looks like you've gathered the Bird Eggs.

		// Settle quest: Orphanage Anniversary
		Adv.QuestClear(73);

		// C002 ---------------------------------------------------------------
		Jiruo.PlayAnim(0);

		Msg(4035023); // [Jiruo] The Birth Festival will begin soon.
		Msg(4035024); // [Jiruo] Until then, you can rest in your own room.

		// C004 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C005 ---------------------------------------------------------------
		Adv.BlackFadeOut(1.f);
		Adv.StopBgm();

		// C006 ---------------------------------------------------------------
		Ctrl.BindSwitcher(2, Player);
		Ctrl.SwitchCamera(2, false);
		Player.NoLook(true);
		Adv.Wait(2.f);
		pause(); pause(); Adv.FadeIn();

		// Door knock soundSE
		Adv.PlaySe(EEventSE::Knock);
		Adv.Wait(0.5f);

		// C007 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqLookAt(Player, Tiare), SeqIn(Tiare, Player));

		Msg(4035025); // [Tiare]{NAME}, Preparations are done. Let's hurry to the hall.

		// C008 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C009 ---------------------------------------------------------------
		Adv.BlackFadeOut();

		/*
		// FootstepSE
		Adv.PlaySe(EEventSE::Foot_Wood_Light);
		*/

		// C010 ---------------------------------------------------------------
		Jiruo.SetPos(0.f);
		Ctrl.BindSwitcher(3, Jiruo);
		Jiruo.Hide();
		Ctrl.SwitchCamera(3, false);

		Adv.PlayBgm(30); // Daily Life 3
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn();

		Msg(4035026); // [Belchero] Today is our yearly Birth Festival.
		Msg(4035027); // [Belchero] You're all a year older, so this festival is held expecting you to earn more than last year.
		Msg(4035028); // [Belchero] Restore your spirits well, to prepare for cave raiding from tomorrow.

		// C013 ---------------------------------------------------------------
		Belchero.PlayAnim(5, bLoop: false);

		Msg(4035029); // [Belchero] However, do not get carried away.

		// C014 ---------------------------------------------------------------
		Belchero.StopAnim();

		Msg(4035030); // [Belchero] You know what happens if you don't follow orders, don't you?
		Msg(4035031); // [Belchero] I'll leave the rest to you.

		// C016 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Belchero));
		Ctrl.ExecSeq(SeqIn(Jiruo));

		Msg(4035032); // [Jiruo] Yes, Director.
		Msg(4035033); // [Jiruo] Everyone, let's begin.

		// C018 ---------------------------------------------------------------
		Tiare.SetPos(-1.f);
		Ctrl.BindSwitcher(4, Tiare);
		Ctrl.SwitchCamera(4);
		Tiare.Hide();
		Nat.PlayAnim(1).Facial("Idle.Happy").NoLook(true);

		Msg(4035034); // [Nat] All right! Cheers!
		Msg(4035035); // [Everyone] Cheers!


		// C019 ---------------------------------------------------------------
		Tiare.Facial("Idle.Happy");
		Shiggy.Facial("Idle.Happy");
		Dorothea.Facial("Idle.Happy");
//		Ctrl.ExecSeq(SeqOut(Nat), SeqIn(Tiare), SeqIn(Shiggy), SeqIn(Dorothea));
		Nat.PlayAnim(0, 0.f);

// ToDo Simultaneous up to here
//		Msg(4035035); // [Everyone] Cheers!
//		Msg(4035036); // [Dorothea] Cheers!
//		Msg(4035037); // [Tiare] Cheers!

		// C020 ---------------------------------------------------------------
		Shiggy.SetPos(-1.f).Hide();
		Nat.SetPos(1.f).Show();
		Ctrl.BindSwitcher(5, Nat);
		Ctrl.BindSwitcher(5, Shiggy);
		Ctrl.SwitchCamera(5);

		Nat.PlayAnim(1);
		Dorothea.LookAt(Ctrl.LookAtCamera(Dorothea.SwitchNo));
		Tiare.LookAt(Ctrl.LookAtCamera(Tiare.SwitchNo));

		Msg(4035038); // [Nat] This is so good! A flavor I haven't had in a year!

		// C021 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Shiggy, Nat), SeqLookAt(Nat, Shiggy));
		Dorothea.PlayAnim(9,0.2f);
		
		Msg(4035039); // [Shiggy] Hahaha. You said the same thing last year too, Nat.

		// C022 ---------------------------------------------------------------
		Ctrl.BindSwitcher(4, Dorothea);
		Ctrl.BindSwitcher(4, Tiare);
		Tiare.Facial("Idle.Happy");
		Dorothea.SetPos(1.f).Show();
		Tiare.SetPos(-1.f).Show();
		Ctrl.SwitchCamera(4);

		Msg(4035040); // [Dorothea] Mmm, super delicious! I'm definitely joining again next year! Survive this one year!
		Msg(4035041); // [Tiare] I've never eaten anything like this...

		// C024 ---------------------------------------------------------------
		Ctrl.SwitchCamera(6);
		Kiyui.PlayAnim(1).Facial("Idle.Happy");

		Dorothea.PlayAnim(0).Facial("Idle.Normal");

		Msg(4035042); // [Kiyui] Yummy, yummy

		// C025 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);
		Tiare.Facial("Idle.Normal");

		Nat.PlayAnim(0, 0.f).Facial("Idle.Normal");

		Msg(4035043); // [Dorothea] Come to think of it, why do they hold the Birth Festival at this time of year? Do you know the reason?

		// C026 ---------------------------------------------------------------
		Ctrl.SwitchCamera(5);
		Shiggy.Facial("Idle.Normal").LookAtCamera();

		Msg(4035044); // [Shiggy] Ah, that's because White Whistle... Sovereign of Annihilation Lyza's birthday is this month.

		// C027 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);
		Dorothea.PlayAnim(8);

		Msg(4035045); // [Dorothea] Oh, is that so. That's Senior Shiggy for you! You know so much!

		Dorothea.PlayAnim(15);

		Msg(4035046); // [Dorothea] ...Hm? But what does the Sovereign of Annihilation have to do with our orphanage?

		// C029 ---------------------------------------------------------------
		Nat.Hide();
		Ctrl.SwitchCamera(5);
		Dorothea.PlayAnim(0);
		Shiggy.PlayAnim(1);

		Msg(4035047); // [Shiggy] Actually, Lyza is from this Belchero Orphanage.
		Msg(4035048); // [Shiggy] And so, I hear they started holding the Birth Festival in the same month as Lyza's birthday.

		// C031 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);
		Shiggy.PlayAnim(0, 0.f);

		Msg(4035049); // [Dorothea] I didn't know! So that's why Riko lived at this orphanage too!

		Dorothea.PlayAnim(1);

		Msg(4035050); // [Dorothea] Suddenly, I feel a sense of affinity for the Sovereign of Annihilation!

		// C033 ---------------------------------------------------------------
		Ctrl.SwitchCamera(5);

		Msg(4035051); // [Shiggy] Also, Lyza was the Leader's mentor too.

		Shiggy.StopAnim().PlayAnim(1);

		Msg(4035052); // [Shiggy] So it's an orphanage with all kinds of ties to Lyza.

		// C035 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		Ctrl.SwitchCamera(8, false);

		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012).Show();

		Adv.StopBgm();
		pause(); pause(); Adv.FadeIn();

		Msg(4035053); // [Narration] Meanwhile, around that time...

		Adv.MsgClose();
		Adv.BlackFadeOut();
		Pic1012.Hide();

		// C036 ---------------------------------------------------------------
		Tiare.Hide();
		Dorothea.Hide();
		Nat.Show();

		Ctrl.BindSwitcher(4, Player);
		Ctrl.BindSwitcher(4, Nat);
		Ctrl.SwitchCamera(4, false);

		Player.NoLook(true);
		Nat.LookAt(Player, true);
		Tiare.NoLook();
		pause(); pause(); Adv.FadeIn();

		Msg(4035054); // [Nat] Hey, you're not gonna eat that grilled bottled stuff? Then I'll eat it.

		// C037 ---------------------------------------------------------------
		Nat.PlayAnim(13, bLoop: false).Facial("Idle.Happy");
		Player.PlayAnim(6,0.3f).Facial("Idle.Surprise_One").LookAt(Nat);
		Adv.PlayBgm(28); // Daily life 1

		Msg(4035055); // [Nat] Ahh! Yeah, this is really delicious! I love this.

		// C038 ---------------------------------------------------------------
		Player.StopAnim().Facial("Idle.Normal");
		Nat.StopAnim().Facial("Idle.Normal");

		Msg(4035056); // [Nat] Come to think of it, when this came out, I often fought with Riko over it.

		// C039 ---------------------------------------------------------------
		Nat.PlayAnim(1).NoLook();

		Msg(4035057); // [Nat] ...Oh! Tiare hasn't eaten yet either. I'll go grab some.

		Player.PlayAnim(6,0.3f).Facial("Idle.Surprise_One").NoLook();
		Adv.Wait(0.5f);
		Player.PlayAnim(0,0.5f);

		Ctrl.ExecSeq(SeqOut(Nat));

		// C040 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		// C041 ---------------------------------------------------------------
		Tiare.Show();
		Nat.Hide();
		Ctrl.BindSwitcher(7, Nat);
		Ctrl.BindSwitcher(7, Tiare);
		Ctrl.SwitchCamera(7, false);
		pause(); pause(); Adv.FadeIn();

		Nat.PlayAnim(0).PlayAnim(13, bLoop: false).Facial("Idle.Happy");
		Ctrl.ExecSeq(SeqIn(Nat, Tiare));
		Nat.WaitAnime();

		Tiare.PlayAnim(6,0.3f).Facial("Idle.Sad").LookAt(Nat);

		Msg(4035058); // [Tiare] Ah! Please don't eat someone else's bottled food without asking...

		// C042 ---------------------------------------------------------------
		Tiare.PlayAnim(0).Facial("Idle.Normal");
		Nat.PlayAnim(13, bLoop: false).Facial("Idle.Happy");

		Msg(4035059); // [Nat] Mmm! Absolutely delicious!

		// C043 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		Ctrl.SwitchCamera(8, false);
		Pic1012.Show();
		pause(); pause(); Adv.FadeIn();

		Msg(4035060); // [Narration] And so, the night wore on. However...

		// C044 ---------------------------------------------------------------
		// Note: Want to show Belchero Orphanage as seen from outdoors	//Changed to blackout

		Msg(4035061); // [Narration] It goes without saying that Nat, who even helped himself to someone else's cooking, was strung up naked.
		Msg(4035062); // [Nat] Aaahhh!

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Orphanage Anniversary cleared
		EvCleared(EEventValue::CHR_ANNIVERSARY);
		EventStatus.EventCleared(140);

		Adv.WarpPlayer(n"FromSt00_3");

		// Update event state
		UpdateEvent();

		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_036 Character quest arc: Master and Disciple
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_036_10Jiruo accompanies the cave raid
	//
	//	[Condition]: [Red Whistle] (Apprentice) -> Can dive to the 1st Layer
	//			: or
	//			: Blue Whistle (full-fledged) -> can delve to the 2nd Layer
	//			:MIA_2_003_80Return to the Orphanage cleared
	//			:MIA_2_007_50Accept Moon Whistle promotion quest, not cleared
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Jiruo on this map, this event occurs.
	//*************************************************************************
	void Chr403610_TalkJiruo()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(140);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Adv.PlayBgm(28); // Daily life 1
		
		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Jiruo, true);
		Jiruo.LookAt(Player, true);
		pause(); pause(); Adv.FadeIn();

		Msg(4036001); // [Jiruo] ...{NAME}huh.

		// C002 ---------------------------------------------------------------
		Jiruo.PlayAnim(8);

		Msg(4036002); // [Jiruo] This is a good opportunity. I'll accompany the cave raid for a while.
		Msg(4036003); // [Jiruo] It's so I can see with my own eyes whether you're managing properly in the Abyss.

		Adv.MsgClose();
		Player.PlayAnim(6, 0.3f).Facial("Idle.Surprise_One").Facial("Idle.Normal");
		Adv.Wait(0.5f);
		Player.PlayAnim(0,0.5f);
		Jiruo.PlayAnim(0).Facial("Idle.Problem");

		Msg(4036004); // [Jiruo] ...Don't make a face like that.

		Jiruo.Facial("Idle.Normal");

		Msg(4036005); // [Jiruo] Think about it. Don't you think it's better than me secretly following you?
		Msg(4036006); // [Jiruo] I have nothing to say on my end.

		Jiruo.PlayAnim(8);

		Msg(4036007); // [Jiruo] You can cave raid however you like. Come on, let's go.

		// Accept quest: Accompany Jiruo
		Adv.QuestOrders(74);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_JIRUO_MASTER, 1);

		// Make Jiruo a supporter
		Adv.AddEventSupporter(3);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	Game control: Jiruo accompanies
	//
	//	Jiruo forcibly accompanies as a supporter.
	//*************************************************************************
//*****************************************************************************
//	MIA_4_037 Character Quest arc: My Master Lyza
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_037_10Hear about Lyza from Jiruo
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//			:MIA_4_036_20"Jiruo evaluates the cave raiding" already cleared
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Jiruo on this map, this event occurs.
	//*************************************************************************
	void Chr403710_TalkJiruo()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(140);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Player.LookAt(Jiruo, true);
		Jiruo.LookAt(Player, true);

		pause(); pause(); Adv.FadeIn();

		Msg(4037001); // [Jiruo] ...You want details about my mentor, you say?

		// C002 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C003 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious
		Jiruo.PlayAnim(7);

		Msg(4037002); // [Jiruo] Ah, all right. I'll tell you.
		Msg(4037003); // [Jiruo] You may already know, but my mentor is...
		Msg(4037004); // [Jiruo] "Sovereign of Annihilation" -- she is called Lyza the Annihilator.

		// C006 ---------------------------------------------------------------
		Jiruo.PlayAnim(0).Facial("Idle.Sad").NoLook();

		Msg(4037005); // [Jiruo] Lyza has already set out on her Last Dive.

		Adv.MsgClose();
		Player.PlayAnim(2).Facial("Idle.Painful");
		Adv.Wait(2.f);

		// C007 ---------------------------------------------------------------
		Jiruo.PlayAnim(7);

		Msg(4037006); // [Jiruo] You can never meet again. Not anywhere but the bottom of the Abyss. That person...

		// C008 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Jiruo.PlayAnim(0).Facial("Idle.Normal");

		Msg(4037007); // [Jiruo] She really was a selfish person.

		// C009 ---------------------------------------------------------------
		Jiruo.PlayAnim(3).Facial("Idle.Painful");

		Msg(4037008); // [Jiruo] When drunk they always rampaged, and no one could control them.

		// C010 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.PlayAnim(3).Facial("Idle.BitterSmile");
		Adv.Wait(2.f);
		Player.PlayAnim(0).Facial("Idle.Talk");
		Adv.Wait(1.f);
		Player.Facial("Idle.Normal");

		Adv.MsgOpen();
		Jiruo.PlayAnim(0).Facial("Idle.Normal").LookAt(Player);

		Msg(4037009); // [Jiruo] ...Hm? You ask why I chose a person like that as my master?

		// C011 ---------------------------------------------------------------
		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In();

		Msg(4037010); // [Jiruo] Well...

		// C012 ---------------------------------------------------------------
		// Event background: Lyza's still image(Monochrome)
		auto Pic1021 = Ctrl.SpawnPicture(1021, true).In();

		Adv.PlayBgm(32); // Mysterious

		Msg(4037011); // [Jiruo] It was overwhelming. Everything was overwhelming.
		Msg(4037012); // [Jiruo] She sees through a person's heart and mercilessly drives them toward adventure...

		// C014 ---------------------------------------------------------------
		auto Pic1022 = Ctrl.SpawnPicture(1022, true).In();

		Msg(4037013); // [Jiruo] Wild as she was, she had a straightforward strength that drew people in.

		// C015 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1012);
		Ctrl.DestroyPicture(Pic1021);
		Ctrl.DestroyPicture(Pic1022);
		Player.Hide();
		Jiruo.SetPos(0.f).Facial("Idle.Angry").NoLook(true);
		pause(); pause(); Adv.FadeIn();

		Msg(4037014); // [Jiruo] I'll say this. I have regretted my own choices more times than I can count.

		// C016 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Normal");

		Msg(4037015); // [Jiruo] But still...

		// C017 ---------------------------------------------------------------
		Jiruo.PlayAnim(8);

		Msg(4037016); // [Jiruo] The thought of changing to another master never even occurred to me.

//		// ***No voice*** (situation explanation by the system)
//		Msg(4037017); // [Information]{NAME}'s skill went up a little!

		// * This quest has no reward, so provisionally the skill-up process
		//  I tried adding it. Delete it if unnecessary.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// "My Teacher Lyza" cleared
		EvCleared(EEventValue::CHR_LYZA);
		EventStatus.EventCleared(140);

		// Encyclopedia Lyza the Annihilator
		ReleaseCharacter( 30, 0);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
// 	MIA_4_038 Character Quest arc: A Certain Girl's Story
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_038_10Hear about Riko from Jiruo
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//			:MIA_4_037_10Hear about Lyza from Jiruo cleared
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Jiruo on this map, this event occurs.
	//
	//	* However, if it occurs consecutively after clearing the quest above, there is a chance it will be annoying
	//	 So I want to add a condition to avoid that. For example, something like the following.
	//	- After the quest above, in-game time became the next day.
	//	- After the quest above, has dived into the Abyss at least once.
	//
	//	* However, do not trigger this event if the following conditions are met.
	//	·MIA_4_001_10the series from Encounter with the girl who got a stomachache
	//	 A situation where a Riko-related subquest is accepted and not yet cleared.
	//	·MIA_4_011_10the series from "Encounter with the cloaked boy"
	//	 A situation where a Reg-related subquest is accepted and not yet cleared.
	//*************************************************************************
	void Chr403810_TalkJiruo()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(140);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Riko   = Ctrl.SpawnActor( 10, "0010Riko",  true,   1.f);
		auto Reg    = Ctrl.SpawnActor( 20, "0020Reg",   false, -1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo", true,   1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(2, Riko);
		Ctrl.BindSwitcher(2, Reg);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
//		Jiruo.PlayAnim(3, 0.f);
		Adv.PlayBgm(32); // Mysterious
		pause(); pause(); Adv.FadeIn();

		Jiruo.PlayAnim(5, 0.f,bLoop: false).WaitAnime().PlayAnim(1 ,0.6f);

		Msg(4038001); // [Jiruo] ...Good grief. That one gave me a hard time.

		// C002 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Player, Jiruo));
		Jiruo.PlayAnim(8).LookAt(Player);

		Msg(4038002); // [Jiruo] Hm? No, never mind. I was just remembering the past a little.

		// C003 ---------------------------------------------------------------
		Jiruo.PlayAnim(0);

		Msg(4038003); // [Jiruo] ...Long ago, I was entrusted with a child by my master, Lyza.
		Msg(4038004); // [Jiruo] So that child can choose any path...
		Msg(4038005); // [Jiruo] So they can find an adventure of their own...

		// C006 ---------------------------------------------------------------
		Jiruo.PlayAnim(7);

		Msg(4038006); // [Jiruo] I was asked to watch over and guide them while helping with that.
		Msg(4038007); // [Jiruo] But that child...

		// C008 ---------------------------------------------------------------
		Jiruo.PlayAnim(0);

		Msg(4038008); // [Jiruo] From the start, I chose only one path.
		Msg(4038009); // [Jiruo] No, even before choosing, other paths probably never even caught their eye.
		Msg(4038010); // [Jiruo] For that child, the only path was to aim for White Whistle and go see the bottom of the Abyss.
		Msg(4038011); // [Jiruo] One day, she set off for her mother... no, even more than that, she departed as if called by the Abyss.

		int sel = Choice(
			// [Choice 1] Do you mean Riko?
			4038012,
			// [Choice 2] Who is she?
			4038013
		);

		// [Choice 1] Do you mean Riko?
		if(sel == 0)
		{
			// C012 -----------------------------------------------------------
			Adv.MsgClose();
			Player.PlayAnim(2).Facial("Idle.Talk");
			Adv.Wait(2.f);
			Player.PlayAnim(0).Facial("Idle.Normal");

			Jiruo.PlayAnim(8);

			Msg(4038014); // [Jiruo] Ah, that's right. Did you know about Riko? Did you hear it from Nat or Shiggy?

			// C013 -----------------------------------------------------------
			// Protagonist nod performance.
			Adv.MsgClose();
			Player.PlayAnim(4, bLoop: false).WaitAnime();
		}
		// [Choice 2] Who is she?
		else
		{
			// C014 -----------------------------------------------------------
			Adv.MsgClose();
			Player.PlayAnim(10, bLoop: false).Facial("Idle.Talk");
			Adv.Wait(3.f);
			Player.StopAnim().Facial("Idle.Normal");

			Jiruo.PlayAnim(8);

			Msg(4038015); // [Jiruo] She's called... Riko. Do you at least know the name?

			// C015 -----------------------------------------------------------
			// Protagonist nod performance.
			Adv.MsgClose();
			Player.PlayAnim(4, bLoop: false).WaitAnime();

			// C016 -----------------------------------------------------------
			Msg(4038016); // [Jiruo] I see. So you heard it from Nat and Shiggy.
		}

		// C017 ---------------------------------------------------------------
		Jiruo.PlayAnim(0);

		Msg(4038017); // [Jiruo] She departed for the bottom of the Abyss just before you arrived at this orphanage.

		Jiruo.PlayAnim(7).NoLook();

		Msg(4038018); // [Jiruo] Right about now, where in the world are they and what are they doing...

		// C019 ---------------------------------------------------------------
		// Considering load time, with a blackout
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		Ctrl.SwitchCamera(2, false);

		// Set to daytime
		int AbyssTime = GetAbyssTime();
		Adv.SetAbyssTimeAndReset(11, 0);

		// Event background: flower garden
		auto Pic1074 = Ctrl.SpawnPicture(1074, bIsUMG: false).Show();
		Riko.Facial("Idle.Sneeze");

		Adv.Wait(1.f);
		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn(1.f);
		Riko.PlayAnim(2).PlayAnim(25, bLoop: false);

		Msg(4038019); // [Riko] Bweh-choo!!!

		// C020 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal");

		Msg_(4038020);// [Riko] ......
		Msg(4038021); // [Riko] ...I wonder. I feel like someone's gossiping about me.

		// C022 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Reg, Riko));

		Msg(4038022); // [Reg] ...What do you mean? I was sure you had been hit by that plant's pollen just now.

		// Return to Belchero Orphanage

//		// ***No voice*** (situation explanation by the system)
//		Msg(4038023); // [Information]{NAME}'s skill went up a little!

		// *** This quest has no reward, so
		// Provisionally tried adding a skill-up process.
		// If unnecessary, please delete it.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Restore the time
		Adv.SetAbyssTimeAndReset(AbyssTime / 100, AbyssTime % 10);

		// "A Certain Girl's Story" cleared
		EvCleared(EEventValue::CHR_GIRL_STORY);
		EventStatus.EventCleared(140);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_039 Character quest arc: To Ozen
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_039_10Accompany Jiruo to Seeker Camp
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//			:MIA_4_023_20Battle with the primeval creature in the flower field ended already cleared
	//			: ↑ Because without this condition, a situation where Ozen is not at Seeker Camp would exist.
	//			:MIA_4_038_10"Hear about Riko from Jiruo" already cleared
	//	[Location]: Belchero Orphanage classroom
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	* However, if it occurs consecutively after clearing the quest above, it will be annoying
	//	 There is a possibility, so I want to add a condition to avoid that. For example, something like the following.
	//	 - After the quest above, in-game time became the next day.
	//	 - After the quest above, has dived into the Abyss at least once.
	//
	//	Note: If you talk to Jiruo on this map, this event occurs.
	//*************************************************************************
	void Chr403910_TalkJiruo()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(140);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(28); // daily life1
		Player.LookAt(Jiruo, true);
		Jiruo.LookAt(Player, true);

		pause(); pause(); Adv.FadeIn();

		Msg(4039001); // [Jiruo] ...Hey,{NAME}. Have you ever met the Unmovable Sovereign at Seeker Camp?

		// C002 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C003 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious
		Jiruo.PlayAnim(7);

		Msg(4039002); // [Jiruo] I see. That's convenient. The Unmovable Sovereign is a troublesome person.

		// C004 ---------------------------------------------------------------
		Player.PlayAnim(2);
		Jiruo.Facial("Idle.Painful");

		Msg(4039003); // [Jiruo] Even I get quite nervous introducing someone I don't know well to the Unmovable Sovereign.

		// C005 ---------------------------------------------------------------
		Jiruo.PlayAnim(0).NoLook();

		Msg(4039004); // [Jiruo] If you displease the Unmovable Sovereign, unfortunate accidents often occur.

		// C006 ---------------------------------------------------------------
		Player.Facial("Idle.Painful");
		Jiruo.PlayAnim(5, bLoop: false);

		Msg(4039005); // [Jiruo] Even if the Unmovable Sovereign only meant it as a light pat.

		// C007 ---------------------------------------------------------------
		Player.PlayAnim(0).Facial("Idle.Normal");
		Jiruo.LookAt(Player);

		Msg(4039006); // [Jiruo] That's why I'll have you come with me. We're going to see the Unmovable Sovereign now.
		Msg(4039007); // [Jiruo] There's a lot of luggage to take to Seeker Camp. Help carry it.

		// Accept quest: Gift for the Unmovable Sovereign
		Adv.QuestOrders(80);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_OZEN, 1);

		// Make Jiruo a supporter
		Adv.AddEventSupporter(3);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	Game control: Jiruo accompanies
	//
	//	Jiruo accompanies as a supporter.
	//*************************************************************************
//*****************************************************************************
//	MIA_4_040 Character Quest arc: Nat's Feelings
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_040_10Asked by Nat for help
	//
	//	[Condition]: [Red Whistle] (Apprentice) -> Can dive to the 1st Layer
	//			: or
	//			: Blue Whistle (full-fledged) -> can delve to the 2nd Layer
	//			:MIA_2_003_80Return to the Orphanage cleared
	//			:MIA_2_007_50Accept Moon Whistle promotion quest, not cleared
	//	[Location]: Belchero Orphanage, somewhere (where Nat is)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	* As an exceptional trigger condition, once Moon Whistle or above,
	//	 Set this event so it does not trigger.
	//
	//	Note: This event occurs when you talk to Nat on this map.
	//*************************************************************************
	void Chr404010_TalkNat()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player    = Ctrl.SpawnPlayer(false, -1.f);
		auto Nat       = Ctrl.SpawnActor(160, "0161Nat",      true,   1.f);
		auto Dorothea0 = Ctrl.SpawnActor(390, "0390Dorothea", false, -1.f);
		auto Dorothea1 = Ctrl.SpawnActor(391, "0391Dorothea");
		Dorothea0.PlayAnimNo = 0;
		Dorothea1.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale_Dark);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam30_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam31_C1");
		Ctrl.CreateSwitcher(3, 10, n"EvCam30_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Nat);
		Ctrl.BindSwitcher(1, Dorothea0);
		Ctrl.BindSwitcher(3, Dorothea1);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Nat.LookAtCamera(true);
		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn();

		Msg(4040001); // [Nat] ...Hey,{NAME}. Are you close with Dorothea?

		// C003 ---------------------------------------------------------------
		// Here, show the protagonist character and have them nod.
		Adv.MsgClose();
		Ctrl.ExecSeq(SeqIn(Player, Nat), SeqLookAt(Nat, Player));
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C004 ---------------------------------------------------------------
		Msg(4040002); // [Nat] Then, won't you come with me on Dorothea's cave raid?

		int sel = Choice(
			// [Choice 1] Accept Nat's request.
			4040003,
			// [Choice 2] Refuse Nat's request (For now).
			4040004
		);

		// [Choice 1] Accept Nat's request.
		if(sel == 0)
		{
			EventStatus.EventOrders(160);

			// C005 -----------------------------------------------------------
			Nat.PlayAnim(1).Facial("Idle.Happy");

			Msg(4040005); // [Nat] I see, that helps! I'll go call Dorothea for a bit!

			// C006 -----------------------------------------------------------
			Adv.MsgClose();
			Adv.BlackFadeOut();
			Player.Hide();
			Dorothea0.Show();
			Ctrl.SwitchCamera(1, false);
			Nat.LookAt(Dorothea0, true).PlayAnim(0, 0.f).Facial("Idle.Normal");
			Dorothea0.LookAt(Nat);
			Adv.TimeElapsed();

			// C007 -----------------------------------------------------------
			Msg(4040006); // [Dorothea] What do you need, Senior Nat?

			// C008 -----------------------------------------------------------
			Nat.PlayAnim(6);

			Msg(4040007); // [Nat] The Leader asked me to. He wants to check your ability right now.
			Msg(4040008); // [Nat] So after this, me and{NAME}and we're going cave raiding together.
			Msg(4040009); // [Nat] We'll go around about 3 spots in the shallower parts of the 1st Layer.

			// C011 -----------------------------------------------------------
			Adv.PlayBgm(30); // Daily Life 3
			Dorothea0.PlayAnim(8).PlayAnim(4, bLoop: false);

			Msg(4040010); // [Dorothea] Understood, Senior Nat! I'll do my very best!
			Msg(4040011); // [Nat] Then go get ready for cave raiding.

			// C013 -----------------------------------------------------------
			Dorothea0.Facial("Idle.Happy").PlayAnim(10,0.2f);
			Nat.PlayAnim(0);

			Msg(4040012); // [Dorothea] Okay!

			// C014 -----------------------------------------------------------
			Adv.MsgClose();
			Adv.BlackFadeOut();

			/*
			// Footsteps SE
			Adv.PlaySe(EEventSE::Foot_Wood_Light);
			*/

			Ctrl.BindSwitcher(2, Player);
			Ctrl.BindSwitcher(2, Nat);
			Player.Show();
			Ctrl.SwitchCamera(2, false);

			Player.LookAt(Nat, true);
			Nat.LookAt(Player, true);
			Adv.TimeElapsed();

			// C015 -----------------------------------------------------------
			Msg(4040013); // [Nat] ...Hm? Why I asked you to come along, you say?

			// C016 -----------------------------------------------------------
			Nat.PlayAnim(10).Facial("Idle.Painful").NoLook();

			Msg(4040014); // [Nat] Well... I'm not good with that loud, noisy type.

			// C017 -----------------------------------------------------------
			Nat.PlayAnim(0).Facial("Idle.Normal").LookAt(Player);

			Msg(4040015); // [Nat] So I was thinking of getting you to help...

			// C018 -----------------------------------------------------------
			// Here, the protagonist does some acting. Hanging their head, or looking exasperated, and so on.
			Adv.MsgClose();
			Player.PlayAnim(14,0.4f).Facial("Idle.Amazed");
			Adv.Wait(2.f);

			// C019 -----------------------------------------------------------
			Ctrl.SwitchCamera(3);

			Dorothea1.PlayAnim(9);

			Msg(4040016, 391); // [Dorothea] I'm all readied up!

			// C020 -----------------------------------------------------------
			Dorothea1.PlayAnim(7,0.6f).Facial("Idle.Happy");

			Msg(4040017, 391); // [Dorothea] Come on, let's go! Off to make a legend!

			// Accept quest: Nat's Request
			Adv.QuestOrders(75);

			Adv.MsgClose();
			Adv.BlackFadeOut();

			// Player control becomes available here. This means the request has been accepted.
			SetEvVal(EEventValue::CHR_NAT, 1);

			// Make Nat and Dorothea supporters
			Adv.AddEventSupporter(5, 10);

			// Update event state
			UpdateEvent();

			Adv.StopBgm();
			Adv.OnSaveAndEndEvent();
		}
		// [Choice 2] Refuse Nat's request (For now).
		else if(sel == 1)
		{
			Nat.PlayAnim(3).Facial("Idle.Painful");

			Msg(4040018); // [Nat] Are you serious?! You could at least help me that much...

			// Player control becomes available as is.
			// -> It does not count as accepting the request, and when you talk to Nat,
			// It starts again from this event's first process.

			Adv.StopBgm();
			Adv.OnEndEvent();
		}
	}
//*****************************************************************************
//	MIA_4_042 Character Quest arc: Friends
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_042_20Return to the orphanage with Nat and Dorothea
	//
	//	[Condition]: [Red Whistle] (Apprentice) -> Can dive to the 1st Layer
	//			: or
	//			: Blue Whistle (full-fledged) -> can delve to the 2nd Layer
	//			:MIA_2_003_80Return to the Orphanage cleared
	//			:MIA_2_007_50Accept Moon Whistle promotion quest, not cleared
	//
	//	[Location]: Belchero Orphanage, exterior
	//	[Time]: Evening (not a requirement, but the intended image)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you return to Belchero Orphanage.
	//
	//	* As an exceptional trigger condition, once Moon Whistle or above,
	//	 Set this event so it does not trigger.
	//*************************************************************************
	void Chr404220_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Nat      = Ctrl.SpawnActor(160, "0160Nat",      true,  1.f);
		auto Dorothea = Ctrl.SpawnActor(390, "0391Dorothea", true, -1.f);
		Dorothea.PlayAnimNo = 14;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C404220");

		// Bind to camera
		Ctrl.BindSwitcher(1, Nat);
		Ctrl.BindSwitcher(1, Dorothea);

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);


		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Dorothea.LookAtCamera();
		Nat.LookAtCamera(true);
		Adv.Wait(2.0f);
		Adv.PlayBgm(29); // Daily life 2
		pause(); pause(); Adv.FadeIn(3.f);

		Msg(4042028); // [Nat] All right. We all returned safely!

		Dorothea.LookAt(Nat);

		Msg(4042029); // [Nat] I'll go report about Dorothea and the rest to the Leader, so we split up here!

		Dorothea.NoLook();

		Msg_(4042030);// [Dorothea] ......

		// C005 ---------------------------------------------------------------
		Nat.LookAt(Dorothea);

		Msg(4042031); // [Nat] Your ability... well, I think it was ordinary.

		// C006 ---------------------------------------------------------------
		Dorothea.PlayAnim(3).LookAt(Nat);
		Nat.PlayAnim(10);

		Msg(4042032); // [Nat] You're still a newcomer, so that's plenty.

		// C007 ---------------------------------------------------------------
		Dorothea.PlayAnim(1).Facial("Idle.Happy");
		Adv.PlayBgm(28); // Daily life 1
		Nat.PlayAnim(0);

		Msg(4042033); // [Dorothea] Senior Nat... thank you.

		// C008 ---------------------------------------------------------------
		Dorothea.PlayAnim(0).Facial("Idle.Normal");
		Nat.PlayAnim(17);

		Msg(4042034); // [Nat] I don't need any thanks. I just said what I thought.

		// C009 ---------------------------------------------------------------
		Dorothea.PlayAnim(1).Facial("Idle.Happy");
		Nat.PlayAnim(0);

		Msg(4042035); // [Dorothea] That's not it. It's because I was happy.

		// C010 ---------------------------------------------------------------
		Dorothea.Facial("Idle.Happy");

		Msg(4042036); // [Dorothea] Didn't you cheer me up about Raul?

		// C011 ---------------------------------------------------------------
		Dorothea.PlayAnim(0).Facial("Idle.Normal");

		Msg(4042037); // [Nat] Hm? Ah... W-Was that how it was?

		// C012 ---------------------------------------------------------------
		Dorothea.PlayAnim(8).Facial("Idle.Happy");

		Msg(4042038); // [Dorothea] You're so kind, Nat.

		// C013 ---------------------------------------------------------------
		Dorothea.Facial("Idle.Normal");
		Nat.PlayAnim(17).Facial("Idle.BitterSmile");

		Msg(4042039); // [Nat] I-I-I-It's nothing!

		// C014 ---------------------------------------------------------------
		Dorothea.PlayAnim(10).Facial("Idle.Happy");
		Nat.PlayAnim(10).Facial("Idle.Normal");

		Msg(4042040); // [Dorothea] I'm all better now!

		// C015 ---------------------------------------------------------------
		Dorothea.Facial("Idle.Normal").PlayAnim(8);
		Nat.PlayAnim(0);
		
		Msg(4042041); // [Dorothea] If I'm going to aim to be like Riko, I have to change my mindset...!

		// C016 ---------------------------------------------------------------
		Nat.PlayAnim(12);

		Msg(4042042); // [Nat] Ah, yeah... that's right. I'm glad you're feeling better.
		Msg(4042043); // [Nat] I don't know about aiming to be like Riko, but a Cave Raider has to be tough.

		// C018 ---------------------------------------------------------------
		Dorothea.PlayAnim(9).Facial("Idle.Happy");
		Nat.PlayAnim(0);

		Msg(4042044); // [Dorothea] Yes! Please keep looking after me, Nat!

		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);

		// Nat cleared
		EvCleared(EEventValue::CHR_NAT);
		EventStatus.EventCleared(160);

		// Remove Nat and Dorothea from supporters
		Adv.DelEventSupporter();

		// Update event state
		UpdateEvent();

		Adv.WarpPlayer(n"FromSt00_3");

		// Player control becomes available here, and the series of quests is completed.
		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_043 Character quest arc: Shiggy 1
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_043_10Primeval creature survey request from Shiggy
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage - somewhere (<- classroom? where Shiggy is)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you talk to Shiggy on this map.
	//*************************************************************************
	void Chr404310_TalkShiggy()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(150);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam51_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Shiggy);

		const int QuestNo = GetCurrentShiggyQuest(1);
		const FMIAQuestInfo QuestInfo = MIADatabase::GetMIAQuestInfo(QuestNo);
		const int EnemyID = QuestInfo.TargetEnemies[0].Id;

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn();

		Msg(4043001); // [Shiggy] ...Hey,{NAME}. I have a small favor to ask.

		// C002 ---------------------------------------------------------------
		Shiggy.PlayAnim(15);
		Ctrl.ExecSeq(SeqIn(Player, Shiggy), SeqLookAt(Shiggy, Player));
		Shiggy.Facial("Idle.Painful");

//		Msg(4043002); // [Shiggy] Now, "{ENEMY}", I'm looking into a primeval creature.
		auto MsgInfo = MIADatabase::GetEventMessage(4043002);
		MsgInfo.Message = Adv.GI.FTextReplaceEnemyName(MsgInfo.Message, EnemyID);
		Adv.Msg(4043002, MsgInfo, LogParam: EnemyID);

		// C003 ---------------------------------------------------------------
		Shiggy.PlayAnim(0).Facial("Idle.Normal");

//		Msg(4043003); // [Shiggy] If, "{ENEMY}" if you meet it, will you tell me where in the Abyss it was?
		MsgInfo = MIADatabase::GetEventMessage(4043003);
		MsgInfo.Message = Adv.GI.FTextReplaceEnemyName(MsgInfo.Message, EnemyID);
		Adv.Msg(4043003, MsgInfo, LogParam: EnemyID);

		// C004 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(1.f);

		// Accept quest: Primeval Creature of Interest
		Adv.QuestOrders(QuestNo);

		// C005 ---------------------------------------------------------------
		Shiggy.PlayAnim(1).Facial("Idle.Happy");

		Msg(4043004); // [Shiggy] Thanks. I'm counting on you.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_SHIGGY_1, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_4_043_20Report the primeval creature to Shiggy
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage - somewhere (<- classroom? where Shiggy is)
	//	[Time]: Not specified (anytime OK)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Such as having encountered the primeval creature requested by Shiggy,
	//	 with the gameplay conditions cleared, when you talk to "Shiggy",
	//	 This event is expected to occur.
	//*************************************************************************
	void Chr404320_TalkShiggy()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam51_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Shiggy);

		const int QuestNo = GetCurrentShiggyQuest(1);
		const FMIAQuestInfo QuestInfo = MIADatabase::GetMIAQuestInfo(QuestNo);
		const int EnemyID = QuestInfo.TargetEnemies[0].Id;

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(28); // Daily life 1

		Shiggy.Facial("Idle.Surprise_One");
		pause(); pause(); Adv.FadeIn();

		Shiggy.PlayAnim(2);

		Msg(4043005); // [Shiggy] ...Huh? You met the primeval creature I asked for?

		// C002 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Player, Shiggy), SeqLookAt(Shiggy, Player));
		Shiggy.Facial("Idle.Normal");

//		Msg(4043006); // [Shiggy] Oh. "{ENEMY}", so it was in a place like this...
		auto MsgInfo = MIADatabase::GetEventMessage(4043006);
		MsgInfo.Message = Adv.GI.FTextReplaceEnemyName(MsgInfo.Message, EnemyID);
		Adv.Msg(4043006, MsgInfo, LogParam: EnemyID);

		// C003 ---------------------------------------------------------------
		Shiggy.PlayAnim(1).Facial("Idle.Happy");

		Msg(4043007); // [Shiggy] Thank you,{NAME}. As thanks, take this.

		// Settle quest: Primeval Creature of Interest
		Adv.QuestClear(QuestNo);

		Shiggy.PlayAnim(0).Facial("Idle.Happy_EyeOpen");

		Msg(4043008); // [Shiggy] ...Keep it a secret from Nat, okay?

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// To the next quest number for "Shiggy 1"
		IncEvVal(EEventValue::CHR_SHIGGY_1_QUEST_NO);

		// Can Shiggy 2 be accepted?
		if(GetCurrentShiggyQuest(2) != 0)
		{
			// "Shiggy 1" cleared
			EvCleared(EEventValue::CHR_SHIGGY_1);
			// Re-accept "Shiggy 2"
			SetEvVal(EEventValue::CHR_SHIGGY_2, 0);
		}
		// Can Shiggy 1 be accepted?
		else if(GetCurrentShiggyQuest(1) != 0)
		{
			// Re-accept "Shiggy 1"
			SetEvVal(EEventValue::CHR_SHIGGY_1, 0);
		}
		else
		{
			// "Shiggy 1" cleared
			EvCleared(EEventValue::CHR_SHIGGY_1);
		}
		EventStatus.EventCleared(150);

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_044 Character quest arc: Shiggy 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_044_10Relic survey request from Shiggy
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Belchero Orphanage - somewhere (<- classroom? where Shiggy is)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you talk to Shiggy on this map.
	//*************************************************************************
	void Chr404410_TalkShiggy()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(150);

		// Character loading
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy");

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam51_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Shiggy);

		const int QuestNo = GetCurrentShiggyQuest(2);
		const FMIAQuestInfo QuestInfo = MIADatabase::GetMIAQuestInfo(QuestNo);
		const int ItemID = QuestInfo.TargetItems[0].Id;

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn();

		Shiggy.PlayAnim(7);

//		Msg(4044001); // [Shiggy] ...Hey,{NAME}. "{ITEM}", that Relic, have you ever obtained one?
		auto MsgInfo = MIADatabase::GetEventMessage(4044001);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, ItemID);
		Adv.Msg(4044001, MsgInfo, LogParam: ItemID);

		// C002 ---------------------------------------------------------------
		Shiggy.PlayAnim(0);

		Msg(4044002); // [Shiggy] I kind of want to actually see this Relic.

		// C003 ---------------------------------------------------------------
		Shiggy.PlayAnim(1).Facial("Idle.Happy");

//		Msg(4044003); // [Shiggy] If, "{ITEM}" if you get it, will you show it to me too?
		MsgInfo = MIADatabase::GetEventMessage(4044003);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, ItemID);
		Adv.Msg(4044003, MsgInfo, LogParam: ItemID);

		// Accept quest: Sought After Relic
		Adv.QuestOrders(QuestNo);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_SHIGGY_2, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_4_044_20Report the Relic to Shiggy
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Belchero Orphanage, Kiyui's room
	//	[Time]: Not specified (anytime OK)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: While holding the Relic specified by Shiggy,
	//	 It is assumed this event occurs when you talk to Shiggy.
	//*************************************************************************
	void Chr404420_TalkShiggy()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy");

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam51_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Shiggy);

		const int QuestNo = GetCurrentShiggyQuest(2);
		const FMIAQuestInfo QuestInfo = MIADatabase::GetMIAQuestInfo(QuestNo);
		const int ItemID = QuestInfo.TargetItems[0].Id;

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Shiggy.Facial("Idle.Surprise_One");
		pause(); pause(); Adv.FadeIn();

		Shiggy.PlayAnim(2);

//		Msg(4044004); // [Shiggy] ...Ah! This is "{ITEM}", isn't it!
		auto MsgInfo = MIADatabase::GetEventMessage(4044004);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, ItemID);
		Adv.Msg(4044004, MsgInfo, LogParam: ItemID);

		// C002 ---------------------------------------------------------------
		Shiggy.PlayAnim(0).PlayAnim(4, bLoop: false).Facial("Idle.Normal");

		Msg(4044005); // [Shiggy] Oh, interesting.
		Msg(4044006); // [Shiggy] Seeing it only in the Recorded Relics, I didn't really understand, but the real thing is like this.

		// C004 ---------------------------------------------------------------
		Shiggy.StopAnim(0).PlayAnim(1).Facial("Idle.Happy");

		Msg(4044007); // [Shiggy] Thank you,{NAME}! I learned a lot!

		// C005 ---------------------------------------------------------------
//		// ***No voice*** (situation explanation by the system)
//		Msg(4044008); // [Information]{NAME}'s skill went up a little!

		// Settle quest: Sought After Relic
		Adv.QuestClear(QuestNo, false);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// To the next quest number for "Shiggy 2"
		IncEvVal(EEventValue::CHR_SHIGGY_2_QUEST_NO);

		// Can Shiggy 1 be accepted?
		if(GetCurrentShiggyQuest(1) != 0)
		{
			// "Shiggy 2" cleared
			EvCleared(EEventValue::CHR_SHIGGY_2);
			// Re-accept "Shiggy 1"
			SetEvVal(EEventValue::CHR_SHIGGY_1, 0);
		}
		// Can Shiggy 2 be accepted?
		else if(GetCurrentShiggyQuest(2) != 0)
		{
			// Re-accept "Shiggy 2"
			SetEvVal(EEventValue::CHR_SHIGGY_2, 0);
		}
		else
		{
			EvCleared(EEventValue::CHR_SHIGGY_2);
		}
		EventStatus.EventCleared(150);

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_045 Character quest arc: Shiggy 3
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_045_10Obtain primeval creature info from Shiggy
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage - somewhere (<- classroom? where Shiggy is)
	//	[Time]: Not specified (anytime OK)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you talk to Shiggy on this map.
	//
	//	* For this event, each time the gameplay conditions are met,
	//	 It is assumed to occur many times in a random (?) way.
	//	 So the same event can be reused in any situation
	//	 The quest structure has been established.
	//*************************************************************************
/*
Cut the event(2021/06/21)

	void Chr404510_TalkShiggy()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(150);

		// Character loading
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy");

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam51_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Shiggy);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(28); // Daily life 1

		Shiggy.NoLook(true);
		pause(); pause(); Adv.FadeIn();

		Msg(4045001); // [Shiggy] ...Hey, will you listen? I got a little information about primeval creatures.

		// *** Below, display only one line for the corresponding layer.

// ToDo Is the corresponding layer random? The layer you can dive to?
		int sel = FMath::RandRange(1, 5);

		// (1) Line for a primeval creature on the Abyss 1st Layer
		if(sel == 1)
		{
			Shiggy.PlayAnim(15);

			Msg(4045002); // [Shiggy] Apparently it's a primeval creature that mainly lives in the 1st Layer of the Abyss...
		}
		// (2) Line for a primeval creature on the Abyss 2nd Layer
		else if(sel == 2)
		{
			Shiggy.PlayAnim(15);

			Msg(4045003); // [Shiggy] Apparently it's a primeval creature that mainly lives in the 2nd Layer of the Abyss...
		}
		// (3) Line for a primeval creature on the Abyss 3rd Layer
		else if(sel == 3)
		{
			Shiggy.PlayAnim(15);

			Msg(4045004); // [Shiggy] Apparently it's a primeval creature that mainly lives in the 3rd Layer of the Abyss...
		}
		// (4) Line for a primeval creature on the Abyss 4th Layer
		else if(sel == 4)
		{
			Shiggy.PlayAnim(15);

			Msg(4045005); // [Shiggy] Apparently it's a primeval creature that mainly lives in the 4th Layer of the Abyss...
		}
		// (5) Line for a primeval creature on the Abyss 5th Layer
		else
		{
			Shiggy.PlayAnim(15);

			Msg(4045006); // [Shiggy] Apparently it's a primeval creature that mainly lives in the 5th Layer of the Abyss...
		}

		// Here, a blackout showing the passage of time.
		Adv.TimeElapsed();

		// C013 ---------------------------------------------------------------
		Shiggy.PlayAnim(0);

		Msg(4045007); // [Shiggy] ...So that's what it seems.

		// C014 ---------------------------------------------------------------
		Shiggy.Facial("Idle.Happy");

		Msg(4045008); // [Shiggy] Well, you won't know until you actually meet them.

		// C015 ---------------------------------------------------------------
		// ***No voice*** (situation explanation by the system)

		Msg(4045009); // [Information] You got new information about primeval creatures!

		// *** Here, to the primeval creature encyclopedia (game system)
		// Assume some information is added. In the plot
		// A spec that "the encyclopedia fills in more easily."

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// "Shiggy 3" cleared
		EvCleared(EEventValue::CHR_SHIGGY_3);
		EventStatus.EventCleared(150);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
*/
//*****************************************************************************
//	MIA_4_046 Character quest arc: Kiyui 1
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_046_10Talk to Kiyui
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage, Kiyui's room
	//	[Time]: Not specified (anytime OK)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Kiyui on this map, this event occurs.
	//
	//	* For this event, each time the gameplay conditions are met,
	//	 It is assumed to occur many times in a random (?) way.
	//	 So the same event can be reused in any situation
	//	 The quest structure has been established.
	//*************************************************************************
	void Chr404610_TalkKiyui()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(170, 4);

		// Character loading
		auto Kiyui = Ctrl.SpawnActor(170, "0170Kiyui");

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 60, n"EvCam50_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Kiyui);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(28); // Daily life 1
		Kiyui.PlayAnim(31,0.f);
		pause(); pause(); Adv.FadeIn();

		Msg(4046001); // [Kiyui] Hey, hey\n{NAME}Tell me some kind of story

		int sel = Choice(
			// [Choice 1] Tell a fun story.
			4046002,
			// [Choice 2] Tell a scary story.
			4046003,
			// [Choice 3] Tell a mysterious story.
			4046004
		);

		TArray<int> Items;

		// [Choice 1] Tell a fun story.
		if(sel == 0)
		{
			Items.Add(4306); // bandage

			Adv.PlayBgm(30); // Daily Life 3
			Msg(4046005); // [Kiyui] A fun story? What kind?
			Msg(4046006); // [Kiyui] A fun story, I'm looking forward to it

			// Here, fade to black for time passing, since they talked.
			Adv.MsgClose();
			Adv.BlackFadeOut();
			Adv.TimeElapsed();

			Msg(4046007); // [Kiyui] Huh! That's interesting
		}
		// [Choice 2] Tell a scary story.
		else if(sel == 1)
		{
			Items.Add(4302); // Rope

			Adv.PlayBgm(36); // Terror
			Kiyui.PlayAnim(30);

			Msg(4046008); // [Kiyui] A scary story? What kind?
			Msg(4046009); // [Kiyui] Will I not be able to pee at night?

			// Here, fade to black for time passing, since they talked.
			Adv.MsgClose();
			Adv.BlackFadeOut();

			Kiyui.PlayAnim(32, 0.f).Facial("Idle.Sad_Close");
			Adv.TimeElapsed();

			Msg_(4046010);// [Kiyui] ......

			Kiyui.Facial("Idle.Normal");

			Msg(4046011); // [Kiyui] Maybe a little came out. Pants are warm.
		}
		// [Choice 3] Tell a mysterious story.
		else
		{
			Items.Add(4371); // Mail Balloon

			Adv.PlayBgm(32); // Mysterious
			Kiyui.PlayAnim(30);

			Msg(4046012); // [Kiyui] A mysterious story? What kind?
			Msg(4046013); // [Kiyui] I hope it isn't difficult

			// Here, fade to black for time passing, since they talked.
			Adv.MsgClose();
			Adv.BlackFadeOut();
			Adv.TimeElapsed();
			Kiyui.PlayAnim(31);

			Msg(4046014); // [Kiyui] Eh, why? That's weird.
			Msg(4046015); // [Kiyui] Why? Why?
		}

		// C012 ---------------------------------------------------------------
		Kiyui.PlayAnim(31).Facial("Idle.Happy");

		Msg(4046016); // [Kiyui] ...You know, you know, it was really interesting

		// C013 ---------------------------------------------------------------
		Kiyui.PlayAnim(30).Facial("Idle.Happy_EyeOpen");

		Msg(4046017); // [Kiyui] Thanks for the story! Tell me again

//		Msg(4046018); // [Information]{NAME}'s skill went up a little!

		// reward
		if(Items.Num() >= 1) GetRewardItem(Ctrl, Items);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// * It is assumed the 3 choices decide which skill goes up.
		//  The spec in the plot that a specific skill level goes up.
		EventStatus.EventCleared(170);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.StopBgm();
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_048 Character quest arc: Kiyui 3
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_048_10Give an item to Kiyui
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Belchero Orphanage, Kiyui's room
	//	[Time]: Not specified (anytime OK)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Kiyui on this map, this event occurs.
	//
	//	* For this event, each time the gameplay conditions are met,
	//	 It is assumed to occur many times in a random (?) way.
	//	 So the same event can be reused in any situation
	//	 The quest structure has been established.
	//*************************************************************************
	void Chr404810_TalkKiyui()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(170, 4);

		// Character loading
		auto Kiyui = Ctrl.SpawnActor(170, "0170Kiyui");

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 60, n"EvCam50_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Kiyui);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(28); // Daily life 1
		Kiyui.PlayAnim(30,0.f);
		pause(); pause(); Adv.FadeIn();

		Msg(4048001); // [Kiyui] Hey, hey, was cave raiding fun?

		// C002 ---------------------------------------------------------------
		Kiyui.PlayAnim(31);

		Msg(4048002); // [Kiyui] Did you find a sparkly stone? If you did, I want it.

		// * Here, transition to the item list screen.
		//  Select a present via player control.
		// -> If item selection is canceled after the transition,
		//  Run the Choice 2 process (= same process as not giving it)
		int ItemNo = Adv.SelectPresent(EItemKind::IK_Material/*Material*/);
		TArray<int> Items;

		// Note: The following process branches by condition and displays only one of the two.
		if(ItemNo > 0)
		{
			// (1) If the selected present was something they wanted
			if(ItemNo == 4704/*Electric Stone*/ || ItemNo == 4705/*Flash Stone*/)
			{
				Items.Add(4377); // Supple scales
				Items.Add(4378); // Crustacean shell
				Items.Add(4379); // Strong scales
				Items.Add(4732); // Insect exoskeleton

				Kiyui.Facial("Idle.Happy");

				Msg(4048005); // [Kiyui] Wow, wow, a pretty stone. Thanks!

//				Msg(4048006); // [Information]{NAME}'s skill went up.
				// Here, the skill-up amount is large.
			}
			// (2) If the selected present is not what they want
			else
			{
				Items.Add(4374); // Lugworm
				Items.Add(4375); // Shrimp
				Items.Add(4376); // Small Fry

				Kiyui.PlayAnim(30);

				Msg(4048007); // [Kiyui] Eh? This isn't sparkly.

//				Msg(4048008); // [Information]{NAME}'s skill went up just a little.
				// Here, the skill-up amount is only a little.
			}

			// reward
			if(Items.Num() >= 1) GetRewardItem(Ctrl, Items);

			Adv.MsgClose();
			Adv.BlackFadeOut();

			EventStatus.EventCleared(170);

			// Update event state
			UpdateEvent();

			// Player control becomes available as is.
			Adv.StopBgm();
			Adv.OnSaveAndEndEvent();
			return;
		}
		// [Choice 2] Don't give the item for now
		// * Also if the selection is canceled on the item list screen,
		//  Run this Choice 2 process.
		else
		{
			Msg(4048009); // [Kiyui] Muu-muu! If you find something sparkly, I'd be happy if you gave it to me!

			Adv.MsgClose();
			Adv.BlackFadeOut();

			EventStatus.EventCleared(170);

			// Update event state
			UpdateEvent();

			// Player control becomes available as is.
			Adv.StopBgm();
			Adv.OnEndEvent();
		}
	}
	//*************************************************************************
	//	Report in cave raiding clothes?
	//*************************************************************************
	bool IsExplorationReport(const int EvNo)
	{
		return (false
			// MIA_2_003_10Report the fall accident to Jiruo
			|| EvNo == 200310
			// MIA_2_003_80Return to the orphanage
			|| EvNo == 200380
			// MIA_2_004_30"Clear the request together with Tiare"
			|| EvNo == 200430
			// MIA_2_005_30Return to the orphanage and talk to Jiruo
			|| EvNo == 200530
			// MIA_2_006_20Complete the promotion quest to Blue Whistle
			|| EvNo == 200620
			// MIA_2_007_40Report on the primeval creatures and Tiare
			|| EvNo == 200740
			// MIA_2_007_60Promote to Moon Whistle
			|| EvNo == 200760
			// MIA_3_007_10Deliver the recovered Relic
			|| Sub3005_IsActive(3)
			// MIA_3_028_40Report defeating the Head-tail
			|| Sub3028_IsActive(3)
		);
	}

}; // class DeepEvent80
