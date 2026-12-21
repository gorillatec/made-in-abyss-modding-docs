//*****************************************************************************
//	Map06 1st Layer / Wind-Waiting Windmill
//
//	MIA_3_001 Side Quest arc Relic Collector: Part 1
//	MIA_3_017 Subquest arc: A Certain Wish
//	MIA_4_042 Character Quest arc: Friends
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent06 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_3_001_10Find a collapsed person
	// MIA_3_001_20Find the hired Cave Raider
	private		UASPreloadActor		TalkDechu;		// Detchuanga
	private		UASPreloadActor		TalkCaveRaider;	// Hired Cave Raider
	// MIA_4_042_10Arrive at the 3rd checkpoint
	private		UASPreloadActor		BackPack;		// Raul's backpack
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Before clearing the quest 2-person material search, forbid random silkfang placement
		if(!Adv.IsClearedQuest(39)) Adv.bStopRandomSpawn = true;

		if(false
			// MIA_3_001_10Find a collapsed person
			|| Sub3001_IsActive(0)
			// MIA_3_001_20Find the hired Cave Raider
			|| Sub3001_IsActive(1)
		) {
			TalkDechu      = Adv.PreloadTalkActor("0370Dechuanga"	   , "Ev", n"EvPos_S300111", false);
			TalkCaveRaider = Adv.PreloadTalkActor("0420HiredCaveRaider", "Ev", n"EvPos_S300120");

			SetEvFlag(EEventFlag::LOAD_ENEMY_LEVEL, false);
		}

		// MIA_4_042_10Arrive at the 3rd checkpoint
		if(Chr4040_IsActive(3))
		{
			// Raul's backpack
			BackPack  = Adv.PreloadTalkItem("BackPack_M", n"EvPos_C404210");

			SetEvFlag(EEventFlag::LOAD_ENEMY_LEVEL, false);
		}

		if(!GetEvFlag(EEventFlag::LOAD_ENEMY_LEVEL))
		{
			// Random placement prohibited
			Adv.bStopRandomSpawn = true;
		}
	}
	//*************************************************************************
	//	Update event state
	//*************************************************************************
	void UpdateEvent() override
	{
		//---------------------------------------------------------------------
		//	Setup character for conversation
		//---------------------------------------------------------------------
		// MIA_3_001_10Find a collapsed person
			 if(Sub3001_IsActive(0)) Sub300110_TalkSetup();
		// MIA_3_001_20Find the hired Cave Raider
		else if(Sub3001_IsActive(1)) Sub300120_TalkSetup();
		// MIA_4_042_10Arrive at the 3rd checkpoint
		if(BackPack != nullptr) BackPack.Show();

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// Detchuanga ! mark settings
		if(TalkDechu	  != nullptr) TalkDechu		.ShowCaution(EventStatus.GetCautionType(6, 370), false);
		// Hired Cave Raider's exclamation mark settings
		if(TalkCaveRaider != nullptr) TalkCaveRaider.ShowCaution(EventStatus.GetCautionType(6, 420), false);

		// MIA_3_001_10Find a collapsed person
			 if(Sub3001_IsActive(0)) EnableCollisionFromFindTag(n"EvOverlap_S300110");
		// MIA_3_001_20Find the hired Cave Raider
		else if(Sub3001_IsActive(1)) EnableCollisionFromFindTag(n"EvOverlap_S300120");

		// MIA_3_017_20Offer a Relic to the deceased
		if(Sub3017_IsActive(1)) EnableCollisionFromFindTag(n"EvOverlap_S301720", true, EMIACautionEnum::Sub);

		// MIA_4_042_10Arrive at the 3rd checkpoint
		if(Chr4040_IsActive(3)) EnableCollisionFromFindTag(n"EvOverlap_C404210", true, EMIACautionEnum::Main);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_3_001_10Find a collapsed person
			 if(CallEvNo == 300110) OnExecEvent(n"Sub300110_TalkDechu");
		// MIA_3_001_20Find the hired Cave Raider
		else if(CallEvNo == 300120) OnExecEvent(n"Sub300120_CaveRaider");
		// MIA_4_042_10Arrive at the 3rd checkpoint
		else if(CallEvNo == 404210 && Chr4040_IsActive(3)) OnExecEvent(n"Chr404210_Adv");
		// MIA_3_017_20Offer a Relic to the deceased
		else if(CallEvNo == 301720)
		{
			// Whether holding the offering "Relic to offer"
			if(MIAStatus::PlayerHasItem(4907, true, false, true)) OnExecEvent(n"Sub301720_Seq");
			// Not holding an offering
			else return true;
		}

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Character conversation event
	//*************************************************************************
	bool CharaTalkEvent(const int EvNo, const int CharaID) override
	{
		// MIA_3_001_20Find the hired Cave Raider
		if(Sub3001_IsActive(1)) return Sub300120_TalkEvent(CharaID);

		return false;
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_3_017_20Offer a Relic to the deceased
		if(SeqNo == 301720) OnExecEvent(n"Sub301720_FreePlay");
	}
//*****************************************************************************
//	MIA_3_001 Side Quest arc Relic Collector: Part 1
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_001_10Find a collapsed person
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//			:MIA_2_003_10Report the fall accident to Jiruo already cleared
	//	[Location]: Abyss 1st Layer - *Undecided* (first half)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Display Detchuanga in a fallen state on this map, and
	//	 It is assumed this event occurs when you examine it.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Setup character for conversation
	//-------------------------------------------------------------------------
	void Sub300110_TalkSetup()
	{
		// Detchuanga is collapsed
		TalkDechu.Show().Facial("Idle.Sleep").PlayAnim(6, 0.f);
	}
	//-------------------------------------------------------------------------
	//	Detchuanga conversation
	//-------------------------------------------------------------------------
	void Sub300110_TalkDechu()
	{
		auto Ctrl = Adv.OnBeginEvent(EnvVolume: 0.2f);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Dechu  = Ctrl.SpawnActor(370, "0370Dechuanga", false, 1.f);
		auto DechuB = Ctrl.SpawnActor(371, "0370Dechuanga");
		Dechu.PlayAnimNo = 0;
		DechuB.PlayAnimNo = 6;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam_S300110_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Dechu);
		Ctrl.BindSwitcher(1, DechuB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		DechuB.Facial("Idle.Painful");
		pause(); pause(); Adv.FadeIn(1.f);

		// rustle(Stand up)SE
		Adv.PlaySe(EEventSE::Standup_Slow);

		// Detchuanga getting up, framein
		DechuB.PlayAnim(0).PlayAnim(20, bLoop: false);
		Adv.Wait(2.f);

		Msg(3001001, 371); // [???] Ugh...

		// C002 ---------------------------------------------------------------
		// Detchuanga looking around
		DechuB.PlayAnim(11, bLoop: false);

		Msg(3001002, 371); // [???] Wh-Where am I?

		// C003 ---------------------------------------------------------------
		// Lost in thought
		DechuB.StopAnim().PlayAnim(15);

		Msg(3001003, 371); // [???] That's right... Back then, I was attacked by a primeval creature...

		// C004 ---------------------------------------------------------------
		Adv.MsgClose();
		Ctrl.ExecSeq(SeqOut(DechuB));
		Dechu.Facial("Idle.Painful");
		Ctrl.ExecSeq(SeqIn(Player, Dechu), SeqIn(Dechu));
		Adv.Wait(1.f);
		Dechu.LookAt(Player);
		Adv.Wait(1.f);

		Msg(3001004); // [???] Could it be that you were the one who tended to me?

		// C006 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C007 ---------------------------------------------------------------
		// Bow, and
		Dechu.PlayAnim(13, bLoop: false);

		Msg(3001005); // [Detchuanga] Thank you. I'm grateful. I am Detchuanga.

		Adv.MsgClose();
		Player.PlayAnim(26, bLoop: false).Facial("Idle.Talk").WaitAnime();
		Player.StopAnim().Facial("Idle.Normal");

		Msg(3001006); // [Detchuanga] ...Hmm, hmm,\n{NAME}is it. So that's your name.

		// C009 ---------------------------------------------------------------
		Dechu.Facial("Idle.BitterSmile");

		Msg(3001007); // [Detchuanga] Even a child like you, a Cave Raider is someone to rely on.

		// C010 ---------------------------------------------------------------
		Dechu.Facial("Idle.Normal");

		Msg(3001008); // [Detchuanga] By the way, did you see any other Cave Raiders around here?

		// C011 ---------------------------------------------------------------
		// Protagonist shakes head left and right
		Adv.MsgClose();
		Player.PlayAnim(5, bLoop: false).WaitAnime();

		// C012 ---------------------------------------------------------------
		Msg(3001009); // [Detchuanga] I see... I have to join up soon, somehow...
		
		// C013 ---------------------------------------------------------------
		// Detchuanga grimacing in pain
		Dechu.StopAnim().PlayAnim(2).Facial("Idle.Painful");

		Msg(3001010); // [Detchuanga] ...Ugh! Ow ow ow!!
		Msg(3001011); // [Detchuanga] The spot bitten by that primeval creature earlier...

		// C015 ---------------------------------------------------------------
		Dechu.PlayAnim(0).Facial("Idle.BitterSmile");

		Msg(3001012); // [Detchuanga] I am not a Cave Raider, but I wanted to see the Abyss with my own eyes.

		// C016 ---------------------------------------------------------------
		Dechu.Facial("Idle.Normal");

		Msg(3001013); // [Detchuanga] I hired escort Cave Raiders and dove this far down.
		Msg(3001014); // [Detchuanga] But when we were attacked by a primeval creature earlier, it seems I got separated from my escort...

		// C018 ---------------------------------------------------------------
		Dechu.Facial("Idle.Painful");

		Msg(3001015); // [Detchuanga] I don't think I can move around on this leg, and a child like you would have trouble carrying an adult like me.
		Msg(3001016); // [Detchuanga] I'll pay you properly, so could you go search for the Cave Raider I hired?

		// C020 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(1.f);

		// Settle quest: 1st Layer Survey
		Adv.QuestClear(38);
		// Accept quest: Request from a Visitor
		Adv.QuestOrders(54);

		Dechu.Facial("Idle.Normal");

		// C021 ---------------------------------------------------------------
		Msg(3001017); // [Detchuanga] Thank you. I'm counting on you.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::SUB_RELIC_COLLECTOR_1, 1);

		// Encyclopedia Detchuanga
		ReleaseCharacter(370, 0);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_3_001_20Find the hired Cave Raider
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer, *Undecided* (a place not very far from the previous event)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Setup character for conversation
	//-------------------------------------------------------------------------
	void Sub300120_TalkSetup()
	{
		// Detchuanga
		TalkDechu.LookAtPlayer().Teleport(n"EvPos_S300110");
		TalkDechu.Show().Facial("Idle.Normal").PlayAnim(0, 0.f);;

		TalkCaveRaider.Show().PlayAnim(11, 0.f).Facial("Idle.Painful");
	}
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Sub300120_TalkEvent(const int id)
	{
		// Detchuanga
		if(id == 370) OnExecEvent(n"Sub300120_TalkDechu");
		else return false;

		return true;
	}
	//-------------------------------------------------------------------------
	//	Detchuanga conversation
	//-------------------------------------------------------------------------
	void Sub300120_TalkDechu()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Dechu = Ctrl.SpawnActor(370, "0370Dechuanga", true);
		Dechu.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 41, n"EvCam_S300110_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Dechu);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Dechu.Facial("Idle.Painful");
		pause(); pause(); Adv.FadeIn();
		Dechu.PlayAnim(2);

		Msg(3001018); // [Detchuanga] I want you to search for the Cave Raider I hired. He should be somewhere near here.
		Msg(3001019); // [Detchuanga] Owww!
		Msg(3001020); // [Detchuanga] It throbs quite a bit...
		Msg(3001021); // [Detchuanga] Listen, you. I'll pay the reward in full, so please be as quick as you can.

		// Here, player control becomes available.
		Adv.OnEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Hired Cave Raider conversation
	//-------------------------------------------------------------------------
	void Sub300120_CaveRaider()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Raider = Ctrl.SpawnActor(420, "0420HiredCaveRaider", true, 0.f);
		auto Dechu  = Ctrl.SpawnActor(370, "0370Dechuanga"		, true, 1.f);
		Raider.PlayAnimNo = 11;
		Dechu.PlayAnimNo = 6;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 12, n"EvCam_S300120_C1");
		Ctrl.CreateSwitcher(2, 12, n"EvCam_S300110_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Raider);
		Ctrl.BindSwitcher(2, Dechu);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Raider.Facial("Idle.Painful");
		pause(); pause(); Adv.FadeIn();

		Msg(3001022); // [Hired Cave Raider] ...This is bad. To think I got separated from the client.

		Adv.MsgClose();

		// C002 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Raider));
		Player.SetPos(-1.f);
		Raider.SetPos(1.f).PlayAnim(2+25, 0.f).Facial("Idle.Normal"); // #1625 Hand-keyed look-at
		Ctrl.ExecSeq(SeqIn(Player, Raider), SeqIn(Raider)); // #1625

		Msg(3001023); // [Hired Cave Raider] Hey, you there! Have you seen a man around here? Not a Cave Raider, just a plain amateur.
		Msg(3001024); // [Hired Cave Raider] Yeah, that's right. His name is Detchuanga.

		// C004 ---------------------------------------------------------------
		Raider.PlayAnim(0+25); // #1625 Hand-keyed look-at

		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C005 ---------------------------------------------------------------
		Msg(3001025); // [Hired Cave Raider] Where'd you meet him? Sorry, but guide me to where that guy is.

		// C006 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		Msg(3001026); // [Hired Cave Raider] Detchuanga seems to be some rich man from a foreign country. I was hired for quite a reward too.
		Msg(3001027); // [Hired Cave Raider] Word is, he's a "Collector" who gathers Relics of the Abyss.
		Msg(3001028); // [Hired Cave Raider] His collecting habit got so bad that he finally wanted to see the Abyss with his own eyes, apparently.

		// C010 ---------------------------------------------------------------
		Raider.PlayAnim(5+25, bLoop: false); // #1625 Hand-keyed look-at

		Msg(3001029); // [Hired Cave Raider] I kept warning that it's impossible for an amateur to descend...

		// C011 ---------------------------------------------------------------
		Raider.StopAnim().PlayAnim(2+15).Facial("Idle.Surprise_One"); // #1625 Hand-keyed look-at

		Msg(3001030); // [Hired Cave Raider] ...Oh no! I better find him soon, who knows when he could get eaten!

		// C012 ---------------------------------------------------------------
		Raider.PlayAnim(0+25).Facial("Idle.Normal"); // #1625 Hand-keyed look-at

		Msg(3001031); // [Hired Cave Raider] Well then, show me the way.

		// C013 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut(1.5f);

		// C014 ---------------------------------------------------------------
		Raider.SetPos(-1.f);
		Ctrl.BindSwitcher(2, Raider);
		Ctrl.SwitchCamera(2, false);
		Raider.PlayAnim(0, 0.f).LookAt(Dechu, true);
		Adv.Wait(2.f);
		Adv.ResumeEnvSound();
		pause(); pause(); Adv.FadeIn(1.f);

		// rustle(Stand up)SE
		Adv.PlaySe(EEventSE::Standup_Slow);
		Dechu.PlayAnim(0).PlayAnim(20, bLoop: false);
		Adv.Wait(3.f);
		Dechu.LookAt(Raider);

		Msg(3001032); // [Detchuanga] Thank you so much.

		// C015 ---------------------------------------------------------------
		Dechu.Facial("Idle.Painful");

		Msg(3001033); // [Detchuanga] Sorry, but I injured my leg. Please carry me to the surface somehow.

		// C015 ---------------------------------------------------------------
		Dechu.Facial("Idle.Normal");
		Raider.PlayAnim(4, bLoop: false);

		Msg(3001034); // [Hired Cave Raider] You got it, Mr. Detchuanga.
		Msg(3001035); // [Hired Cave Raider] If I don't bring you back safely, the reward is a total loss.

		// C018 ---------------------------------------------------------------
		Dechu.LookAtCamera().PlayAnim(9, bLoop: false);
		Raider.StopAnim();

		Msg(3001036); // [Detchuanga] ...You've helped me a lot. As promised, I'll give you the reward.

		// C019 ---------------------------------------------------------------
		// * Here, hand over cash as thanks. They are set as extremely wealthy, so
		// Set it as a fairly large sum of money, within a range that does not break the game balance.

		// Settle quest: Request from a Visitor
		Adv.QuestClear(54);

		// C020 ---------------------------------------------------------------
		Dechu.WaitAnime().PlayAnim(1);

		Msg(3001037); // [Detchuanga] Well then, I'll take my leave. Thank you,{NAME}.

		// C022 ---------------------------------------------------------------
		// Detchuanga, frameout
		Dechu.PlayAnim(2).Facial("Idle.Painful");

		Msg(3001038); // [Detchuanga] Owww!

		Adv.MsgClose(true);

		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In();
		Adv.MuteEnvSound();
		Adv.Wait(1.f);

		Msg(9001013); // [Information]{NAME}also got worried and returned to the surface together.

		Msg(9001014); // [Information] Upon safely arriving on the surface,\n{NAME}returned to the orphanage.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Delete Detchuanga and the hired Cave Raider
		Adv.DestroyPreloadActor(TalkDechu);
		Adv.DestroyPreloadActor(TalkCaveRaider);
		TalkDechu = TalkCaveRaider = nullptr;

		SetEvVal(EEventValue::SUB_RELIC_COLLECTOR_1, 2);

		// Encyclopedia Hired Cave Raider
		ReleaseCharacter(420, 0);

		// To Belchero Orphanage
		Adv.OnChangeMap(80);
	}
//*****************************************************************************
//	MIA_3_017 Subquest arc: A Certain Wish
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_017_20Offer a Relic to the deceased
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer, Wind-Riding Windmill
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: On this map, a place with a nice view where many Wind-Riding Windmills can be seen
	//	Place a survey point somewhere, and when it is examined
	// This event is expected to occur.
	// (Hoping for somewhere in the plaza where the map-travel gondola is placed)
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Sub301720_Seq()
	{
/*
		Msg(3017010); // [Information]{NAME}offered a Relic at a scenic spot where the Wind-Riding Windmill can be seen well.
		Msg(3017011); // [Information] Then they quietly offered a silent prayer for the Cave Raider who lost their life in this place.
		Msg(3017012); // [Information] After finishing the silent prayer, you decided to return to Belchero Orphanage.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(3017010, 3017012);

		// Play sequence
		Adv.SequenceSetup(FadeOutSpeed: 1.f);
		Adv.DirectPlaySequence("SEQ_MIA_3_017_20", 301720);

		// Free play after playing the sequence
	}
	//-------------------------------------------------------------------------
	//	Free play after playing the sequence
	//-------------------------------------------------------------------------
	void Sub301720_FreePlay()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Disable offering point
		EnableCollisionFromFindTag(n"EvOverlap_S301720");

		SetEvVal(EEventValue::SUB_WISH, 2);

		// Quest achieved: To the Wind-Riding Windmill
		Adv.QuestAchieved(53);
		MIAStatus::PlayerDecItem(4907, 1, true);

		// To Belchero Orphanage
		Adv.OnChangeMap(80, 3);
	}
//*****************************************************************************
//	MIA_4_042 Character Quest arc: Friends
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_042_10Arrive at the 3rd checkpoint
	//
	//	[Condition]: [Red Whistle] (Apprentice) -> Can dive to the 1st Layer
	//			: or
	//			: Blue Whistle (full-fledged) -> can delve to the 2nd Layer
	//			:MIA_2_003_80Return to the Orphanage cleared
	//			:MIA_2_007_50Accept Moon Whistle promotion quest, not cleared
	//	[Location]: Abyss 1st Layer, *Undecided* (near the cliff / deeper than the 2nd point)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 It is assumed this event occurs when the player moves there under player control.
	//
	//	* As an exceptional trigger condition, once Moon Whistle or above,
	//	 Set this event so it does not trigger.
	//*************************************************************************
	void Chr404210_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent(false);
		Adv.Widget.EventBeltIn();

		// Settle quest: 3rd checkpoint
		Adv.QuestClear(77);

		// Character loading
		auto Nat      = Ctrl.SpawnActor(160, "0160Nat",      true,   1.f);
		auto Dorothea = Ctrl.SpawnActor(390, "0391Dorothea", false, -1.f);
		Dorothea.PlayAnimNo = 0;

		Adv.BlackFadeOut();
		Adv.Wait(1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C404210_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Nat);
		Ctrl.BindSwitcher(1, Dorothea);

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Nat.PlayAnim(2);
		Dorothea.LookAt(Nat);

		Msg(4042001); // [Nat] Hm? It's someone's backpack...
		Msg(4042002); // [Nat] Must've belonged to a lost Cave Raider, but...

		// C004 ---------------------------------------------------------------
		Nat.Facial("Idle.Surprise_One");

		Msg(4042003); // [Nat] ...Ah!?

		// C005 ---------------------------------------------------------------
		Adv.StopBgm();
		Dorothea.PlayAnim(8).Facial("Idle.Normal");
		Ctrl.ExecSeq(SeqIn(Dorothea, Nat));

		Msg(4042004); // [Dorothea] What's wrong, Nat?

		// C006 ---------------------------------------------------------------
		Nat.PlayAnim(17).LookAt(Dorothea);

		Msg(4042005); // [Nat] This...
		Msg(4042006); // [Nat] It's Raul's belongings!

		// C008 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious
		Dorothea.PlayAnim(6,0.3f).Facial("Idle.Surprise_One");

		Msg(4042007); // [Dorothea] Huh? Raul...?

		// C009 ---------------------------------------------------------------
		Dorothea.PlayAnim(2).Facial("Idle.Angry");
		Nat.PlayAnim(0).LookAt(LookTarget1);

		Msg(4042008); // [Nat] Hey! Let's search this area!
		Msg(4042009); // [Nat] If we find Raul, I want to mourn him properly!

		// C011 ---------------------------------------------------------------
		Adv.StopBgm();
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C012 ---------------------------------------------------------------
		Dorothea.PlayAnim(3).Facial("Idle.Sad").LookAtCamera();
		Nat.Hide();
		Adv.TimeElapsed();

		Msg_(4042010);// [Dorothea] ......

		// C013 ---------------------------------------------------------------
		Nat.PlayAnim(3, 0.f).PlayAnim(5, bLoop: false).Facial("Idle.Painful");
		Ctrl.ExecSeq(SeqIn(Nat, LookTarget1), SeqLookAt(Dorothea, Nat));

		Msg(4042011); // [Nat] No sign of him...
		Msg(4042012); // [Nat] Does that mean only his belongings fell around here?

		// C015 ---------------------------------------------------------------
		Adv.PlayBgm(35); // sadness

		Dorothea.PlayAnim(14).Facial("Idle.Sad_Close").NoLook();

		Msg(4042013); // [Dorothea] ...Raul...

		// C016 ---------------------------------------------------------------
		Nat.StopAnim().PlayAnim(0).Facial("Idle.Normal").LookAt(Dorothea);

		Msg(4042014); // [Nat] Umm...

		// C017 ---------------------------------------------------------------
		Dorothea.PlayAnim(0).Facial("Idle.Sad").LookAt(Nat);
		Nat.PlayAnim(10);

		Msg(4042015); // [Nat] Look... you know, that thing.

		// C018 ---------------------------------------------------------------
		Nat.PlayAnim(0).Facial("Idle.Painful");

		Msg(4042016); // [Nat] That's just how it is!

		// C019 ---------------------------------------------------------------
		Adv.StopBgm();
		Dorothea.PlayAnim(6,0.3f);
		Nat.Facial("Idle.Normal");

		Msg(4042017); // [Dorothea] ...???

		// C020 ---------------------------------------------------------------
		Dorothea.PlayAnim(2);
		Nat.PlayAnim(17);

		Msg_(4042018);// [Nat] ......

		// C021 ---------------------------------------------------------------
		Nat.PlayAnim(2);

		Msg(4042019); // [Nat] ...Pull yourself together, Dorothea!

		// C022 ---------------------------------------------------------------
		Nat.PlayAnim(0);

		Msg(4042020); // [Nat] If it's Riko, she'll cheer up right away!

		// C023 ---------------------------------------------------------------
		Nat.PlayAnim(12);

		Msg(4042021); // [Nat] She was stupidly tough about stuff like that!

		// C024 ---------------------------------------------------------------
		Nat.PlayAnim(0);

		Msg_(4042022);// [Dorothea] ......

		// C025 ---------------------------------------------------------------
		Nat.Facial("Idle.Angry");

		Msg(4042023); // [Nat] Just forget about everything else when you're in the Abyss!

		// C026 ---------------------------------------------------------------
		Nat.PlayAnim(12);

		Msg(4042024); // [Nat] Save the moping until we're back at the orphanage! Got it?!

		// C027 ---------------------------------------------------------------
		Dorothea.PlayAnim(3).Facial("Idle.Normal");
		Nat.PlayAnim(0).Facial("Idle.Normal");

		Msg(4042025); // [Dorothea] Yes...

		// C027 ---------------------------------------------------------------
		Dorothea.PlayAnim(4, bLoop: false);

		Msg(4042026); // [Dorothea] Understood... Senior Nat...
		Msg(4042027); // [Nat] All right, cave raiding is over! We're going back to the orphanage!

		SetEvVal(EEventValue::CHR_NAT, 4);

		// To Belchero Orphanage
		Adv.OnChangeMap(80);
	}
	//*************************************************************************
	//	Scenario control: Raul's corpse
	//
	//	For Raul, who fell to his death in the following event, no special event is prepared
	//	not, but I'd like to place a corpse somewhere on the 2nd Layer.
	//	"MIA_2_002_30" "Go to rescue companion Raul"
	//*************************************************************************

}; // class DeepEvent06
