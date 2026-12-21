//*****************************************************************************
//	Map04 1st Layer / Waterfall Gondola
//
//	MIA_2_005 "Deep" arc: Best Friend 4
//	MIA_3_023 Subquest arc: Move! Gondola
//	MIA_4_040 Character Quest arc: Nat's Feelings
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent04 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_2_005_20"Discover Tiare's Red Whistle"
	private		UASPreloadActor		TracesOfTiare;	// Tiare's Red Whistle
	// MIA_3_023_20Deliver repair parts to the Big Gondola
	private		UASPreloadActor		TalkRaider;		// Craftsman-like Cave Raider(Cave raiding outfit)
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Before clearing the quest 2-person material search, forbid random silkfang placement
		if(!Adv.IsClearedQuest(39)) Adv.bStopRandomSpawn = true;

		// MIA_2_005_20"Discover Tiare's Red Whistle"
		if(EvNo == 200520)
		{
			// Tiare's Red Whistle
			TracesOfTiare = Adv.PreloadTalkItem("TracesOfTiare", n"EvPos_D200520");
		}
		// While the Search for Tiare quest is accepted, show bloodstains
		Adv.RemoteEvent(Adv.HasOrderQuest(41) ? n"ShowBlood_200520" : n"HideBlood_200520");

		// MIA_3_023_20Deliver repair parts to the Big Gondola
		if(Sub3023_IsActive(1))
		{
			// Craftsman-like Cave Raider(Cave raiding outfit)
			TalkRaider  = Adv.PreloadTalkActor("0520ProfessionCaveRaider", "EV", n"EvPos_S302320");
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
		// MIA_2_005_20"Discover Tiare's Red Whistle"
		if(TracesOfTiare != nullptr) TracesOfTiare.Show();
		// MIA_3_023_20Deliver repair parts to the Big Gondola
		if(TalkRaider != nullptr) TalkRaider.Show().PlayAnim(6, 0.f);

		Adv.StoreTalkActorShowFlag();

		// Play the windmill animation/stop
		Adv.RemoteEvent(Sub3023_IsActive(1) ? n"3_023_Enable" : n"3_023_Disable");
		// Big Gondola out of order?
		EnableCollisionFromFindTag(n"Travel0700", !Sub3023_IsActive(1), bSetHidden:true);

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		const int EvNo = GetEventNo();

		// Craftsman-like Cave Raider's exclamation mark settings
		if(TalkRaider != nullptr) TalkRaider.ShowCaution(EventStatus.GetCautionType(4, 520), false);

		// MIA_2_005_20"Discover Tiare's Red Whistle"
		if(EvNo == 200520) EnableCollisionFromFindTag(n"EvOverlap_D200520", true, EMIACautionEnum::Main);

		// MIA_3_023_20Deliver repair parts to the Big Gondola
		if(Sub3023_IsActive(1)) EnableCollisionFromFindTag(n"EvOverlap_S302320");

		// MIA_4_040_20Arrive at the 1st checkpoint
		if(Chr4040_IsActive(1)) EnableCollisionFromFindTag(n"EvOverlap_C404020", true, EMIACautionEnum::Main);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_2_005_20"Discover Tiare's Red Whistle"
			 if(GetEventNo() == 200520 && CallEvNo == 200520) OnExecEvent(n"Deep200520_Adv");
		// MIA_3_023_20Deliver repair parts to the Big Gondola
		else if(CallEvNo == 302320 && Sub3023_IsActive(1)) OnExecEvent(n"Sub302320_TalkRaider");
		// MIA_4_040_20Arrive at the 1st checkpoint
		else if(CallEvNo == 404020 && Chr4040_IsActive(1)) OnExecEvent(n"Chr404020_Adv");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
//*****************************************************************************
//	MIA_2_005 "Deep" arc: Best Friend 4
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_005_20"Discover Tiare's Red Whistle"
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer, somewhere (not a very deep place)
	//	[Time]: Evening (not a requirement, but the intended image)
	//	[Weather]: unspecified (sunny) <- fog or the like might suit the atmosphere better
	//
	//	Note: This event occurs when you find the Red Whistle lying on the map.
	//	* If possible, "blood" traces on the floor of this event's location
	//	 want to place it. The setting is that Tiare vomited blood.
	//*************************************************************************
	void Deep200520_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo"    , true ,  1.f);
		auto Nat    = Ctrl.SpawnActor(160, "0160Nat"      , true ,  0.f);
		auto Shiggy = Ctrl.SpawnActor(150, "0150Shiggy"   , true ,  0.f);
		auto Doroth = Ctrl.SpawnActor(390, "0391Dorothea" , true ,  0.f);
		auto Tiare  = Ctrl.SpawnActor(380, "0383Tiare"    , false, -1.f);
		Doroth.PlayAnimNo = 3;
		Tiare.PlayAnimNo = 2;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam_D200520_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam_D200520_C1");
		Ctrl.CreateSwitcher(3, 10, n"EvCam_D200520_C1");
		Ctrl.CreateSwitcher(4, 11, n"EvCam_D200520_C2");
		Ctrl.CreateSwitcher(5, 10, n"EvCam_D200520_C3");
		Ctrl.CreateSwitcher(6, 10, n"EvCam_D200520_C4");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(2, Shiggy);
		Ctrl.BindSwitcher(3, Nat);
		Ctrl.BindSwitcher(5, Doroth);
		Ctrl.BindSwitcher(6, Tiare);

		// C003 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(41); // for field 1
		Jiruo.Hide();
		Adv.DestroyPreloadActor(TracesOfTiare);
		TracesOfTiare = nullptr;
		pause(); pause(); Adv.FadeIn();


		// Display the Red Whistle graphic as a cut-in
		// Event background: Red Whistle
		auto Pic2019 = Ctrl.SpawnPicture(2019, true).In();
		// Tiare's Red Whistle
		MIAStatus::PlayerAddItem(4913, 1, true);

		// C004 ---------------------------------------------------------------
		Msg(2005027); // [???] You found something?

		// C005 ---------------------------------------------------------------
		Adv.MsgClose();
		Jiruo.PlayAnim(10, 0.f, bLoop: false).NoLook(); // Enter walking #436
		Adv.Wait(0.1f); // 1Prevent a frame from being visible
//		Adv.PlaySe(EEventSE::Foot_Dirt); // Jiruo's footsteps
		Jiruo.Show();
		Jiruo.WaitAnime().PlayAnim(2, 0.f); // Returns to idle unless the blend is cut

		Jiruo.Facial("Idle.Surprise_One");

		Msg(2005028); // [Jiruo] A Red Whistle...?

		// C006 ---------------------------------------------------------------
		Pic2019.Out();

		Jiruo.Facial("Idle.Normal");
		Player.LookAt(Jiruo);

		Msg(2005029); // [Jiruo] Hmm. It seems to be Tiare's, but...

		// C007 ---------------------------------------------------------------
		Jiruo.PlayAnim(0).LookAt(Player);

		Msg(2005030); // [Jiruo] Where did you find it? Was it this place?

		// C008 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Sad").WaitAnime();

		// C009 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious
		Jiruo.PlayAnim(2).Facial("Idle.Painful").NoLook();

		Msg(2005031); // [Jiruo] Look at this ground. There's quite a blood trail. Perhaps...

		// C010 ---------------------------------------------------------------
		// Jiruo shakes his head left and right.
		Jiruo.Facial("Idle.Sad_Close").PlayAnim(5, bLoop: false).WaitAnime().PlayAnim(0).Facial("Idle.Angry");
		Player.Facial("Idle.Normal");

		Msg(2005032); // [Jiruo] We'll search this area thoroughly...!

		// C011 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C012 ---------------------------------------------------------------
		Jiruo.SetPos(0.f);
		Ctrl.BindSwitcher(4, Jiruo);
		Ctrl.SwitchCamera(2, false);
		Shiggy.Facial("Idle.Sad");
		Jiruo.PlayAnim(0, 0.f);
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn();
		Shiggy.PlayAnim(2);

		Msg(2005033); // [Shiggy] ...Leader! The northern search is finished!

		// C013 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);
		Shiggy.Facial("Idle.Painful");

		Msg(2005034); // [Jiruo] Did you find anything?

		// C014 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg(2005035); // [Shiggy] Sorry. Nothing in particular...

		// C015 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);
		Nat.Facial("Idle.Sad");

		Msg(2005036); // [Jiruo] All right.

		// C018 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);
		Nat.PlayAnim(2);
		Doroth.Facial("Idle.Sad");

		Msg(2005037); // [Nat] The search on the east side is complete!
		Msg(2005038); // [Nat] But...

		Nat.Facial("Idle.Painful");

		Msg(2005039); // [Nat] We didn't find any clues...

		// C023 ---------------------------------------------------------------
		Jiruo.SetPos(1.f);
		Ctrl.BindSwitcher(4, Player);
		Ctrl.SwitchCamera(5);
		Player.LookAt(Jiruo, true).PlayAnim(2, 0.f).Facial("Idle.Sad");

		Msg(2005040); // [Dorothea] ...The search on the south side is complete.
		Msg(2005041); // [Dorothea] Matters to report... none...

		// C027 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);
		Jiruo.LookAt(Player);

		Msg(2005042); // [Jiruo] ...Looks like the west side is done too.

		// C028 ---------------------------------------------------------------
		Jiruo.PlayAnim(7).Facial("Idle.Angry");

		Msg(2005043); // [Jiruo] How about it,{NAME}? Did you find anything?

		// C029 ---------------------------------------------------------------
		// Protagonist shakes head left and right
		Adv.MsgClose();
		Player.PlayAnim(0).PlayAnim(5, bLoop: false).WaitAnime();

		// C030 ---------------------------------------------------------------
		Jiruo.PlayAnim(0).Facial("Idle.Sad_Close");

		Msg(2005044); // [Jiruo] I see...

		// C031 ---------------------------------------------------------------
		Player.PlayAnim(14);

		Msg_(2005045);// [Jiruo] ......

		// C033 ---------------------------------------------------------------
		Jiruo.PlayAnim(4, bLoop: false).Facial("Idle.Angry").NoLook();

		Msg(2005046); // [Jiruo] ...Everyone, withdraw. The search here is over.

		// C035 ---------------------------------------------------------------
		Player.PlayAnim(0).Facial("Idle.Normal");
		Jiruo.StopAnim().Facial("Idle.Sad").LookAt(Player);

		Msg(2005047); // [Jiruo] ...Now, you withdraw too. You won't find anything else.
		Msg(2005048); // [Jiruo] I have something to tell you later. When you return to the orphanage, come to me.

		// C037 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut(1.f);

		// C038 ---------------------------------------------------------------
		// The following process occurs only from the 2nd playthrough onward.
		// Merge into the 1st playthrough(MIA_Scenario1Playthrough /2Playthrough merge plan_210726.docx)
		// Do not show Detchuanga's form; their identity must be hidden.
		{
			Ctrl.SwitchCamera(6, false);
			Adv.PlayBgm(32); // Mysterious

			Adv.Wait(2.f);
			Adv.ResumeEnvSound();
			pause(); pause(); Adv.FadeIn();

			Msg(2005049); // [Detchuanga] ...Is this all right, Tiare? Not telling your companions anything.

			// C039 -----------------------------------------------------------
			// Here, display Tiare. A pained expression.
			Tiare.Facial("Idle.Painful");
			Ctrl.ExecSeq(SeqIn(Tiare));

			// C040 -----------------------------------------------------------
			Tiare.PlayAnim(0).PlayAnim(4, bLoop: false).Facial("Idle.Painful");

			Msg(2005050); // [Tiare] ...It's fine. At this rate, we won't make it in time.

			Tiare.StopAnim().PlayAnim(2);

			Msg(2005051); // [Tiare] So please give me that. One more.
			Msg(2005052); // [Detchuanga] Of course I'll give it to you. I still have plenty of those.
			Msg(2005053); // [Detchuanga] But don't blame me no matter what happens, okay?
			Msg(2005054); // [Tiare] That's fine. I don't have much time left...

			// C045 -----------------------------------------------------------
			Tiare.PlayAnim(19);

			Msg(2005055); // [Tiare] *cough* *cough cough*
			Msg_(2005056);// [Detchuanga] ...
			Msg(2005057); // [Detchuanga] Indeed, at this rate there doesn't seem to be enough time.
			Msg(2005058); // [Detchuanga] In order to fulfill our promise.
			Msg_(2005059);// [Tiare] ...

			// C049 -----------------------------------------------------------
			Tiare.PlayAnim(0, 1.f);

			Msg(2005060); // [Tiare] Right. Let's go.

			// C050 -----------------------------------------------------------
			// Here, delete Detchuanga's character first.

			// C051 -----------------------------------------------------------
			Tiare.Facial("Idle.Sad").NoLook();

			Msg(2005061); // [Tiare] Sorry,{NAME}…….
			Msg(2005062); // [Tiare] But if it's you, surely you'll... about me...
		}

		// Quest achieved: Search for Tiare
		Adv.QuestAchieved(41);

		// Event background: black fill
		Adv.MsgClose();
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In();
		Adv.MuteEnvSound();
		Adv.Wait(2.f);

		Msg(9001027); // [Information]{NAME}returned to Belchero Orphanage.

		// MIA_2_005_30 to
		SetEventNo(200530);

		// To Belchero Orphanage
		Adv.OnChangeMap(80);
	}
