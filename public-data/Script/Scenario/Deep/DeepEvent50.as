//*****************************************************************************
//	Map50 5th Layer / Altar of the Absolute Boundary
//
//	MIA_2_009 "Deep" arc: Best Friend 8
//	MIA_2_010 "Deep" Arc: Epilogue
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;

class DeepEvent50 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_2_009_10Final battle with Tiare
	private		UASPreloadActor	TalkTiare;		// Tiare
	// MIA_2_009_23It was an eyeball
	private		UASPreloadActor	TiaresEyes;		// Tiare's eyeball
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// MIA_2_009_10Final battle with Tiare
		if(EvNo == 200910)
		{
			// Tiare for event
			TalkTiare = Adv.PreloadTalkActor("0383Tiare", "EV", n"EvPos_D200910");
		}

		// MIA_2_009_23It was an eyeball
		if(Deep2009_IsActive())
		{
			// Tiare's eyeball
			TiaresEyes = Adv.PreloadTalkItem("TiaresEyes", n"EvPos_D200910");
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
		// MIA_2_009_10Final battle with Tiare
		if(Chr4025_IsActive(6) && TalkTiare != nullptr) TalkTiare.Show();
		// MIA_2_009_23It was an eyeball
		if(TiaresEyes != nullptr) TiaresEyes.Show();

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		const int EvNo = GetEventNo();

		// MIA_2_009_10Final battle with Tiare
		if(EvNo == 200910)
		{
			TalkTiare.ShowCaution(EventStatus.GetCautionType(50, 380), false);
			EnableCollisionFromFindTag(n"EvOverlap_D200910", true);
		}
		// MIA_2_010_10Epilogue
		else if(EvNo == 201010 && Adv.GI.PlayCount == 1)
		{
			EnableCollisionFromFindTag(n"EvOverlap_D201010", true, EMIACautionEnum::Main);
		}

		// MIA_2_009_23It was an eyeball
		if(Deep2009_IsActive())
		{
			EnableCollisionFromFindTag(n"EvOverlap_D200910", true, EMIACautionEnum::Main);
		}
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_2_009_10Final battle with Tiare
		if(EvNo == 200910 && CallEvNo == 200910) OnExecEvent(n"Deep200910_C001_Adv");
		// MIA_2_009_23It was an eyeball
		else if(Deep2009_IsActive() && CallEvNo == 200910) OnExecEvent(n"Deep200923_Seq");
		// MIA_2_010_10Epilogue
		else if(EvNo == 201010 && CallEvNo == 201010) OnExecEvent(n"Deep201010_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_2_009_10Final battle with Tiare
			 if(EvNo == 200910) OnExecEvent(n"Deep200910_BattleStart");
		// MIA_2_009_20After the battle with Tiare
		else if(EvNo == 200920) OnExecEvent(n"Deep200920_C009_Adv");
		else if(EvNo == 200921) OnExecEvent(n"Deep200920_FreePlay");
		// MIA_2_009_23It was an eyeball
		else if(SeqNo == 200923) OnExecEvent(n"Deep200923_FreePlay");
		// MIA_2_010_10Epilogue
		else if(SeqNo == 201010) OnExecEvent(n"Deep_Staffroll_Seq");
		// MIA_2_010_10"Staff roll"
		else if(SeqNo == 201011) OnExecEvent(n"Deep201010_End");
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// Tiare battle
		if(Tag == n"Deep2009") OnExecEvent(n"Deep200920_C001_Seq");
	}
//*****************************************************************************
//	MIA_2_009 "Deep" arc: Best Friend 8
//*****************************************************************************
	//*************************************************************************
	//	Scenario control: traces of Tiare vomiting blood
	//
	//	When the conditions are met for the next event, Final battle with Tiare, to occur,
	//	It would be good if dotted bloodstains are drawn on the ground up to where Tiare stands.
	//	Traces left by Tiare after vomiting blood from illness.
	//*************************************************************************
	//*************************************************************************
	//	MIA_2_009_10Final battle with Tiare
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//			: If the following conditions are met, do not trigger the event.
	//			:MIA_4_001_10While playing a Riko-related event from Encounter with the Girl Who Got an Upset Stomach
	//			:OR
	//			:MIA_4_011_10While playing a Reg-related event from Encounter with the Cloaked Boy
	// [Location]: Abyss 5th Layer, near the Front Base
	// [Time]: day
	// [Weather]: unspecified (sunny)
	//
	//	Note: When you talk to Tiare near the Front Base,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(ADV)
	//-------------------------------------------------------------------------
	void Deep200910_C001_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		Adv.MuteEnvSound();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Dechu = Ctrl.SpawnActor(370, "0370Dechuanga", true, 1.f);
		auto Tiare = Ctrl.SpawnActor(380, "0383Tiare", true , -1.f);
		Dechu.PlayAnimNo = 0;
		Tiare.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvPos99");
		Ctrl.CreateSwitcher(2, 10, n"EvCam_D200910_C2");
		Ctrl.CreateSwitcher(3, 10, n"EvCam_D200910_C1");
		Ctrl.CreateSwitcher(4, 57, n"EvCam_D200910_C2");
		Ctrl.CreateSwitcher(5, 58, n"EvCam_D200910_C2");

		// Bind to camera
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(1, Dechu);
		Ctrl.BindSwitcher(1, Tiare);

		// The following process occurs only from the 2nd playthrough onward.
		// Merge into the 1st playthrough(MIA_Scenario1Playthrough /2Playthrough merge plan_210726.docx)
		// OK to show Detchuanga's true identity.
		{
			// C001 -----------------------------------------------------------
			Ctrl.SwitchCamera(1, false);

			Dechu.LookAt(Tiare);
			Tiare.LookAt(Dechu);

			// Set to daytime
			int AbyssTime = GetAbyssTime();
			Adv.SetAbyssTimeAndReset(11, 0);

			// Event background: black fill
			auto Pic1012 = Ctrl.SpawnPicture(1012).Show();

			Adv.Wait(0.5f);
			Adv.PlayBgm(34); // farewell
			pause(); pause(); Adv.FadeIn(1.f);

			Msg(2009001); // [Detchuanga] ...Looking good, Tiare. That cave raiding outfit suits you well.
			Msg(2009002); // [Tiare] Thank you, Mr. Detchuanga.
			Msg(2009003); // [Detchuanga] As promised, I sent you to Belchero Orphanage as a Cave Raider.

			// C004 -----------------------------------------------------------
			Dechu.Facial("Idle.Happy");

			Msg(2009004); // [Detchuanga] Next, it's your turn to fulfill your promise to me. I hope you'll do your best.

			Dechu.Facial("Idle.Happy_EyeOpen");

			Msg(2009005); // [Tiare] I understand. Without fail, a White Whistle in these hands...

			Dechu.Facial("Idle.Happy");

			Msg(2009006); // [Detchuanga] Good, I look forward to it.

			Adv.MsgClose();
			Adv.BlackFadeOut(2.f);
			Ctrl.DestroyPicture(Pic1012);

			// Restore the time
			Adv.SetAbyssTimeAndReset(AbyssTime / 100, AbyssTime % 10);

			// C008 -----------------------------------------------------------
			// -> Tiare MIA_2_007_30In Attacked by a dangerous primeval creature
			//  Assume the one-eye bandage design, the same as when they appeared.
			Tiare.SetPos(0.f);
			Ctrl.BindSwitcher(4, Tiare);
			Ctrl.SwitchCamera(4, false);
			Tiare.PlayAnim(28).Facial("Idle.Angry").NoLook();
			Adv.Wait(1.f);
			Adv.ResumeEnvSound();
			Ctrl.BindSwitcher(5, Tiare);
			Ctrl.SwitchCamera(5, false,10.f);
			pause(); pause(); Adv.FadeIn(2.f);


			Msg(2009007); // [Tiare] Yes...
			Msg(2009008); // [Tiare] This is the White Whistle I've yearned for all my life.

			Adv.MsgClose();
			Adv.BlackFadeOut(2.f);
		}

		// C010 ---------------------------------------------------------------
		// -> Tiare MIA_2_007_30In Attacked by a dangerous primeval creature
		//  Assume the one-eye bandage design, the same as when they appeared.
		Tiare.SetPos(1.f);
		Ctrl.BindSwitcher(2, Tiare);
		Ctrl.SwitchCamera(2, false);
		Player.LookAt(Tiare, true);
		Tiare.PlayAnim(0).LookAt(Player).Facial("Idle.Normal");

		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(2009009); // [Tiare] I’ve been waiting for you.
		Msg(2009010); // [Tiare] You came to see me, so you want a White Whistle too, right?

		// C012 ---------------------------------------------------------------
		// Protagonist nods.

		// C013 ---------------------------------------------------------------
		Msg(2009011); // [Tiare] A White Whistle, you see, is made by processing a Life-Reverberating Stone (Your Worth).
		Msg(2009012); // [Tiare] Its main ingredient...

		Tiare.PlayAnim(16);

		Msg(2009013); // [Tiare] They're human, through and through.

		// C016 ---------------------------------------------------------------
		// Protagonist, surprised
		Adv.MsgClose();
		Player.PlayAnim(2).Facial("Idle.Sad");
		Adv.Wait(2.f);

		// C017 ---------------------------------------------------------------
		Tiare.PlayAnim(0);

		Msg(2009014); // [Tiare] But not just any human can be the raw material.
		Msg(2009015); // [Tiare] After becoming a White Whistle, a strong will to devote one's all to its user is required.
		Msg(2009016); // [Tiare] Otherwise, the life imprint won't match, so it's no good.

		Tiare.Facial("Idle.Angry");

		Msg(2009017); // [Tiare] Do you understand?

		Player.PlayAnim(0).Facial("Idle.Angry");
		Tiare.PlayAnim(2).Facial("Idle.Sad");

		Msg(2009018); // [Tiare] Only you or I can become one...
		Msg(2009019); // [Tiare] Right here, one of us will literally become a White Whistle.

		Tiare.PlayAnim(0);

		Msg(2009020); // [Tiare] I think the one qualified to take that White Whistle should be a stronger Cave Raider.

		Tiare.PlayAnim(2);

		Msg(2009021); // [Tiare] It will allow me to dive deeper into the Abyss...

		Adv.OnEndEvent(true, true);

		// C024~(Play sequence)
		Deep200910_C024_Seq();
	}
	//-------------------------------------------------------------------------
	//	C024~(Play sequence)
	//-------------------------------------------------------------------------
	void Deep200910_C024_Seq()
	{
/*
		// Here, have Tiare act as if removing the bandage.
		// Then, switch to Tiare's character after the bandages are gone.
		//
		// Tiare's eyes, which were originally odd-eyed, are unified to one eye's color.
		// The more abnormal color of the two.

		Msg(2009022); // [Tiare] It seems it's finally settled in. This new eye, too...
		Msg(2009023); // [Tiare] With this, I'll be able to move more. I won't lose even to you, now a Black Whistle.
		Msg(2009024); // [Tiare] ...Now then, shall we begin?
		Msg(2009025); // [Tiare] A battle between me and you, with Last Dive at stake!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2009022, 2009025);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::KEEP);
		Adv.DirectPlaySequence("SEQ_MIA_2_009_10", 200910);

		// After sequence play Deep200910_BattleStart to
	}
	//*************************************************************************
	//	Game control: confine to the battle area
	//
	//	In some way, so that one cannot leave the battle area with Tiare
	//	It needs to be sealed off.
	//*************************************************************************
	//*************************************************************************
	//	Game control: Battle with Tiare
	//
	//	The enemy is assumed to be Tiare alone. However, far more than before,
	//	Physical ability is high. Powered up by the power of 2 eyeballs (Relics).
	//*************************************************************************
	void Deep200910_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.ReplayGameBgm(11); // Tiare battle

		// Delete Tiare
		Adv.DestroyPreloadActor(TalkTiare);
		TalkTiare = nullptr;

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_D2009");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		ShowBossWall(n"BossField_D2009");
		Adv.WarpPlayer(n"EvPlayer_D200910");

		// MIA_2_009_20 to
		SetEventNo(200920);

		// Update event state
		UpdateEvent();

		// Proceed as-is into the battle with Tiare, and in battle state
		// Player control becomes possible.
		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_2_009_20After the battle with Tiare
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//			: If the following conditions are met, do not trigger the event.
	//			:MIA_4_001_10While playing a Riko-related event from Encounter with the Girl Who Got an Upset Stomach
	//			:OR
	//			:MIA_4_011_10While playing a Reg-related event from Encounter with the Cloaked Boy
	//	[Location]: Abyss 5th Layer, near the Front Base
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When the battle with Tiare ends, it fades to black directly, and
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Deep200920_C001_Seq()
	{
		if(!IsAliveAndIdle()) return;

		Adv.SequenceSetup(FadeOutSpeed: 0.25f);

		UnloadEnemiesLevel("_D2009");
/*
		Msg(2009026); // [Tiare] To think you'd surpass the power of the Relic within me...
		Msg(2009027); // [Tiare] I knew you were the one...
		Msg(2009028); // [Tiare] ...*cough*! *cough cough*!
		Msg(2009029); // [Tiare] Already... this body... somehow... made it in time...
		Msg(2009030); // [Tiare] This... I have to... take it off...
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2009026, 2009030);

		// Play sequence
		Adv.DirectPlaySequence("SEQ_MIA_2_009_20");

		// After sequence play Deep200920_C009_Adv to
	}
	//-------------------------------------------------------------------------
	//	C009~(ADV)
	//-------------------------------------------------------------------------
	void Deep200920_C009_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, 1.f);
		auto Tiare = Ctrl.SpawnActor(380, "0384Tiare");
		Tiare.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_D200910_C1");
		Ctrl.CreateSwitcher(2, 71, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(1, Tiare);

		Tiare.Human.ShowProp(0, true); // Eye bleeding display
		Tiare.Facial("Idle.Sleep").PlayAnim(21);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Adv.StopBgm();
		
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn(0.5f);

		Msg(2009031); // [Tiare] Thanks to that Relic... I made it... this far...
		Tiare.Facial("Idle.EyeOpen_Anim");
		Msg(2009032); // [Tiare] They didn't... cure... my illness, though...

//		Tiare.Facial("Idle.Happy");

		Msg(2009033); // [Tiare] And so... I became a Cave Raider... Moving freely around the Abyss...

//		Tiare.PlayAnim(19).Facial("Idle.Distress");
		Tiare.PlayAnim(19);

		Msg(2009034); // [Tiare] ...When it gets like this... *cough*! *cough cough*!

		Tiare.PlayAnim(21,0.8f);

		Msg(2009035); // [Tiare] This...would happen...
		Adv.MsgClose();

		Tiare.PlayAnim(23, 0.5f, false).WaitAnime().PlayAnim(24, 0.f);
		Adv.Wait(0.2f);
//		Adv.PlaySe(EEventSE::Down_Luggage);
		Adv.PlaySe(EEventSE::BodyFall_Light);
		Adv.Wait(0.8f);

		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut();

		// C015~(Play sequence)
		// cut

		// C018
		// The following process occurs only from the 2nd playthrough onward.
		// Merge into the 1st playthrough(MIA_Scenario1Playthrough /2Playthrough merge plan_210726.docx)
		// OK to show Detchuanga's true identity.
		{
			// C001 -----------------------------------------------------------
			Player.Hide();
			Player.PlayAnim(25, 0.f).Facial("Idle.Sad");
			Player.Human.ShowProp(0, true); //Show Your Worth
			Ctrl.SwitchCamera(2, false);
			// Event background: black fill
			auto Pic1012 = Ctrl.SpawnPicture(1012).Show();
			pause(); pause(); Adv.FadeIn();

			// Event background: caption
			auto Pic3013 = Ctrl.SpawnPicture(3013, true);

			Adv.Telop(Pic3013, 2009036); // [Tiare] ...Thank you...\n{NAME}……
			Adv.Telop(Pic3013, 2009037); // [Tiare] If it's you... you can dive...
			Adv.Telop(Pic3013, 2009038); // [Tiare] All the way... aiming for the bottom of the Abyss...
			Adv.Telop(Pic3013, 2009039); // [Tiare] Take me... with you too...
			Adv.Telop(Pic3013, 2009040); // [Tiare] As your... White Whistle...
			Adv.Telop(Pic3013, 2009041); // [Tiare] I'll offer you... everything...
			Ctrl.ExecSeq(SeqIn(Player));
			Adv.Telop(Pic3013, 2009042); // [Tiare] I can... be the melody... of your life's imprint...
			Adv.Telop(Pic3013, 2009043); // [Tiare] So let's go...together...
			Adv.MsgCloseUI();
		}

		Adv.ResumeEnvSound();
		Adv.OnEndEvent(true, true);

		// C025~(Play sequence)
		Deep200920_C025_Seq();
	}
	//-------------------------------------------------------------------------
	//	C025~(Play sequence)
	//-------------------------------------------------------------------------
	void Deep200920_C025_Seq()
	{
		// MIA_2_009_21 to
		SetEventNo(200921);
/*
		Msg(2009044); // [Tiare] ...Now, let’s go,\n{NAME}.
		Msg(2009045); // [Tiare] It's the Last Dive.
		Msg(2009046); // [Tiare] We aim for the Altar of the Absolute Boundary at the center of the Front Base (Ido Front).
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2009044, 2009046);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_2_009_22");

		// After sequence play Deep200920_FreePlay to
	}
	//-------------------------------------------------------------------------
	//	Free play after playing the sequence
	//-------------------------------------------------------------------------
	void Deep200920_FreePlay()
	{
		auto Ctrl = Adv.OnBeginEvent(false, false, true);

		// Add item: Life-Reverberating Stone
		MIAStatus::PlayerAddItem(4311, 1, true);

		// MIA_2_010_10 to
		SetEventNo(201010);

		// Update event state
		UpdateEvent();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		// Free play
		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_2_009_23It was an eyeball
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Deep200923_Seq()
	{
/*
		Msg(2009047); // [Information] The Altar of the Absolute Boundary at the center of Ido Front.
		Msg(2009048); // [Information] Head for that place\n{NAME}suddenly, their eyes were drawn to something lying at their feet.
		Msg(2009049); // [Information] It was "what used to be an eyeball," which Tiare gouged out with her own hands.
		Msg(2009050); // [Information]{NAME}felt like they had seen something like this somewhere.
		Msg(2009051); // [Information] {NAME} feels like someone is watching them.
		Msg(2009052); // [Information] The owner of the gaze... You must find out who they are.
		Msg(2009053); // [Information]{NAME}for some reason, felt that strongly.
		Msg(2009054); // [Information] There are still things to do before the Last Dive... This needs to end once and for all.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2009047, 2009054);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::KEEP);

		// Delete Tiare's eyeball
		Adv.DestroyPreloadActor(TiaresEyes);
		TiaresEyes = nullptr;

		Adv.DirectPlaySequence("SEQ_MIA_2_009_23", 200923);

		// After sequence play Deep200923_FreePlay to
	}
	//-------------------------------------------------------------------------
	//	Free play after playing the sequence
	//-------------------------------------------------------------------------
	void Deep200923_FreePlay()
	{
		auto Ctrl = Adv.OnBeginEvent(false, false, true);

		SetEvFlag(EEventFlag::DEEP_GET_TIARES_EYES);

		// Update event state
		UpdateEvent();

		// Free play
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	In the 1st playthrough, after the above battle with Tiare ends, the player
	//	Can only move to the Altar of the Absolute Boundary and play the epilogue.
	//
	//	[1After clearing a playthrough]
	//	If you go to where the hidden event occurs without heading to the Altar of the Absolute Boundary,
	//	There, the "Relic Collector" is standing, and an event occurs.
	//	MIA_3_005_50Showdown with Detchuanga
	//*************************************************************************
//*****************************************************************************
//	MIA_2_010 "Deep" Arc: Epilogue
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_010_10Epilogue
	//
	//	[Condition]: [White Whistle] or higher
	//			: If the following conditions are met, do not trigger the event.
	//			:MIA_4_001_10While playing a Riko-related event from Encounter with the Girl Who Got an Upset Stomach
	//			:OR
	//			:MIA_4_011_10While playing a Reg-related event from Encounter with the Cloaked Boy
	//	[Location]: Abyss 5th Layer, Front Base, Altar of the Absolute Boundary
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you examine the Altar of the Absolute Boundary.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Deep201010_Seq()
	{
/*
		// MIA_2_009_10Flashback of "Final battle with Tiare"
		Msg(2009018); // [Tiare] Only you or I can become one...
		Msg(2009019); // [Tiare] Right here, one of us will literally become a White Whistle.
		Msg(2009020); // [Tiare] I think the one qualified to take that White Whistle should be a stronger Cave Raider.
		Msg(2009021); // [Tiare] It will allow me to dive deeper into the Abyss...
		// MIA_2_010_10Epilogue
		Msg(2010001); // [Narration] Thus, that Cave Raider aimed for the bottom of the Abyss and undertook the Last Dive...
		Msg(2010002); // [Narration] It is also the beginning of a final journey from which there is no return.
		Msg(2010003); // [Narration] Later, that Cave Raider would come to be called thus, as a phantom White Whistle.
		Msg(2010004); // [Narration] The Sovereign of Mirages-- "the Unseen{NAME}", it is said.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2009018, 2009021);
		Adv.AddSequenceBacklogs(2010001, 2010004);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_2_010_10", 201010);

		// After this, it connects nicely into the staff roll and such,
		// "Deep Abyss" arc ends.
	}
	//-------------------------------------------------------------------------
	//	Staff roll(Play sequence)
	//-------------------------------------------------------------------------
	void Deep_Staffroll_Seq()
	{
		Adv.SequenceSetup(EnvVolume: 0.f);

		Adv.PC.bCanOpenSystemMenu = false;
		ULibShare::EnableScreenShot(false);
		ULibShare::EnableRecording(false);
		ULibShare::EnableLiveStreaming(false);

		Adv.DirectPlaySequence("SEQ_STAFFROLL_D", 201011);
	}
	//-------------------------------------------------------------------------
	//	Deep Abyss end
	//-------------------------------------------------------------------------
	void Deep201010_End()
	{
		Adv.StopBgm();

		auto Ctrl = Adv.OnBeginEvent(false, true, EnvVolume: 0.f);

		ULibShare::EnableScreenShot(true);
		ULibShare::EnableRecording(true);
		ULibShare::EnableLiveStreaming(true);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvPos99");

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		auto Pic1012 = Ctrl.SpawnPicture(1012).Show();
		pause(); pause(); Adv.FadeIn();

		// No.07 Last Dive [DEEP IN ABYSS Cleared]
		ULibUtilities::UnlockAchievement(7);

//		Msg(2010005); // [Information] Carry over the current parameters, "Deep Abyss" arc can be retried.
//		Msg(2010006); // [Information] From the main menu, "Deep Abyss" arc, please select.

		// reward
		const auto Count = Adv.GI.PlayCount;
		if(Count == 1)
		{
			// 4622: Sovereign of Annihilation Lyza's White Whistle
			MsgAndPopup(Ctrl, 4622, 2006);

			// Promote to White Whistle
			SetWhistle(EWhistleRank::WR_White);

			// No.06 White Whistle Cave Raider [Became a White Whistle]
			ULibUtilities::UnlockAchievement(6);
		}

		if(true)
		{
			Adv.ShopMsg(0, MIAUI::GetSystemText("MSG_GAME_CLEAR_00"), 0, true);
			Adv.ShopMsg(0, MIAUI::GetSystemText("MSG_GAME_CLEAR_01"), 0, true);
		}
		else
		{
			Adv.ShopMsg(0, MIAUI::GetSystemText("MSG_GAME_CLEAR_10"), 0, true);
			Adv.ShopMsg(0, MIAUI::GetSystemText("MSG_GAME_CLEAR_11"), 0, true);
		}
		Adv.MsgClose();

		// Write back status
		Adv.GI.GoToOrth();

		// Playthrough data
//		Adv.GI.OrbitingTakeOver(true);
		Adv.GI.PlayEventNo = 200101;
		Adv.GI.PlayMapNo   = 60;
		Adv.GI.PrevMapNo   =  1;
		SetEvFlag(EEventFlag::CLEAR_GAME);
		if(Adv.GI.PlayCount < 99) ++ Adv.GI.PlayCount;

		// Set progress
		if(Adv.GI.EventProgress == 0) Adv.GI.EventProgress = 1;

		// save
		Adv.SaveGame();

		// To title
		Adv.OnEndEvent(true, true);
		Gameplay::OpenLevel(ULibLevel::GetLevelNmae(0));
	}
	//*************************************************************************
	//	Reward display
	//*************************************************************************
	private void MsgAndPopup(UASEventController Ctrl, const int ItemID, const int PopupID)
	{
		auto Popup = Ctrl.SpawnPicture(PopupID, true).In();

		Adv.ShopMsg(
			0,
			Adv.GI.FTextReplaceItemName(MIAUI::GetSystemText("MSG_REWARD"), ItemID),
			0,
			true
		);
		MIAStatus::PlayerAddItem(ItemID, 1, true);

		Adv.Wait(0.25f);
		Popup.Out();
		Adv.Wait(0.25f);
	}

}; // class DeepEvent50
