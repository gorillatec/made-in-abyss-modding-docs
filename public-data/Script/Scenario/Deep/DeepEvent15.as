//*****************************************************************************
//	Map15 2nd Layer / Seeker Camp
//
//	MIA_4_019 Character quest arc: Seeker Camp 1
//	MIA_4_020 Character quest arc: Seeker Camp 2
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent15 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_4_019_10Encounter a stronger primeval creature
	// MIA_4_019_20Battle with a stronger primeval creature ends
	// MIA_4_020_10Encounter with a stronger primeval creature (part 2)
	// MIA_4_020_20Second battle with a stronger primeval creature ends
	private		int					KillCount = 0;		// Number of enemies defeated
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		if(false
			// MIA_4_019_10Encounter a stronger primeval creature
			|| Chr4019_IsActive(0)
			// MIA_4_019_20Battle with a stronger primeval creature ends
			|| Chr4019_IsActive(1)
			// MIA_4_020_10Encounter with a stronger primeval creature (part 2)
			|| Chr4020_IsActive(0)
			// MIA_4_020_20Second battle with a stronger primeval creature ends
			|| Chr4020_IsActive(1)
		) {
			// Sublevel loading
			SubLevelList.Empty();
				 if(Chr4019_IsActive(1)) LoadEnemiesLevel("_S401910");
			else if(Chr4020_IsActive(1)) LoadEnemiesLevel("_S402010");
			Adv.LoadSubLevels(SubLevelList);

			// Random placement prohibited
			Adv.bStopRandomSpawn = true;
		}
		// MIA_4_021_10Face-to-face with Ozen
		else if(Chr4021_IsActive(0))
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
		// Set gondola position
		Adv.RemoteEvent(
			IsEvCleared(EEventValue::CHR_MONITORING_BASE_2)
			? n"RemoteAS_Gondola_Bottom"
			: n"RemoteAS_Gondola_Top"
		);

		// Update event state
		UpdateEvent();

		return false;
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		if(false
			// MIA_3_009_10Accept a search request for a Moon Whistle Cave Raider
			|| Sub3009_IsActive(0)
			// MIA_3_011_10Give the letter to Marulk
			|| Sub3009_IsActive(3)
			// MIA_4_024_10"All-out battle with Ozen"(M16)
			|| Chr4024_IsActive(0)
			// MIA_4_024_20Lost the battle against serious Ozen
			|| Chr4024_IsActive(2)
			// MIA_4_031_20Letter contents
			|| Chr4031_IsActive(1)
			// MIA_4_032_20Delivery complete
			|| Chr4032_IsActive(1)
			// MIA_4_039_20Face-to-face with Ozen together with Jiruo
			|| Chr4039_IsActive(1, 40)
		) {
			EnableCollisionFromFindTag(n"EvOverlap_H000016", true, EMIACautionEnum::Sub);
		}

		// MIA_4_019_10Encounter a stronger primeval creature
			 if(Chr4019_IsActive(0)) EnableCollisionFromFindTag(n"EvOverlap_C401910", true, EMIACautionEnum::Main);
		// MIA_4_020_10Encounter with a stronger primeval creature (part 2)
		else if(Chr4020_IsActive(0)) EnableCollisionFromFindTag(n"EvOverlap_C402010", true, EMIACautionEnum::Main);
		// MIA_4_021_10Face-to-face with Ozen
		else if(Chr4021_IsActive(0)) EnableCollisionFromFindTag(n"EvOverlap_H000016", true, EMIACautionEnum::Main);
		// MIA_4_022_10Go look for antidote herbs with Marulk
		else if(Chr4022_IsActive(0)) EnableCollisionFromFindTag(n"EvOverlap_H000016", true, EMIACautionEnum::Sub);
		// MIA_4_022_20"On the way to the flower field with Marulk"
		else if(Chr4022_IsActive(1)) EnableCollisionFromFindTag(n"EvOverlap_H000018", true, EMIACautionEnum::Sub);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_4_019_10Encounter a stronger primeval creature
			 if(CallEvNo == 401910 && Chr4019_IsActive(0)) OnExecEvent(n"Chr401910_Seq");
		// MIA_4_020_10Encounter with a stronger primeval creature (part 2)
		else if(CallEvNo == 402010 && Chr4020_IsActive(0)) OnExecEvent(n"Chr402010_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_4_020Seeker Camp 2 cleared
		// MIA_4_021Seeker Camp 3 not cleared
		if(true
			&& IsEvCleared(EEventValue::CHR_MONITORING_BASE_2)
			&& !IsEvCleared(EEventValue::CHR_MONITORING_BASE_3)
		) {
			// Move somewhere other than "Seeker Camp"
			if(MapNo != 1600)
			{
				InformationEvent(9001002, Overlaped); // [Information] Let's go to the ! location!
				return true;
			}
		}
		// MIA_4_022_20"On the way to the flower field with Marulk"
		else if(Chr4022_IsActive(1))
		{
			// Move somewhere other than "Edge of the Abyss"
			if(MapNo != 1800)
			{
				InformationEvent(9001002, Overlaped); // [Information] Let's go to the ! location!
				return true;
			}
		}
		// MIA_4_039_20Face-to-face with Ozen together with Jiruo
		else if(MapNo == 1900 && Chr4039_IsActive(1, 40))
		{
			InformationEvent(9001024, Overlaped); // [Information] Head to “Seeker Camp”!
			return true;
		}

		return false;
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_4_019_10Encounter a stronger primeval creature
			 if(SeqNo == 401910) Chr401910_BattleStart();
		// MIA_4_019_20Battle with a stronger primeval creature ends
		else if(SeqNo == 401920) OnExecEvent(n"Chr401920_C005_Adv");
		// MIA_4_020_10Encounter with a stronger primeval creature (part 2)
		else if(SeqNo == 402010) Chr402010_BattleStart();
		// MIA_4_020_20Second battle with a stronger primeval creature ends
		else if(SeqNo == 402020) OnExecEvent(n"Chr402020_C017_Adv");
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_4_019_20Battle with a stronger primeval creature ends
		if(Tag == n"Sub401910")
		{
			++ KillCount;
			if(KillCount >= 3) OnExecEvent(n"Chr401920_C001_Seq");
		}
		// MIA_4_020_11"Defeated 1 stronger primeval creature"
		// MIA_4_020_20Second battle with a stronger primeval creature ends
		else if(Tag == n"Sub402020")
		{
			++ KillCount;
			if(KillCount >= 2) OnExecEvent(n"Chr402020_C001_Seq");
		}
	}
