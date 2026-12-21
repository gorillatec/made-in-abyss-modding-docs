//*****************************************************************************
//	Map31 4th Layer / Nanachi's Hideout
//
//	MIA_4_016 Character Quest arc: Nanachi
//	MIA_4_017 Character Quest arc: Request from Nanachi
//	MIA_4_018 Character Quest arc: A Meal for Nanachi
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent31 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	private		UASPreloadActor		TalkNanachi;	// Nanachi
	private		UASPreloadActor		TalkMitty;		// Mitty
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		TalkNanachi = Adv.PreloadTalkActor("0080Nanachi", "EV", n"EvPos01");
		TalkMitty   = Adv.PreloadTalkActor("0090Mitty"  , "EV", n"EvPos02");

		// Nanachi's quest can be accepted after leaving the map
		if(!Adv.bIsGameLoaded) SetEvVal(EEventValue::EVENT_COUNT_NANACHI, 0);
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// MIA_4_016_10The protagonist collapses near death
		if(Chr4016_IsActive(2))
		{
			OnExecEvent(n"Chr401610_C008_Seq");
			return true;
		}

		// Minimap display control
		Adv.GI.SetMiniMapUnknown(PlayerIsSafeHouse());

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
		TalkNanachi.Show();
		TalkMitty.Show();

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		//---------------------------------------------------------------------
		//	Nanachi exclamation mark
		//---------------------------------------------------------------------
		TalkNanachi.ShowCaution(EventStatus.GetCautionType(31, 80));
	}
	//*************************************************************************
	//	Character conversation event
	//*************************************************************************
	bool CharaTalkEvent(const int EvNo, const int CharaID) override
	{
		// MIA_4_018_10Have Nanachi eat the meal
			 if(CharaID == 80 && Chr4018_IsActive(0)) OnExecEvent(n"Chr401810_TalkNanachi");
		// MIA_4_017_10Asked by Nanachi for cooking ingredients
		else if(CharaID == 80 && Chr4017_IsActive(0)) OnExecEvent(n"Chr401710_TalkNanachi");
		// MIA_4_017_20Give cooking ingredients to Nanachi
		else if(CharaID == 80 && Chr4017_IsActive(1)) OnExecEvent(n"Chr401720_TalkNanachi");
		// MIA_4_017_30Randomly occurring Nanachi errand
		else if(CharaID == 80 && Chr4017_IsActive(2)) OnExecEvent(n"Chr401730_TalkNanachi");
		// MIA_4_017_40Clear the randomly occurring Nanachi errand
		else if(CharaID == 80 && Chr4017_IsActive(3)) OnExecEvent(n"Chr401740_TalkNanachi");
		// Generic conversation event
		else return Common_TalkEvent(CharaID);

		return true;
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_4_016_10The protagonist collapses near death
		if(SeqNo == 401610) OnExecEvent(n"Chr401610_C044_Adv");
	}
