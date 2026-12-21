//*****************************************************************************
//	Map01 1st Layer / Abyss Gate
//
//	MIA_2_002 "Deep" arc: Best Friend 1
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent01 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_2_002_10Spot a dangerous primeval creature
	// MIA_2_002_20"Companion Raul nearly falls off a cliff"
	// MIA_2_002_30Go to rescue companion Raul
	protected	UASPreloadActor		TalkTiare;	// Tiare
	protected	UASPreloadActor		TalkDoroth;	// Dorothea

	private		TArray<int>			TutoList;
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Create tutorial list
		TutoList.Empty();
		if(EvNo < 200320)
		{
			if(!Adv.GI.IsTutorialViewed(11))
			{
				TutoList.Add(1); // Item ring
			}
		}
		else
		{
			if(!Adv.GI.IsTutorialViewed(21))
			{
				TutoList.Add(1); // save(2)
			}
		}

		// Sublevel loading
		SubLevelList.Empty();

		// Before clearing the quest 2-person material search, forbid random silkfang placement
		if(!Adv.IsClearedQuest(39)) Adv.bStopRandomSpawn = true;

		// MIA_2_002_10Spot a dangerous primeval creature
		if(EvNo == 200210)
		{
			// Player-attacking enemies disabled
			SetRaidEnable(false);
		}

		// MIA_2_002_10Spot a dangerous primeval creature
		// MIA_2_002_20"Companion Raul nearly falls off a cliff"
		// MIA_2_002_30Go to rescue companion Raul
		// MIA_2_003_10Report the fall accident to Jiruo
		if(EvNo >= 200210 && EvNo <= 200310)
		{
			TalkTiare  = Adv.PreloadTalkActor("0381Tiare"   , "EV", n"EvPos_D200310_0");
			TalkDoroth = Adv.PreloadTalkActor("0391Dorothea", "EV", n"EvPos_D200310_1");

			LoadEnemiesLevel("_D200210");
			Adv.LoadSubLevels(SubLevelList);
		}
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// MIA_2_002_10Spot a dangerous primeval creature
		if(EvNo == 200210)
		{
			if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"Suppoter_H100210_1"));
			if(GetSupporter(2) != nullptr) GetSupporter(2).ShowAndTeleport(FindTargetPoint(n"Suppoter_H100210_2"));
			if(GetSupporter(3) != nullptr) GetSupporter(3).ShowAndTeleport(FindTargetPoint(n"Suppoter_H100210_3"));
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
		// MIA_2_003_10Report the fall accident to Jiruo
		if(GetEventNo() == 200310)
		{
			TalkTiare.Show();
			TalkDoroth.Show();
		}

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		const int EvNo = GetEventNo();

		// MIA_2_002_10Spot a dangerous primeval creature
			 if(EvNo == 200210) EnableCollisionFromFindTag(n"EvOverlap_D200210", true, EMIACautionEnum::Main);
		// MIA_2_002_20"Companion Raul nearly falls off a cliff"
		else if(EvNo == 200220) EnableCollisionFromFindTag(n"EvOverlap_D200220", true, EMIACautionEnum::Main, true, 32);
		// MIA_2_003_10Report the fall accident to Jiruo
		else if(EvNo == 200310) EnableCollisionFromFindTag(n"EvOverlap_H000060", true, EMIACautionEnum::Main);

		// Tutorial
		for(const auto TutoID : TutoList)
		{
			int FlagNo = TutoID * 10 + 1;
			if(TutoID == 1 && EvNo >= 200320) FlagNo = 21;
			if(Adv.IsShowedTutorial(FlagNo, false))
			{
				EnableCollisionFromFindTag(GetTutorialTag(TutoID), true, EMIACautionEnum::Main, true);
			}
		}
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_2_002_10Spot a dangerous primeval creature
		if(EvNo == 200210 && CallEvNo == 200210) OnExecEvent(n"Deep200210_C001_Seq");
		// MIA_2_002_20"Companion Raul nearly falls off a cliff"
		else if(EvNo == 200220 && CallEvNo == 200220) OnExecEvent(n"Deep200220_Seq");
		// Tutorial
		else if(!Adv.bPlayedTutorial)
		{
			for(const auto TutoID : TutoList)
			{
				auto ID = 800000 + TutoID;

				if(ID == CallEvNo)
				{
					if(ID == 800001)
					{
						// Item ring or save
						Adv.GI.PlayTutorial(EvNo < 200320 ? 11 : 21, true);
					}
					break;
				}
			}
		}

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Character conversation event
	//*************************************************************************
	bool CharaTalkEvent(const int EvNo, const int CharaID) override
	{
		// MIA_2_003_10Report the fall accident to Jiruo
		if(EvNo == 200310)
		{
				 if(CharaID == 381) OnExecEvent(n"Deep200310_TalkTiare");
			else if(CharaID == 391) OnExecEvent(n"Deep200310_TalkDorothea");
			else return false;
		}

		return true;
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_2_002_10Spot a dangerous primeval creature
		// MIA_2_002_20"Companion Raul nearly falls off a cliff"
		// MIA_2_002_30Go to rescue companion Raul
		if(EvNo < 200230)
		{
			InformationEvent(9001002, Overlaped); // [Information] Let's go to the ! location!
			return true;
		}
		// MIA_2_003_10Report the fall accident to Jiruo
		else if(EvNo == 200310)
		{
			if(MapNo != 6000)
			{
				InformationEvent(9001002, Overlaped); // [Information] Let's go to the ! location!
				return true;
			}
			else
			{
				// To Belchero Orphanage
				Adv.TravelMapNo = 8000;
			}
		}
		// MIA_2_005_20"Discover Tiare's Red Whistle"
		else if(MapNo == 6000 && EvNo == 200520)
		{
			InformationEvent(9001016, Overlaped); // [Information] Cannot go back before finding Tiare.
			return true;
		}

		// MIA_4_040Nat's Feelings is in progress
		// MIA_4_041Fight is in progress
		// MIA_4_042Friends in progress
		if(MapNo == 6000 && GetEvVal(EEventValue::CHR_NAT) > 0)
		{
			InformationEvent(9001015, Overlaped); // [Information] Head to the checkpoint!
			return true;
		}

		// MIA_4_036_20Jiruo evaluates the cave raid
		if(MapNo != 500 && Chr4036_IsActive(1))
		{
			InformationEvent(9001023, Overlaped); // [Information] Head to "Twin Falls"!
			return true;
		}

		// MIA_4_039_20Face-to-face with Ozen together with Jiruo
		if(MapNo == 6000 && Chr4039_IsActive(1, 40))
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
		// MIA_2_002_10Spot a dangerous primeval creature
			 if(EvNo == 200210) Deep200210_C005_Adv();
		else if(EvNo == 200211) Deep200210_FreePlay();
		// MIA_2_002_20"Companion Raul nearly falls off a cliff"
		else if(EvNo == 200220) Deep200230_C001_Seq();
		// MIA_2_002_30Go to rescue companion Raul
		else if(EvNo == 200230) Deep200230_C015_Adv();
	}