//*****************************************************************************
//	MIA_4_019 Character quest arc: Seeker Camp 1
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_019_10Encounter a stronger primeval creature
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Abyss 2nd Layer, Inverted Forest (midway)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you arrive somewhere midway through the Inverted Forest.
	//	 Assumed to be partway along the required route.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Chr401910_Seq()
	{
		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_4_019_10", 401910);

		// After sequence play Chr401910_BattleStart to
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Chr401910_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.WarpPlayer(n"EvPos_C401910");
		Adv.ReplayGameBgm(36);	//Terror

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_S401910");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		SetEvVal(EEventValue::CHR_MONITORING_BASE_1, 1);

		// Update event state
		UpdateEvent();

		KillCount = 0;
		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_4_019_20Battle with a stronger primeval creature ends
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Abyss 2nd Layer, Inverted Forest (midway)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when the battle with a stronger primeval creature ends.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr401920_C001_Seq()
	{
		if(!IsAliveAndIdle()) return;
		Adv.SequenceSetup(FadeOutSpeed: 0.25f);

		UnloadEnemiesLevel("_S401910");

		// Play sequence
		Adv.DirectPlaySequence("SEQ_MIA_4_019_20", 401920);

		// After sequence play Chr401920_C005_Adv to
	}
	//-------------------------------------------------------------------------
	//	C005~(ADV)
	//-------------------------------------------------------------------------
	void Chr401920_C005_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		Adv.MuteEnvSound();

		// Character loading
		auto Marulk = Ctrl.SpawnActor(180, "0180Marulk" , true);
		auto Zapo   = Ctrl.SpawnActor(200, "0200Zapo"   , true,   1.f);
		auto Yelme  = Ctrl.SpawnActor(210, "0210Yelme"  , false, -1.f);
		auto Simred = Ctrl.SpawnActor(190, "0190Simred" , true);
		Marulk.PlayAnimNo = 0;
		Simred.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvPos99");
		Ctrl.CreateSwitcher(2, 25, n"EvCam_C402020_C1");
		Ctrl.CreateSwitcher(3, 11, n"EvCam_C402020_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Marulk);
		Ctrl.BindSwitcher(2, Zapo);
		Ctrl.BindSwitcher(2, Yelme);
		Ctrl.BindSwitcher(3, Simred);

		// C005 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		// Set to daytime
		int AbyssTime = GetAbyssTime();
		Adv.SetAbyssTimeAndReset(11, 0);

		// Event background: telescope room
		auto Pic1016 = Ctrl.SpawnPicture(1016).Show();

		Marulk.Facial("Idle.Surprise_One");
		Adv.PlayBgm(32); // Mysterious
		pause(); pause(); Adv.FadeIn();
		Marulk.PlayAnim(6);

		Msg(4019001); // [Marulk] ...Huh!?
		Msg(4019002); // [Marulk] To think they drove that thing off. And those movements...

		// C007 ---------------------------------------------------------------
		Marulk.PlayAnim(2).Facial("Idle.Angry");

		Msg(4019003); // [Marulk] That Blue Whistle person is about the same age as me, right?

		// C008 ---------------------------------------------------------------
		// Marulk takes a thinking pose.
		Adv.MsgClose();
		Marulk.PlayAnim(0).PlayAnim(15, bLoop: false).WaitAnime();

		// C009 ---------------------------------------------------------------
		Msg(4019004); // [Marulk] I have to tell Master...

		// C010 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);
		Ctrl.DestroyPicture(Pic1016);

		// Restore the time
		Adv.SetAbyssTimeAndReset(AbyssTime / 100, AbyssTime % 10);

		// C011 ---------------------------------------------------------------
		// * Simred is a Black Whistle, and Old Man Zapo and Yelme are Moon Whistles.
		Ctrl.SwitchCamera(2, false);

		// Event background: where Old Man Zapo is	// Changed to the Inverted Forest 20/12/23

		Adv.Wait(1.f);
		Adv.ResumeEnvSound();
		pause(); pause(); Adv.FadeIn(1.f);
		Zapo.Facial("Idle.Surprise_One");

		Msg(4019005); // [Old Man Zapo] Hoh~. Did you see that just now?

		Zapo.Facial("Idle.Happy");

		Msg(4019006); // [Old Man Zapo] That Blue Whistle kid sure does pretty well.

		// C013 ---------------------------------------------------------------
		Zapo.Facial("Idle.Normal");
		Ctrl.ExecSeq(SeqIn(Yelme, Zapo), SeqLookAt(Zapo, Yelme));

		Msg(4019007); // [Yelme] Is that so? I missed it.

		// C014 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Simred.PlayAnim(1).Facial("Idle.BitterSmile");

		Msg(4019008); // [Simred] Sometimes there are guys like that.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// "Seeker Camp 1" cleared
		EvCleared(EEventValue::CHR_MONITORING_BASE_1);

		// Encyclopedia Marulk
		ReleaseCharacter(180, 0);
		// Encyclopedia Simred
		ReleaseCharacter(190, 0);
		// Encyclopedia Old Man Zapo
		ReleaseCharacter(200, 0);
		// Encyclopedia Yelme
		ReleaseCharacter(210, 0);

		// Update event state
		UpdateEvent();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		// Player control becomes possible.
		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_020 Character quest arc: Seeker Camp 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_020_10Encounter with a stronger primeval creature (part 2)
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Abyss 2nd Layer, Inverted Forest (somewhere)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Somewhere near the Front Base (Seeker Camp),
	//	 There is some game-like destination display, and by player control up to there
	//	 It is assumed this event occurs when moved there.
	//
	//	* This primeval creature has the same strength as the one in the following event,
	//	 Please set them to the same number.
	//	 MIA_4_019_10Encounter a stronger primeval creature
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Chr402010_Seq()
	{
		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_4_020_10", 402010);

		// After sequence play Chr402010_BattleStart to
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Chr402010_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.WarpPlayer(n"EvPos_C401911");
		Adv.ReplayGameBgm(36);	//Terror

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_S402010");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		SetEvVal(EEventValue::CHR_MONITORING_BASE_2, 1);

		// Update event state
		UpdateEvent();

		KillCount = 0;
		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_4_020_20Second battle with a stronger primeval creature ends
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Abyss 2nd Layer, Inverted Forest (somewhere)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When the battle with a stronger primeval creature (2nd time) ends,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr402020_C001_Seq()
	{
		if(!IsAliveAndIdle()) return;
		Adv.SequenceSetup(FadeOutSpeed: 0.25f);

		UnloadEnemiesLevel("_S402010");
/*
		Msg(4020001); // [???] ...Ah, from back then!
		Msg(4020002); // [Marulk] What should I do, what should I do. At this rate, that kid's gonna get hurt!
		Msg(4020003); // [Marulk] Oh, right. I had this with me...!
		Msg(4020004); // [Marulk] Eeeei!
		Msg(4020005); // [Marulk] Over here!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4020001, 4020005);

		// Play sequence
		Adv.DirectPlaySequence("SEQ_MIA_4_020_20", 402020);

		// After sequence play Chr402020_C017_Adv to
	}
	//-------------------------------------------------------------------------
	//	C017~(ADV)
	//-------------------------------------------------------------------------
	void Chr402020_C017_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent(	);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Marulk = Ctrl.SpawnActor(180, "0181Marulk", true, 1.f);
		Marulk.PlayAnimNo = 2;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C402020_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Marulk);

		// C017 ---------------------------------------------------------------
		// change to sequence

		// C018 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Marulk, true).PlayAnim(3, 0.f).Facial("Idle.Angry");
		Marulk.LookAt(Player).Facial("Idle.Angry");
		Adv.Wait(0.5f);
		Adv.PlayBgm(31); // Heroic
		pause(); pause(); Adv.FadeIn();

		Msg(4020006); // [Marulk] Are you hurt?

		// C019 ---------------------------------------------------------------
		Marulk.PlayAnim(0).Facial("Idle.Normal");
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(0).PlayAnim(4, bLoop: false).Facial("Idle.Normal").WaitAnime();

		// C020 ---------------------------------------------------------------
		Marulk.PlayAnim(1).Facial("Idle.Happy");

		Msg(4020007); // [Marulk] That was a close call. I'm truly glad you are safe.

		Adv.MsgClose();
		Player.PlayAnim(2).Facial("Idle.Talk");
		Adv.Wait(2.f);
		Player.PlayAnim(0).Facial("Idle.Normal");

		Marulk.PlayAnim(0).Facial("Idle.Normal");

		Msg(4020008); // [Marulk] ...Ah, yes. I was the one who threw that flash bomb just now.

		// C022 ---------------------------------------------------------------
		// Protagonist, some acting. The image is of giving thanks.
		Adv.MsgClose();
		Player.PlayAnim(13, bLoop: false).WaitAnime();
		Adv.Wait(0.5f);

		// C023 ---------------------------------------------------------------
		Marulk.PlayAnim(5, bLoop: false).Facial("Idle.Happy");

		Msg(4020009); // [Marulk] Not at all. Please don't worry about it.

		// C024 ---------------------------------------------------------------
		Marulk.StopAnim().Facial("Idle.Normal");

		// Protagonist, a performance like talking to Marulk.
		Adv.MsgClose();
		Player.PlayAnim(10, bLoop: false).Facial("Idle.Talk");
		Adv.Wait(3.f);
		Player.StopAnim().Facial("Idle.Normal");

		// C025 ---------------------------------------------------------------
		Msg(4020010); // [Marulk] Huh? Me?
		Msg(4020011); // [Marulk] My name is Marulk. Um, and you are?

		Adv.MsgClose();
		Player.PlayAnim(10, bLoop: false).Facial("Idle.Talk");
		Adv.Wait(3.f);
		Player.StopAnim().Facial("Idle.Normal");

		Msg(4020012); // [Marulk] ...Understood.\n{NAME}Aren't you.
		Msg(4020013); // [Marulk] This area is dangerous. Shall we head to Seeker Camp?

		Marulk.Facial("Idle.Happy");

		Msg(4020014); // [Marulk] It should be safe there.

		// C030 ---------------------------------------------------------------
		Marulk.Facial("Idle.Normal");
		// Protagonist nod performance.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C031 ---------------------------------------------------------------
		Marulk.PlayAnim(3).Facial("Idle.BitterSmile").NoLook();

		Msg(4020015); // [Marulk] But... I might not be safe...
		Msg(4020016); // [Marulk] Because I disobeyed Master's orders...

		// Settle quest: 2nd Layer Survey
		Adv.QuestClear(45);
		// Accept quest: To the Seeker Camp
		Adv.QuestOrders(133);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.WarpPlayer(n"EvPos_C402020");

		// Seeker Camp 2 cleared
		EvCleared(EEventValue::CHR_MONITORING_BASE_2);

		// Make Marulk a supporter
		Adv.AddEventSupporter(6);

		// Update event state
		UpdateEvent();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		// Here, player control becomes available.
		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();

		// Lower the gondola
		Adv.RemoteEvent(n"RemoteAS_Gondola_Bottom");
	}
	//*************************************************************************
	//	Scenario control: allow entry into Seeker Camp
	//
	//	"DeepIn the arc, once the above event is cleared,
	//	Control it so the indoor map of Seeker Camp can be entered.
	//*************************************************************************

}; // class DeepEvent15