//*****************************************************************************
//	MIA_3_023 Subquest arc: Move! Gondola
//*****************************************************************************
	//*************************************************************************
	//	Scenario control: stop the gondola's movement
	//
	//	If needed, stop the gondola's movement on the map at this point in the timeline.
	//*************************************************************************
	//*************************************************************************
	//	MIA_3_023_20Deliver repair parts to the Big Gondola
	//
	// [Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	// [Location]: Abyss 1st Layer, near the big gondola
	// [Time]: Evening (<- not a requirement, but for the atmosphere)
	// [Weather]: unspecified (sunny)
	//
	// Note: There is some kind of in-game destination display, and up to there
	// It is assumed this event occurs when the player moves there under player control.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Craftsman-like Cave Raider conversation
	//-------------------------------------------------------------------------
	void Sub302320_TalkRaider()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// HideInSequence Enable beforehand
		EnableCollisionFromFindTag(n"Travel0700", true, bSetHidden:true);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Raider = Ctrl.SpawnActor(520, "0520ProfessionCaveRaider", true, 1.f);
		Raider.PlayAnimNo = 3;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam_S302320_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Raider);

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.50f);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Raider.Facial("Idle.Painful");
		pause(); pause(); Adv.FadeIn();

		Msg(3023009); // [Craftsman-like Cave Raider] ...This is bad.
		Msg(3023010); // [Craftsman-like Cave Raider] Just when the repairs got this far, there aren't enough parts.

		// C003 ---------------------------------------------------------------
		Raider.PlayAnim(0);
		Ctrl.ExecSeq(SeqIn(Player, Raider), SeqLookAt(Raider, Player));

		Msg(3023011); // [Craftsman-like Cave Raider] Huh? What's your deal?

		// C004 ---------------------------------------------------------------
		auto Pic2032 = Ctrl.SpawnPicture(2032, true).In();

		Raider.Facial("Idle.Normal");

		Msg(3023012); // [Craftsman-like Cave Raider] ...What?!?\nYou brought the repair parts?
		Msg(3023013); // [Craftsman-like Cave Raider] That saves me! I thought I'd have to go all the way back up again.

		// C006 ---------------------------------------------------------------
		Pic2032.Out();

		Raider.PlayAnim(1).Facial("Idle.Happy");

		Msg(3023014); // [Craftsman-like Cave Raider] Thanks!
		Adv.MsgClose();
		Pic2032.WaitAnime();
		Ctrl.DestroyPicture(Pic2032);

		// Settle quest: Parts Delivery
		Adv.QuestClear(56);
		// Remove item: gondola parts
		MIAStatus::PlayerDecItem(4900, 1, true);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Delete the craftsman-like Cave Raider
		Adv.DestroyPreloadActor(TalkRaider);
		TalkRaider = nullptr;

		// "Move! Gondola" cleared
		EvCleared(EEventValue::SUB_MOVE_GONDOLA);
		EventStatus.EventCleared(300, true);

		// Encyclopedia Craftsman-like Cave Raider
		ReleaseCharacter(520, 0);

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	Scenario control: resume the gondola's movement
	//
	//	If it had been stopped, from this point in the timeline onward, on the map
	//	Resume the gondola's movement.
	//*************************************************************************