//*****************************************************************************
//	MIA_2_002 "Deep" arc: Best Friend 1
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_002_10Spot a dangerous primeval creature
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer, fairly early on
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Near the start of the Abyss 1st Layer, when you arrive at the set area,
	//	 This event occurs.
	//	 Map_03 Forest down the winding slope
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Deep200210_C001_Seq()
	{
/*
		Msg(2002001); // [Raul] ...Well, from here on our routes split up.
		Msg(2002002); // [Tiare] Seems that way.
		Msg(2002003); // [Dorothea] Let's compete among us 4 classmates to see who can achieve the greatest results!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2002001, 2002003);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_2_002_10");

		// After sequence play Deep200210_C005_Adv to
	}
	//-------------------------------------------------------------------------
	//	C005~(ADV)
	//-------------------------------------------------------------------------
	void Deep200210_C005_Adv()
	{
		// MIA_2_002_11 to
		SetEventNo(200211);

		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Raoul  = Ctrl.SpawnActor(400, "0401Raoul"   , true ,  1.f);
		auto Doroth = Ctrl.SpawnActor(390, "0391Dorothea", true , -1.f);
		Doroth.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_D200210_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Raoul);
		Ctrl.BindSwitcher(1, Doroth);

		// C005 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Doroth.LookAtCamera();
		Raoul.Facial("Idle.Happy");
		Raoul.LookAtCamera(true);
		Adv.Wait(0.5f);
		Adv.PlayBgm(30); // Daily Life 3

		pause(); pause(); Adv.FadeIn();
		Raoul.PlayAnim(7);

		Msg(2002004); // [Raul] Then the winner gets one side dish they like from the other 3's dinners!

		// C006 ---------------------------------------------------------------
		Doroth.LookAt(Raoul).PlayAnim(4, bLoop: false).Facial("Idle.Happy_EyeOpen");
		Raoul.LookAt(Doroth).PlayAnim(0).Facial("Idle.Happy_EyeOpen");

		Msg(2002005); // [Dorothea] All right! I absolutely will not lose!

		// C007 ---------------------------------------------------------------
		Doroth.StopAnim().PlayAnim(7).Facial("Idle.Happy");

		Msg(2002006); // [Dorothea] I'm going to become a super Cave Raider like the Riko I look up to!

		// C008 ---------------------------------------------------------------
		Doroth.PlayAnim(0).Facial("Idle.Normal");
		Raoul.PlayAnim(3).Facial("Idle.Amazed");

		Msg(2002007); // [Raul] That again...? Rumors about that person are nothing but unbelievable stories.
		Msg(2002008); // [Raul] Dorothea really likes Senior Riko, huh.

		// C010 ---------------------------------------------------------------
		Raoul.PlayAnim(0).Facial("Idle.Normal");
		Raoul.LookAtCamera();

		Msg(2002009); // [Raul] ...Well then, everyone, let's each head to our own routes!

		// Settle quest: Entrance to the Abyss
		Adv.QuestClear(31);

		// C011 ---------------------------------------------------------------
		Adv.PlaySe(EEventSE::Monster_Vox01);	// Horncrier cry

		Adv.StopBgm();
		Doroth.NoLook();
		Raoul.NoLook();
		Adv.Wait(1.f);

		// C012 ---------------------------------------------------------------
		Doroth.PlayAnim(2).Facial("Idle.Angry");
		Raoul.PlayAnim(2).Facial("Idle.Angry");

		Msg(2002010); // [Dorothea] Wh-What was that?!!?
		Msg(2002011); // [Raul] A primeval creature’s cry...!?
		Msg(2002012); // [Tiare] Over there! It's really far though!

		Adv.OnEndEvent(true, true);

		// C014~(Play sequence)
		Deep200210_C014_Seq();
	}
	//-------------------------------------------------------------------------
	//	C014~(Play sequence)
	//-------------------------------------------------------------------------
	void Deep200210_C014_Seq()
	{
/*
		Msg(2002013); // [Raul] That's... a very dangerous primeval creature!
		Msg(2002014); // [Raul] I think... it was called a horncrier or something.
		Msg(2002015); // [Dorothea] This is serious! If anyone sees something like that, run away right away!
		Msg(2002016); // [Tiare] Right. Fighting that is nothing short of reckless.
		Msg(2002017); // [Raul] ...See ya! Let's both do our best!
		Msg(2002018); // [Dorothea] Everyone, be careful! When night comes, let's compare our cave raiding results!
		Msg(2002019); // [Tiare] It's not like I want a side dish or anything...
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2002013, 2002019);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_2_002_11");

		// After sequence play Deep200210_FreePlay to
	}
	//-------------------------------------------------------------------------
	//	Free play after playing the sequence
	//-------------------------------------------------------------------------
	void Deep200210_FreePlay()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Remove Tiare, Dorothea, and Raul from supporters
		Adv.DelEventSupporter();

		Adv.WarpPlayer(n"EvPos_D200211");
		Adv.ShowParty();
		Adv.FadeIn();

		// Accept quest: Cave Raiding at the Abyss Gate
		Adv.QuestOrders(32);

		// MIA_2_002_20 to
		SetEventNo(200220);

		// Update event state
		UpdateEvent();

		// Player-attacking enemies enabled
		SetRaidEnable(true);

		// Free play
		Adv.OnSaveAndEndEvent(false);
	}
	//*************************************************************************
	//	MIA_2_002_20"Companion Raul nearly falls off a cliff"
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer, somewhere (near a cliff)
	//	[Time]: day (maybe evening would be better?)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When you come near the cliff where the event is set,
	//	 This event occurs.
	//	 Map_03 Inner west cliff
	//*************************************************************************
	void Deep200220_Seq()
	{
/*
		Msg(2002020); // [???] WAAAAAAH!
		Msg(2002021); // [Raul] O-Oh, no! Somebody!!!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2002020, 2002021);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_2_002_20");

		// After sequence play Deep200230_C001_Seq to
	}
	//*************************************************************************
	//	MIA_2_002_30Go to rescue companion Raul
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer, somewhere (near a cliff / beside Raul)
	//	[Time]: day (maybe evening would be better?)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When you arrive near the cliff where the boy about to fall (Raul) is,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Deep200230_C001_Seq()
	{
		// MIA_2_002_30 to
		SetEventNo(200230);
/*
		Msg(2002022); // [Raul] ...Ah! {NAME}!
		Msg(2002023); // [Raul] Help me...! I-I'm falling...!!!
		Msg(2002024); // [Raul]{NAME}Aaaah!
		Msg(2002025); // [Raul] Aaaaaaah...
		Msg(2002026); // [Tiare] ...Grab on!
		Msg(2002027); // [Dorothea] ...Hang on, Tiare! I'm coming now!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2002022, 2002027);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::KEEP);
		Adv.DirectPlaySequence("SEQ_MIA_2_002_30");

		// After sequence play Deep200230_C015_Adv to
	}
	//-------------------------------------------------------------------------
	//	C015~(ADV)
	//-------------------------------------------------------------------------
	void Deep200230_C015_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer();
		auto Tiare  = Ctrl.SpawnActor(380, "0381Tiare"   , true , -1.f);
		auto Doroth = Ctrl.SpawnActor(390, "0391Dorothea", true ,  1.f);
		Tiare.PlayAnimNo = 2;
		Doroth.PlayAnimNo = 2;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_D200220_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam_D200220_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Tiare);
		Ctrl.BindSwitcher(1, Doroth);
		Ctrl.BindSwitcher(2, Player);

		// C016 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Tiare.Facial("Idle.Angry");
		Doroth.Facial("Idle.Angry");
		pause(); pause(); Adv.FadeIn();

		Msg(2002028); // [Dorothea] Huff, huff...! Finally got pulled up.

		// C017 ---------------------------------------------------------------
		Tiare.LookAt(Doroth).Facial("Idle.Angry");
		Doroth.LookAt(Tiare);

		Msg(2002029); // [Tiare] That was close... I couldn't have done it alone.

		// C018 ---------------------------------------------------------------
		Tiare.PlayAnim(0).Facial("Idle.Normal");
		Doroth.Facial("Idle.Happy");

		Msg(2002030); // [Dorothea] No. Tiare, who rushed over before I did, was the amazing one. Good thing you made it in time.

		// C019 ---------------------------------------------------------------
		Tiare.PlayAnim(5, bLoop: false).Facial("Idle.Normal").LookAtCamera();
		Doroth.Facial("Idle.Normal");

		Msg(2002031); // [Tiare] But the first to rush over was,\n{NAME}it was.

		// C020 ---------------------------------------------------------------
		Doroth.PlayAnim(6).Facial("Idle.Surprise_One");

		Msg(2002032); // [Dorothea] Huh!? What does this mean...?

		// C021 ---------------------------------------------------------------
		Doroth.Facial("Idle.Normal");
		Tiare.Facial("Idle.Sad");

		Msg(2002033); // [Tiare] The first scream was,\n{NAME}Not..., but...

		// C022 ---------------------------------------------------------------
		Tiare.PlayAnim(5, bLoop: false).Facial("Idle.Angry");
		Doroth.PlayAnim(0).Facial("Idle.Angry");

		Adv.PlayBgm(35); // sadness

		Msg(2002034); // [Tiare] That was... probably Raul...

		// C023 ---------------------------------------------------------------
		Doroth.PlayAnim(2);

		Msg(2002035); // [Dorothea] Then where is Raul?
		Msg(2002036); // [Dorothea] No way... He fell off the cliff...?

		// C025 ---------------------------------------------------------------
		Doroth.PlayAnim(5, bLoop: false);

		Msg(2002037); // [Dorothea] You're kidding?!?\nIf you fell from that cliff, there's no way you'd survive...!

		// C026 ---------------------------------------------------------------
		Tiare.StopAnim().PlayAnim(2).LookAt(Doroth);
		Doroth.PlayAnim(5, bLoop: false);

		Msg(2002038); // [Dorothea] I can't believe it...! They told us over and over in class, but...

		// C027 ---------------------------------------------------------------
		Doroth.StopAnim().PlayAnim(2);

		Msg(2002039); // [Dorothea] Even at the shallow layers...
		Msg(2002040); // [Dorothea] You really mean we never know when we might lose our lives?

		// C029 ---------------------------------------------------------------
		Msg(2002041); // [Tiare] Th-That's reality...
		Msg(2002042); // [Tiare] Ordinary Cave Raiders just... die this easily...
		Msg(2002043); // [Tiare] Unlike the White Whistles of the cave raiding tales...
		Msg(2002044); // [Dorothea] I have to report this properly to the Leader...

		// C033 ---------------------------------------------------------------
		Tiare.LookAtCamera();
		Doroth.LookAtCamera();
		Player.Facial("Idle.Sad");

		Msg(2002045); // [Dorothea]{NAME}... Can I ask this of you?

		// C034 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg(2002046); // [Dorothea] It seems you were the only one who saw everything...

		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(1.f);

		// C035 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Doroth.Facial("Idle.Sad");

		Msg(2002047); // [Dorothea] I never thought our fellow apprentices would suddenly start disappearing.

		// C034 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg(2002048); // [Dorothea] So it's just the 3 of us now...

		// Accept quest: Sad Report
		Adv.QuestOrders(33);

		// MIA_2_003To Best Friend 2
		SetEventNo(200310);

		Adv.BlackFadeOut();
		Adv.WarpPlayer(n"EvPos_D200220");

		// Update event state
		UpdateEvent();

		// Here, fade to black and end the event. Player control becomes available.
		// The next flag is to return to Belchero Orphanage and talk to Jiruo.
		Adv.OnSaveAndEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Character conversation event(Tiare)
	//-------------------------------------------------------------------------
	void Deep200310_TalkTiare()
	{
		auto Ctrl = Adv.OnBeginEvent(false);

		Msg(2002041); // [Tiare] Th-That's reality...

		Adv.OnEndEvent(false);
	}
	//-------------------------------------------------------------------------
	//	Character conversation event(Dorothea)
	//-------------------------------------------------------------------------
	void Deep200310_TalkDorothea()
	{
		auto Ctrl = Adv.OnBeginEvent(false);

		Msg(2002044); // [Dorothea] I have to report this properly to the Leader...
		Msg(2002045); // [Dorothea]{NAME}... Can I ask this of you?

		Adv.OnEndEvent(false);
	}

}; // class DeepEvent01