//*****************************************************************************
//	MIA_4_016 Character Quest arc: Nanachi
//*****************************************************************************
	//*************************************************************************
	//	Is event occurring(DeepEventBaseDo not move to)
	//*************************************************************************
	bool Chr4016_IsActive(const int Phase)
	{
		return (true
			// MIA_4_016_10Has not seen "The protagonist collapses near death"
			&& GetEvVal(EEventValue::CHR_NANACHI) == Phase
		);
	}
	//*************************************************************************
	//	MIA_4_016_10The protagonist collapses near death
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	* The following series of Riko or Reg sub-events
	//	 Not currently being played.
	//	·DeepArc character <<MIA_4_001_10" "Encounter with the girl who got a stomachache"
	//	OR
	//	·DeepArc character <<MIA_4_011_10" "Encounter with the cloaked boy"
	//
	//	[Location]: Abyss 4th Layer, Goblets of Giants (anywhere)
	//	[Time]: Not specified (anytime OK)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs under special conditions.
	//	 On death other than Infinite Fall (<- floor-fall death is OK),
	//	 The trigger condition is when it would normally become Exploration Failed!
	//	* Also assumed to be limited to Goblets of Giants on the 4th Layer.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C008~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr401610_C008_Seq()
	{
/*
		Msg(4016006); // [Nanachi] Nnaaa?
		Msg(4016007); // [Nanachi] Why is this one hanging two whistles?
		Msg(4016008); // [Nanachi] A normal Cave Raider only has one whistle, though...
		Msg(4016009); // [Nanachi] Well, it's none of my business.
		Msg(4016010); // [Nanachi] Phew. That should take care of the prep work.
//		Msg(4016011); // [Nanachi] I'll leave the rest for tomorrow. Just in case, keep them restrained.
		Msg(4016012); // [Nanachi] Whether you come back or not... from here on, it's up to you.
		Msg(4016013); // [Nanachi] Fwaaah...!
		Msg(4016014); // [Nanachi] Surely that one's already dead by now, though.
		Msg(4016015); // [Nanachi] Let's have a looksee.
		Msg(4016016); // [Nanachi] What, it's still alive. This one's stubborn.
		Msg(4016017); // [Nanachi] Whaaa.
		Msg(4016018); // [Nanachi] Even if you came back to life it'd be a pain, so I'll dump you back where you were.
		Msg(4016019); // [Nanachi] If they're lucky, they might even survive, right?
		Msg(4016020); // [Nanachi] ...Wha!?
		Msg(4016021); // [Nanachi] No way, this thing! Standing up out of nowhere!
		Msg(4016022); // [Nanachi] You’re a tough one...
		Msg(4016023); // [Nanachi] In this state, if I treat you, you might just survive.
		Msg(4016024); // [Nanachi] But since you've seen this place, I might as well...
		Msg(4016025); // [???] Nnaaa.
		Msg(4016026); // [Nanachi] Mitty? What's wrong?
		Msg(4016027); // [Mitty] Nnaaa.
		Msg(4016028); // [Nanachi] What is it, Mitty? Have you taken a liking to this one?
		Msg(4016029); // [Nanachi] Yeah, that's right. It's usually nothing but old guys, but someone around the same age...
		Msg(4016030); // [Mitty] Nnaaa.
		Msg(4016031); // [Nanachi] Oh, fine. I guess I'll help.
		Msg(4016032); // [Mitty] Nnaaa.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4016006, 4016010);
		Adv.AddSequenceBacklogs(4016012, 4016032);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::STOP, true, -1.f);
		Adv.DirectPlaySequence("SEQ_MIA_4_016_10", 401610);

		// After sequence play Chr401610_C044_Adv to
	}
	//-------------------------------------------------------------------------
	//	C044~(ADV)
	//-------------------------------------------------------------------------
	void Chr401610_C044_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player  = Ctrl.SpawnPlayer(false, -1.f);
		auto Nanachi = Ctrl.SpawnActor(80, "0080Nanachi");
		Nanachi.PlayAnimNo = 0;

		TalkMitty.bSkipHide = true;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2,  1, n"EvCam02_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Nanachi);

		// C044 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Nanachi.Facial("Idle.BitterSmile");
		pause(); pause(); Adv.FadeIn();

//		Msg(4016033); // [Nanachi] Nnaaa, you're awake.
		Msg(4016034); // [Nanachi] Looks like you managed to make it back somehow.

		int sel = Choice(
			// [Choice 1] Who are you!?
			4016035,
			// [Choice 2] Where...is this place?
			4016036
		);

		// [Choice 1] Who are you!?
		if(sel == 0)
		{
			// C046 -----------------------------------------------------------
			Nanachi.PlayAnim(7).Facial("Idle.Angry");

			Msg(4016037); // [Nanachi] What's with that way of talking. I helped you, and you're a rude one.
		}
		// [Choice 2] Where...is this place?
		else
		{
			// C047 -----------------------------------------------------------
			Nanachi.PlayAnim(7).Facial("Idle.Normal");

			Msg(4016038); // [Nanachi] This is my hideout. You were on the verge of death, so I carried you here.
		}

		// C048 ---------------------------------------------------------------
		Nanachi.PlayAnim(0).Facial("Idle.BitterSmile");

		Msg(4016039); // [Nanachi] No need to be so cautious.

		// C049 ---------------------------------------------------------------
		Nanachi.Facial("Idle.Normal");

		Msg(4016040); // [Nanachi] As for me, as you can see, I'm a fluffy stuffed animal.
		Msg(4016041); // [Nanachi] I'm Nanachi.

		// C051 ---------------------------------------------------------------
		Player.Show();
		Nanachi.SetPos(1.f);
		Ctrl.SwitchCamera(2);
		Nanachi.LookAt(Player);
		Player.LookAt(Nanachi, true);

		Msg(4016042); // [Nanachi] And this here is... my cute partner, Mitty.
		Msg_(4016043); // [Mitty] Nnaaa.

		// C053 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Msg(4016044); // [Nanachi] And who are you?

		// C054 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.PlayAnim(10, bLoop: false).Facial("Idle.Talk");
		Adv.Wait(3.f);
		Player.StopAnim().Facial("Idle.Normal");

		Msg(4016045); // [Nanachi] ...Hmm,\n{NAME}huh.

		// C055 ---------------------------------------------------------------
		Nanachi.Facial("Idle.Amazed");

		Msg(4016046); // [Nanachi] If it's thanks for saving you, say it to Mitty.

		// C056 ---------------------------------------------------------------
		Nanachi.PlayAnim(7).Facial("Idle.Normal");

		Msg(4016047); // [Nanachi] I was unconvinced about what to do with you.

		// C057 ---------------------------------------------------------------
		Nanachi.PlayAnim(0);

		Msg(4016048); // [Nanachi] Anyway, you're still not fully recovered. Don't push yourself for a while.

		// C058 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C059 ---------------------------------------------------------------
		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In().WaitAnime();

		Msg(4016049); // [Nanachi] After this, that one... how should I get rid of them?

		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1012);

		// C061 ---------------------------------------------------------------
		Player.OffsetYaw = 180.f; Player.SetPos(-2.2f, false);
		Player.NoLook(true);
		Nanachi.Hide();
		Nanachi.Facial("Idle.Surprise_One").LookAt(Player);
		Adv.Wait(2.f);

		// Is cooking
		Adv.PlaySe(EEventSE::Cooking_Knife);
		Adv.Wait(0.5f);
		Adv.PlaySe(EEventSE::Cooking_Knife);
		Adv.Wait(0.5f);
		Adv.PlaySe(EEventSE::Cooking_Knife);
		Adv.Wait(0.5f);
		Adv.PlaySe(EEventSE::Cooking_Knife);
		Adv.Wait(0.5f);

		pause(); pause(); Adv.FadeIn();

		// C062 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Nanachi, Player));
		Nanachi.PlayAnim(2);

		Msg(4016050); // [Nanachi] What are you doing?

		Ctrl.ExecSeq(SeqOut(Player));
		Player.OffsetYaw = 0.f; Player.SetPos(-1.f);
		Ctrl.ExecSeq(SeqIn(Player, Nanachi));

		// C063 ---------------------------------------------------------------
		Nanachi.PlayAnim(0).Facial("Idle.Normal");

		Msg(4016051); // [Nanachi] Could it be you're cooking?

		// C064 ---------------------------------------------------------------
		Nanachi.PlayAnim(2).Facial("Idle.Amazed");

		Msg(4016052); // [Nanachi] You guys, I don't trust anything Cave Raiders make, so I won't eat it.

		// C065 ---------------------------------------------------------------
		Nanachi.PlayAnim(0).Facial("Idle.Normal");

		// Protagonist, disappointed
		Adv.MsgClose();
		Player.PlayAnim(14, bLoop: false).Facial("Idle.Sad");
		Adv.Wait(2.f);

		// C066 ---------------------------------------------------------------
		Msg(4016053); // [Nanachi] Well, if I'm watching you make it, I guess I could eat some...

		// C067 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Normal").WaitAnime();

		// C068 ---------------------------------------------------------------
		Nanachi.PlayAnim(2);

		Msg(4016054); // [Nanachi] All right, all right.

		// C069 ---------------------------------------------------------------
		Adv.StopBgm();
		Nanachi.PlayAnim(7).Facial("Idle.SmugFace");

		Msg(4016055); // [Nanachi] But I'm picky about cooking, you know?

		// If not holding a meal
		if(!HasItem(EItemKind::IK_Cuisine, true, 1))
		{
			// Using ingredients from Nanachi's house, treat it as having cooked on your own,
			// Possess a meal
			MIAStatus::PlayerAddItem(6330, 1, true);
		}

		// *** Here, transition to the item list screen.
		// Select Cooking or Recipe under player control.
		// -> If item selection is canceled after the transition,
		// Run the Choice 2 process (= same process as not teaching)
		int ItemID = Adv.SelectPresent(EItemKind::IK_Cuisine, 1, false);
		FMIACookingRecipeInfo RecipeInfo;

		// If canceled, treat as Riko Bomb
		if(ItemID < 0) ItemID = 6010;
		else MIAStatus::PlayerDecItem(ItemID, 1, true);

		// Note: The following process branches by condition and displays only one.
		if(ItemID > 0 && GetRecipeInfo(ItemID, RecipeInfo))
		{
			FMIAEventMessage Evaluate;
			Evaluate.CharaID = 80;
			Evaluate.Message = RecipeInfo.NanachiEvaluateText;
			Evaluate.Voice   = RecipeInfo.NanachiEvaluateVoice;

			// (1) The selected Cooking or Recipe gets a high rating
			// If it is judged
			if(RecipeInfo.NanachiEvaluation == 2)
			{
				// C070 -------------------------------------------------------
				Nanachi.PlayAnim(22).Facial("Idle.Eat");
				Adv.Wait(0.5f);
				Adv.PlaySe(EEventSE::Meals);
				Adv.Wait(2.f);

				Player.Facial("Idle.Happy");
				Nanachi.PlayAnim(25).Facial("Idle.Yummy");
				Adv.PlayBgm(109, 1.f); // High cooking rating

				Adv.Msg(9001028, Evaluate, false, false, LogParam: ItemID); // Nanachi evaluation message

				Msg_(4016056); // [Nanachi] Nnaaa...
				Msg_(4016057); // [Nanachi] What is this?!

				// C071 -------------------------------------------------------
				// Nanachi eats it all without stopping the spoon.
				// An eating loop is fine.

				// C072 -------------------------------------------------------
				Nanachi.PlayAnim(0).Facial("Idle.Shy");

				Msg(4016058); // [Nanachi] What’s with that face?!
				Msg(4016059); // [Nanachi] Don’t look at me.

				// Cooking was highly rated
				SetEvFlag(EEventFlag::CHR_401610_DELICIOUS);
			}
			// (2) The selected Cooking or Recipe gets a medium rating
			// If it is judged
			else if(RecipeInfo.NanachiEvaluation == 1)
			{
				// C075 -------------------------------------------------------
				Nanachi.PlayAnim(22).Facial("Idle.Eat");
				Adv.Wait(0.5f);
				Adv.PlaySe(EEventSE::Meals);
				Adv.Wait(2.f);

				Nanachi.PlayAnim(24);
				Adv.PlayBgm(108, 1.f); // Cooking rating: average

				Adv.Msg(9001028, Evaluate, LogParam: ItemID); // Nanachi evaluation message

				Msg(4016060); // [Nanachi] What? It's no different from my cooking.
			}
			// (3) The selected cooking or recipe is judged Irredeemable
			// If it is judged
			else
			{
				// C077 -------------------------------------------------------
				Nanachi.PlayAnim(23).Facial("Idle.Yuck");
				Adv.PlayBgm(107, 1.f); // Low cooking rating

				Adv.Msg(9001028, Evaluate, LogParam: ItemID); // Nanachi evaluation message

				Nanachi.PlayAnim(2);

				Msg(4016061); // [Nanachi] Can this be eaten?

				// C078 -------------------------------------------------------
				// Protagonist dejected performance.
				Adv.MsgClose();
				Player.PlayAnim(14).Facial("Idle.Sad_Close");
				Adv.Wait(2.f);
			}
			// Note: In any of the above cases (1), (2), or (3), join here.

			// C080 -----------------------------------------------------------
			Adv.MsgClose();
			Adv.BlackFadeOut(1.f);
			Player.PlayAnim(0, 0.f).Facial("Idle.Normal");
			Nanachi.PlayAnim(0).Facial("Idle.Normal");
			Adv.Wait(2.f);
			pause(); pause(); Adv.FadeIn();

			// C081 -----------------------------------------------------------
			Msg(4016062); // [Nanachi] ...You've gotten a lot better.

			// C082 -----------------------------------------------------------
			// Protagonist nods.
			Adv.MsgClose();
			Player.PlayAnim(4, bLoop: false).WaitAnime();

			// C083 -----------------------------------------------------------
			Nanachi.PlayAnim(7).Facial("Idle.BitterSmile");

			Msg(4016063); // [Nanachi] Well then, how about you get out of here soon?

			// C084 -----------------------------------------------------------
			Nanachi.PlayAnim(0).Facial("Idle.Angry");

			Msg(4016064); // [Nanachi] But don't you ever tell anyone about us.

			// C085 -----------------------------------------------------------
			Nanachi.PlayAnim(7);

			Msg(4016065); // [Nanachi] Getting involved with other people is dangerous. Look at us, and you can guess why, right?

			// C086 -----------------------------------------------------------
			Nanachi.PlayAnim(0).Facial("Idle.Normal");

			// Protagonist nods.
			Adv.MsgClose();
			Player.PlayAnim(4, bLoop: false).WaitAnime();

			// C087 -----------------------------------------------------------
			Msg(4016066); // [Nanachi] I know you're not a bad guy, so you can come here once in a while.

			// Here, branch the scenario based on the evaluation above.

			// Note: The following process branches by condition and displays only one.

			// (1) The selected Cooking or Recipe gets a high rating
			// If it is judged
			if(RecipeInfo.NanachiEvaluation == 2)
			{
				// C088 -------------------------------------------------------
				Nanachi.PlayAnim(1);

				Msg(4016067); // [Nanachi] ...So, well, I'll eat it once in a while.

				// C089 -------------------------------------------------------
				Nanachi.Facial("Idle.Shy");

				Msg(4016068); // [Nanachi] What do you mean, what... Look, it's that.

				// C090 -------------------------------------------------------
				Nanachi.PlayAnim(2);

				Msg(4016069); // [Nanachi] It's your cooking!
			}
			// (2) The selected Cooking or Recipe gets a medium rating
			// If it is judged
			else if(RecipeInfo.NanachiEvaluation == 1)
			{
				Msg(4016070); // [Nanachi] ...So, well, I'll eat your cooking once in a while.
				Msg(4016071); // [Nanachi] It's not much different from what I make, but...
			}
			// (3) The selected cooking or recipe is judged Irredeemable
			// If it is judged
			else
			{
				// C095 -------------------------------------------------------
				Nanachi.PlayAnim(2).Facial("Idle.Amazed");

				Msg(4016072); // [Nanachi] ...But, well, your cooking is the one thing I can't take anymore.

				// C096 -------------------------------------------------------
				Nanachi.PlayAnim(0);

				Msg(4016073); // [Nanachi] Next time, I'll let you eat my cooking.
			}
		}
		// In any of the above cases (1), (2), or (3), join here.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		EvCleared(EEventValue::CHR_NANACHI);
		SetEvVal(EEventValue::EVENT_COUNT_NANACHI, 1);

		Adv.WarpPlayer(n"FromSt31_1");

		// Minimap display control
		Adv.GI.SetMiniMapUnknown(true);

		// Encyclopedia Nanachi
		ReleaseCharacter( 80, 0);
		// Encyclopedia Mitty
		ReleaseCharacter( 90, 0);

		// Update event state
		UpdateEvent();

		// Player control becomes available as is.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	Game control: unlock Nanachi's Hideout
	//
	//	From this event on, you can go to Nanachi's hideout (Nanachi House).
	//	-> When a supporter is present, you cannot enter Nanachi's hideout, or something?
	//*************************************************************************
//*****************************************************************************
//	MIA_4_017 Character Quest arc: Request from Nanachi
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_017_10Asked by Nanachi for cooking ingredients
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer, Nanachi's Hideout (Nanachi House)
	//	[Time]: Not specified (anytime OK)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you talk to Nanachi on this map.
	//
	//	* This event is intended to occur only once.
	//	 Besides the conditions above, please add gameplay trigger conditions and set the event.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Nanachi conversation
	//-------------------------------------------------------------------------
	void Chr401710_TalkNanachi()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player   = Ctrl.SpawnPlayer(false, -1.f);
		auto Nanachi  = Ctrl.SpawnActor(80, "0080Nanachi", false, 1.f);
		auto NanachiB = Ctrl.SpawnActor(81, "0080Nanachi");
		Nanachi.PlayAnimNo = 0;
		NanachiB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Nanachi);
		Ctrl.BindSwitcher(1, NanachiB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Nanachi.LookAt(Player);
		pause(); pause(); Adv.FadeIn();

		Msg(4017001, 81); // [Nanachi] Nnaaa,{NAME}huh.

		// C003 ---------------------------------------------------------------
		NanachiB.PlayAnim(7);

		Msg(4017002, 81); // [Nanachi] There's something I want to ask of you.

		// C004 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(NanachiB));
		Ctrl.ExecSeq(SeqIn(Player, Nanachi), SeqIn(Nanachi, Player));

		Msg(4017003); // [Nanachi] Right now, I'm a little tied up and can't step away.

		// C005 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C006 ---------------------------------------------------------------
		Msg(4017004); // [Nanachi] That helps. Well then...
		Msg(4017005); // [Nanachi] Gather the biggest Demonfish, yellow-shining grass, and Hammerbeak eggs you can.

		// Accept quest: Trial Quest
		Adv.QuestOrders(98);

		// C007 ---------------------------------------------------------------
		Nanachi.PlayAnim(7).Facial("Idle.SmugFace");

		Msg(4017006); // [Nanachi] Chop chop.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_NANACHI_REQUEST, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_4_017_20Give cooking ingredients to Nanachi
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//
	//	[Location]: Abyss 4th Layer, Nanachi's Hideout (Nanachi House)
	//	[Time]: Not specified (anytime OK)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: While possessing all items requested in the previous event,
	//	 If you talk to Nanachi on this map, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Nanachi conversation
	//-------------------------------------------------------------------------
	void Chr401720_TalkNanachi()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player   = Ctrl.SpawnPlayer(false, -1.f);
		auto Nanachi  = Ctrl.SpawnActor(80, "0080Nanachi", false, 1.f);
		auto NanachiB = Ctrl.SpawnActor(81, "0080Nanachi");
		Nanachi.PlayAnimNo = 0;
		NanachiB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Nanachi);
		Ctrl.BindSwitcher(1, NanachiB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Nanachi.LookAt(Player);
		pause(); pause(); Adv.FadeIn();

		Msg(4017007, 81); // [Nanachi] Oh, you gathered them, huh~.

		// C003 ---------------------------------------------------------------
		NanachiB.PlayAnim(1).Facial("Idle.Happy");

		Msg(4017008, 81); // [Nanachi] Nnaa~. This one's amazing!!

		// Settle quest: Trial Request
		Adv.QuestClear(98);

		// C004 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(NanachiB));
		Ctrl.ExecSeq(SeqIn(Player, Nanachi), SeqIn(Nanachi, Player));

		Msg(4017009); // [Nanachi] Not bad, you.

		// C005 ---------------------------------------------------------------
		Nanachi.Facial("Idle.Happy");

		Msg(4017010); // [Nanachi] With this, I can make my dinner. Want to eat together?

		// C006 ---------------------------------------------------------------
		Nanachi.Facial("Idle.Normal");

		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C007 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		Nanachi.Facial("Idle.SmugFace");

		// tap tap tapSE
		int Food = 6110; // Abyss stew
		// CookingSEof play
		PlayCookingSE(Food);
		Adv.Wait(3.f);

		// C008 ---------------------------------------------------------------
		pause(); pause(); Adv.FadeIn(1.f);

		// Food popup
		PrintLog("GetFoodPopup(Food): " + GetFoodPopup(Food));
		auto FoodPopup = Ctrl.SpawnPicture(GetFoodPopup(Food), true).In(true);
		Adv.PlayBgm(107, 1.f); // Low cooking rating

		// [Information] "{ITEM}is ready!
		auto MsgInfo = MIADatabase::GetEventMessage(9001032);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, Food);
		Adv.Msg(9001032, MsgInfo, LogParam: Food);

		// Recover health with cooking
		RecoveryHealth(Food);

		Adv.PlayBgm(30);	// Daily Life 3

		Msg(4017011); // [Nanachi] ...All right. Here, it's done.

		// C009 ---------------------------------------------------------------
		Nanachi.PlayAnim(7).Facial("Idle.Happy");

		Msg(4017012); // [Nanachi] This is my special Abyss stew. Don't hold back, eat up.

		FoodPopup.Out();

		// C010 ---------------------------------------------------------------
		// Protagonist, surprised
		Adv.MsgClose();
		Player.PlayAnim(6,0.3f).Facial("Idle.Surprise_One").Facial("Idle.Normal");
		Adv.Wait(0.5f);
		Player.PlayAnim(0,0.5f);


		// C011 ---------------------------------------------------------------
		Nanachi.PlayAnim(0).Facial("Idle.Normal");

		Msg(4017013); // [Nanachi] Well, don't worry about how it looks.

		// C012 ---------------------------------------------------------------
		// Protagonist eats
		Adv.MsgClose();
		Player.PlayAnim(22).Facial("Idle.Eat");
		Adv.Wait(2.f);

		// C013 ---------------------------------------------------------------
		// Pained expression
		Player.Facial("Idle.Eat_Yuck");
		Adv.Wait(1.f);

		// C014 ---------------------------------------------------------------
		Nanachi.Facial("Idle.Surprise_One");

		Msg(4017014); // [Nanachi] ...Huh!?\nWhat's with that face?

		// C015 ---------------------------------------------------------------
		Player.PlayAnim(0).Facial("Idle.Painful");
		Nanachi.Facial("Idle.Sad");

		Msg(4017015); // [Nanachi] Y-You... Was it that bad?

		// C016 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Sad").WaitAnime();

		// C017 ---------------------------------------------------------------
		Player.Facial("Idle.Amazed");
		Nanachi.Facial("Idle.Sad");

		Msg(4017016); // [Nanachi] What...! Don't look at me like that...

		// Here,
		// Previous event <<MIA_4_016_10" "The protagonist collapses near death" of
		// Insert additional lines according to the cooking rating.

		// Note: The following process branches by condition and displays only one.

		// (1) The selected Cooking or Recipe gets a high rating
		// If it is judged
		// Note: In this case, no dialogue is added.

		// (2) If the selected Cooking or Recipe is judged a medium rating
		// (3) If the selected dish or recipe is judged irredeemable
		if(!GetEvFlag(EEventFlag::CHR_401610_DELICIOUS))
		{
			// C018 -----------------------------------------------------------
			Player.Facial("Idle.Normal");

			// *** Insert the following dialogue in addition.
			Msg(4017017); // [Nanachi] I-I’m... You know...

			// C019 -----------------------------------------------------------
			Nanachi.PlayAnim(3).Facial("Idle.Sad_Close").NoLook();

			Msg(4017018); // [Nanachi] I've never eaten anything like good cooking...
		}
		// In any of the above cases (1), (2), or (3), join here.

		// C020 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.PlayAnim(22).Facial("Idle.Eat_Yuck");
		Adv.Wait(2.f);

		Nanachi.PlayAnim(3).Facial("Idle.Sad").LookAt(Player);

		Msg(4017019); // [Nanachi] Nnaaa... If you don't like it, don't eat it...

		// C021 ---------------------------------------------------------------
		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In();

		Msg(4017020); // [Information] Nanachi's home cooking was irredeemably awful...

		// Unlock recipe: Abyss stew
		FlagManReleaseRecipe(Food);

		// [Information] "{ITEM}"'s recipe obtained!
		MsgInfo = MIADatabase::GetEventMessage(9001033);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, Food);
		Adv.Msg(9001033, MsgInfo, LogParam: Food);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Delete the items given to Nanachi, and
		// Add the recipe (or dish?) for Nanachi's Abyss stew.
		SetEvVal(EEventValue::CHR_NANACHI_REQUEST, 2);

		SetEvVal(EEventValue::EVENT_COUNT_NANACHI, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_4_017_30Randomly occurring Nanachi errand
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//			:MIA_4_017_20"Give cooking ingredients to Nanachi" already cleared
	//	[Location]: Abyss 4th Layer, Nanachi's Hideout (Nanachi House)
	//	[Time]: Not specified (anytime OK)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you talk to Nanachi on this map.
	//
	//	* For this event, each time the gameplay conditions are met,
	//	 It is assumed to occur many times in a random (?) way. In any situation,
	//	 The quest structure has been established so the same event can be reused.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Nanachi conversation
	//-------------------------------------------------------------------------
	void Chr401730_TalkNanachi()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player  = Ctrl.SpawnPlayer(true, -1.f);
		auto Nanachi = Ctrl.SpawnActor(80, "0080Nanachi", true, 1.f);
		Nanachi.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Nanachi);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Nanachi, true);
		Nanachi.LookAt(Player);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(4017021); // [Nanachi] Nnaa~, it's you. There's a little favor I want to ask.

		// C003 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C004 ---------------------------------------------------------------
		Msg(4017022); // [Nanachi] That helps. Then go get this for me.

		// C005 ---------------------------------------------------------------
		// Here, insert and display the graphic of the item Nanachi requested.

		// Accept quest: Request from Nanachi
		Adv.QuestOrders(Chr4017_GetQuestNo());

		// C006 ---------------------------------------------------------------
		Nanachi.PlayAnim(7);

		Msg(4017023); // [Nanachi] Chop chop.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_NANACHI_REQUEST, 3);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_4_017_40Clear the randomly occurring Nanachi errand
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//
	//	[Location]: Abyss 4th Layer, Nanachi's Hideout (Nanachi House)
	//	[Time]: Not specified (anytime OK)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: While in the state of having the item requested by Nanachi,
	//	 If you talk to Nanachi on this map, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Nanachi conversation
	//-------------------------------------------------------------------------
	void Chr401740_TalkNanachi()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player  = Ctrl.SpawnPlayer(true, -1.f);
		auto Nanachi = Ctrl.SpawnActor(80, "0080Nanachi", true, 1.f);
		Nanachi.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Nanachi);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Nanachi, true);
		Nanachi.LookAt(Player);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		// C002 ---------------------------------------------------------------
		Nanachi.Facial("Idle.Happy");

		Msg(4017024); // [Nanachi] Yeah, that's it. Thanks.

		// C003 ---------------------------------------------------------------
		Nanachi.PlayAnim(7).Facial("Idle.SmugFace");

		Msg(4017025); // [Nanachi] Well then, I'll give you this as a little reward, so take it.

		// Settle quest: Request from Nanachi
		Adv.QuestClear(Chr4017_GetQuestNo());

		// C004 ---------------------------------------------------------------
		Nanachi.Facial("Idle.Normal");

		Msg(4017026); // [Nanachi] Well then, if something comes up again, I'm counting on you.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Request from Nanachi cleared
		EvCleared(EEventValue::CHR_NANACHI_REQUEST);
		IncEvVal(EEventValue::CHR_NANACHI_QUEST_NO);
		// Make "A meal for Nanachi" acceptable
		SetEvVal(EEventValue::CHR_NANACHI_COOKING, 0);
		SetEvVal(EEventValue::EVENT_COUNT_NANACHI, 1);

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_018 Character Quest arc: A Meal for Nanachi
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_018_10Have Nanachi eat the meal
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 4th Layer, Nanachi's Hideout (Nanachi House)
	//	[Time]: Not specified (anytime OK)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you talk to Nanachi on this map.
	//
	//	* For this event, when the conditions to offer cooking to Nanachi are met,
	//	 Assumed to always occur.
	//	-> It might be annoying if it occurs consecutively, so
	//	 Like only once a day in in-game time?
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Nanachi conversation
	//-------------------------------------------------------------------------
	void Chr401810_TalkNanachi()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Nanachi = Ctrl.SpawnActor(80, "0080Nanachi", true);
		Nanachi.PlayAnimNo = 3;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam01_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam01_C1");
//		Ctrl.CreateSwitcher(2, 18, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Nanachi);

		// C001 ---------------------------------------------------------------
		Adv.PlayBgm(28); // Daily life 1
		Ctrl.SwitchCamera(1, false);
		Nanachi.Facial("Idle.Sad");
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(4018001); // [Nanachi] Nnaah, I'm hungry. You got anything to eat?

		// *** Here, transition to the item list screen.
		// Select Cooking or Recipe under player control.
		int ItemID = Adv.SelectPresent(EItemKind::IK_Cuisine, 1);
		FMIACookingRecipeInfo RecipeInfo;
		TArray<int> Items;

		// Note: The following process branches by condition and displays only one.

		// (1) If the UI is ended without selecting Cooking or Recipe
		// (UI canceled, or the item does not exist)
		// -> Did not offer cooking to Nanachi (does not clear)
		if(ItemID <= 0 || !GetRecipeInfo(ItemID, RecipeInfo))
		{
			// C003 -----------------------------------------------------------
			Msg(4018002); // [Nanachi] Nnaaa.
			Msg(4018003); // [Nanachi] What, you don't have any? Ah, I'm hungry.

			// In this case, this does not count as clearing the event.
			// If the trigger condition is met, talking to Nanachi again
			// Displayed from the start of this event.
		}
		else
		{
			FMIAEventMessage Evaluate;
			Evaluate.CharaID = 80;
			Evaluate.Message = RecipeInfo.NanachiEvaluateText;
			Evaluate.Voice   = RecipeInfo.NanachiEvaluateVoice;

			// (2) The selected Cooking or Recipe gets a high rating
			// If it is judged
			if(RecipeInfo.NanachiEvaluation == 2)
			{
				MIAStatus::PlayerDecItem(ItemID, 1, true);

				Items.Add(4609); // Tokajishi Charm (Special)
				Items.Add(4723); // Ferrous Sphere
				Items.Add(4729); // Shatter Pot
				Items.Add(4730); // Tangled Fluid
				Items.Add(4722); // Ugly spinner
				Items.Add(4724); // Maze Twine
				Items.Add(4727); // Double-Bell Ball
				Items.Add(4728); // Spiraling Heat Stone

				// C006 -------------------------------------------------------
				// Blackout showing the passage of time.
				Ctrl.BindSwitcher(2, Nanachi);
				Ctrl.SwitchCamera(2, false, 0.8f);

				// C007 -------------------------------------------------------
				Nanachi.PlayAnim(22).Facial("Idle.Eat");
				Adv.Wait(0.5f);
				Adv.PlaySe(EEventSE::Meals);
				Adv.Wait(2.f);

				Nanachi.PlayAnim(25).Facial("Idle.Yummy");
//				Adv.PlayBgm(109, 1.f); // High cooking rating

				Adv.Msg(9001028, Evaluate, false, false, LogParam: ItemID); // Nanachi evaluation message

				Msg_(4018004); // [Nanachi] Nnaaa...

				// Nanachi acting as if eating

				// C008 -------------------------------------------------------
				Msg_(4018005); // [Nanachi] Nnaaa...

				// With this, this counts as clearing the event for now.
//				EvCleared(EEventValue::CHR_NANACHI_COOKING);

				// No.11 Nnaaa... [Got a high cooking rating from Nanachi]
				ULibUtilities::UnlockAchievement(11);
			}
			// (3) The selected Cooking or Recipe gets a medium rating
			// If it is judged
			else if(RecipeInfo.NanachiEvaluation == 1)
			{
				MIAStatus::PlayerDecItem(ItemID, 1, true);

				Items.Add(4303); // Orb Piercer Antidote
				Items.Add(4607); // Tokajishi Charm
				Items.Add(4716); // Horizontal Layer Board
				Items.Add(4718); // Fox Bone
				Items.Add(4719); // Offering
				Items.Add(4726); // Pulled Teeth
				Items.Add(4717); // Vertical Layer Board
				Items.Add(4720); // Mushroom Ball
				Items.Add(4721); // Stress Ball
				Items.Add(4725); // Ivy Badge

				// C010 -------------------------------------------------------
				// Blackout showing the passage of time.
				Ctrl.BindSwitcher(2, Nanachi);
				Ctrl.SwitchCamera(2, false, 0.8f);

				// C011 -------------------------------------------------------
				Nanachi.PlayAnim(22).Facial("Idle.Eat");
				Adv.Wait(0.5f);
				Adv.PlaySe(EEventSE::Meals);
				Adv.Wait(2.f);

				Nanachi.PlayAnim(24);
//				Adv.PlayBgm(108, 1.f); // Cooking rating: average

				Adv.Msg(9001028, Evaluate, LogParam: ItemID); // Nanachi evaluation message

				Nanachi.Facial("Idle.Amazed");

				Msg(4018006); // [Nanachi] Not bad, but it's no different from my cooking.

				// With this, this counts as clearing the event for now.
//				EvCleared(EEventValue::CHR_NANACHI_COOKING);
			}
			// (4) The selected cooking or recipe is judged Irredeemable
			// If it is judged
			// -> Nanachi does not eat the cooking (does not clear)
			else
			{
				// C013 -------------------------------------------------------
				// Blackout showing the passage of time.
				Ctrl.BindSwitcher(2, Nanachi);
				Ctrl.SwitchCamera(2, false, 0.8f);

				// C014 -------------------------------------------------------
				Nanachi.PlayAnim(23).Facial("Idle.Yuck");
				Adv.Wait(1.f);
//				Adv.PlayBgm(107, 1.f); // Low cooking rating

// No evaluation message when the rating is low(MIA_401810_A meal for Nanachi.xlsx)
//				Adv.Msg(9001028, Evaluate, LogParam: ItemID); // Nanachi evaluation message

				Msg_(4018007);// [Nanachi] ......

				// C015 -------------------------------------------------------
				Nanachi.PlayAnim(2);

				Msg(4018008); // [Nanachi] I can't eat this...

				// C016 -------------------------------------------------------
				Nanachi.Facial("Idle.Amazed");

				Msg(4018009); // [Nanachi] It smells even worse than my cooking.

				// C017 -------------------------------------------------------
				Nanachi.Facial("Idle.Angry");

				Msg(4018010); // [Nanachi] Sorry, but... I'll have to pass on this one.

				// C018 -------------------------------------------------------
				Nanachi.PlayAnim(3);

				Msg(4018011); // [Nanachi] Nnaaa, I’m hungry.

				// In this case, this does not count as clearing the event.
				// If the trigger condition is met, talking to Nanachi again
				// Displayed from the start of this event.
			}
		}

		// reward
		if(Items.Num() >= 1) GetRewardItem(Ctrl, Items);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		if(GetEvVal(EEventValue::CHR_NANACHI_QUEST_NO) < 10)
		{
			// "A Meal for Nanachi" cleared
			EvCleared(EEventValue::CHR_NANACHI_COOKING);
			// Make Request from Nanachi acceptable
			SetEvVal(EEventValue::CHR_NANACHI_REQUEST, 2);
		}
		SetEvVal(EEventValue::EVENT_COUNT_NANACHI, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	Generic conversation
//*****************************************************************************
	//-------------------------------------------------------------------------
	//	Generic conversation event
	//-------------------------------------------------------------------------
	bool Common_TalkEvent(const int id)
	{
		// Nanachi
		     if(id == 80) OnExecEvent(n"Common_TalkNanachi");
		// Mitty
		else if(id == 90) OnExecEvent(n"Common_TalkMitty");
		else return false;

		return true;
	}
	//-------------------------------------------------------------------------
	//	Nanachi conversation
	//-------------------------------------------------------------------------
	void Common_TalkNanachi()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Nanachi = Ctrl.SpawnActor(80, "0080Nanachi");
		Nanachi.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam01_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Nanachi);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(4016074); // [Nanachi] If you don't tell anyone about us, you can come here.
		Msg(4016075); // [Nanachi] If you can, feed me some good food or something.

		Adv.OnEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Mitty conversation
	//-------------------------------------------------------------------------
	void Common_TalkMitty()
	{
		auto Ctrl = Adv.OnBeginEvent();

		TalkMitty.bSkipHide = true;

		// Create switcher
		Ctrl.CreateSwitcher(1, 69, n"EvCam02_C1");

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg_(4016076); // [Mitty] Nnaaa.

		Adv.OnEndEvent();
	}

}; // class DeepEvent31