//*****************************************************************************
//	MIA_4_040 Character Quest arc: Nat's Feelings
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_040_20Arrive at the 1st checkpoint
	//
	//	* As an exceptional trigger condition, once Moon Whistle or above,
	//	 Set this event so it does not trigger.
	//	[Condition]: [Red Whistle] (Apprentice) -> Can dive to the 1st Layer
	//			 or
	//			 [Blue Whistle] (full-fledged) -> can dive as far as the 2nd Layer
	//	AND
	//	The following quests are cleared
	//	·DeepArc main <<MIA_2_003_80" Return to the Orphanage
	//	AND
	//	The following quests are not cleared
	//	·DeepArc main <<MIA_2_007_50" Accept the Moon Whistle promotion quest
	//
	//	[Location]: Abyss 1st Layer, *Undecided* (quite a shallow place)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 It is assumed this event occurs when the player moves there under player control.
	//*************************************************************************
	void Chr404020_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent(false);
		Adv.Widget.EventBeltIn();

		// Settle quest: Nat's Request
		Adv.QuestClear(75);

		// Character loading
		auto Nat      = Ctrl.SpawnActor(160, "0160Nat",      true,  1.f);
		auto Dorothea = Ctrl.SpawnActor(390, "0391Dorothea", true, -1.f);
		Dorothea.PlayAnimNo = 0;

		Adv.BlackFadeOut();
		Adv.Wait(1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C404020_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Nat);
		Ctrl.BindSwitcher(1, Dorothea);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Nat.LookAt(Dorothea, true);
		Dorothea.LookAt(Nat);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();
		Dorothea.PlayAnim(8);

		Adv.PlayBgm(30); // Daily Life 3
		Msg(4040022); // [Dorothea] What do you think, Nat?
		Msg(4040023); // [Nat] "How about it"? About what?
		Msg(4040024); // [Dorothea] My skills!

		Dorothea.PlayAnim(9);

		Msg(4040025); // [Dorothea] Does it seem like I have genius ability, like the legendary Senior Riko?

		// C006 ---------------------------------------------------------------
		Nat.PlayAnim(3).Facial("Idle.Amazed").NoLook();

		Msg_(4040026);// [Nat] ......

		// C007 ---------------------------------------------------------------
		Nat.Facial("Idle.Normal").LookAt(Dorothea);

		Msg(4040027); // [Nat] I don't even know where to start calling that out, though.

		// C008 ---------------------------------------------------------------
		Nat.PlayAnim(0);

		Msg(4040028); // [Nat] First off, Riko didn't have any genius ability.
		Msg(4040029); // [Nat] It was normal, normal.

		Dorothea.PlayAnim(6,0.3f).Facial("Idle.Surprise_One");

		Msg(4040030); // [Dorothea] Ehh!?
		Msg(4040031); // [Nat] And you're ordinary too, ain't you?

		// C012 ---------------------------------------------------------------
		Dorothea.PlayAnim(3).Facial("Idle.Sad_Close");

		Msg(4040032); // [Dorothea] O-Oh no...
		Msg(4040033); // [Nat] Why do you admire someone like Riko so much?

		// C014 ---------------------------------------------------------------
		Dorothea.PlayAnim(8).Facial("Idle.Happy_EyeOpen");

		Msg(4040034); // [Dorothea] Because! She's the only daughter of Sovereign of Annihilation Lyza!
		Msg(4040035); // [Dorothea] And on top of that, even though she's a Red Whistle, she set off for the bottom of the Abyss, right?

		// C016 ---------------------------------------------------------------
		Dorothea.PlayAnim(0);

		Msg(4040036); // [Nat] ...Yeah, I guess.

		// C017 ---------------------------------------------------------------
		Nat.PlayAnim(3).Facial("Idle.Painful");

		Msg(4040037); // [Nat] Come to think of it, the strength of his assumptions alone might have been genius...

		// C018 ---------------------------------------------------------------
		Dorothea.PlayAnim(7);
		Nat.PlayAnim(0).Facial("Idle.Normal");

		Msg(4040038); // [Dorothea] See, just as I thought! Senior Riko is a legendary person!

		// C019 ---------------------------------------------------------------
		Dorothea.PlayAnim(0);

		Msg(4040039); // [Nat] The way you bring up legends right away, you're just like Riko too.

		// C020 ---------------------------------------------------------------
		Dorothea.PlayAnim(8).Facial("Idle.Happy");

		Msg(4040040); // [Dorothea] Really?!?\nYay! I'm so happy!

		// C021 ---------------------------------------------------------------
		Dorothea.PlayAnim(0).Facial("Idle.Happy_EyeOpen");
		Nat.Facial("Idle.Amazed");

		Msg_(4040041);// [Nat] ......

		// C022 ---------------------------------------------------------------
		Nat.Facial("Idle.Normal");

		Msg(4040042); // [Nat] Well, let’s keep going.

		// Accept quest: 2nd checkpoint
		Adv.QuestOrders(76);

		// C023 ---------------------------------------------------------------
		Dorothea.PlayAnim(10).Facial("Idle.Happy");

		Msg(4040043); // [Dorothea] Sure thing, Nat!

		SetEvVal(EEventValue::CHR_NAT, 2);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}

}; // class DeepEvent04
