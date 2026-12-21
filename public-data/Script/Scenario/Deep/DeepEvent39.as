//*****************************************************************************
//	Map39 5th Layer / Sea of Corpses1
//
//	MIA_2_008 "DeepArc Best Friend 7
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent39 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// MIA_4_039To Ozen in progress
		if(Chr4039_IsActive(1, 40) && GetEvVal(EEventValue::EVENT_SUPPORTER_1) == 3)
		{
			// Remove Jiruo from supporters
			Adv.DelEventSupporter();
		}

		// Update event state
		UpdateEvent();

		return false;
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// MIA_2_008_30Reunion with best friend Tiare
		if(GetEventNo() == 200830) EnableCollisionFromFindTag(n"EvOverlap_D200830", true, EMIACautionEnum::Main);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_2_008_30Reunion with best friend Tiare
		if(EvNo == 200830 && CallEvNo == 200830)
		{
			OnExecEvent(n"Deep200830_TalkTiare");
		}

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
//*****************************************************************************
//	MIA_2_008 "DeepArc Best Friend 7
//*****************************************************************************
	//*************************************************************************
	//	Scenario control: traces of Tiare vomiting blood
	//
	//	When the conditions are met for the next event, Reunion with best friend Tiare, to occur,
	//	It would be good if dotted bloodstains are drawn on the ground up to where Tiare stands.
	//	Traces left by Tiare after vomiting blood from illness.
	//*************************************************************************
	//*************************************************************************
	//	MIA_2_008_30Reunion with best friend Tiare
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//			: If the following conditions are met, do not trigger the event.
	//			:MIA_4_001_10While playing a Riko-related event from Encounter with the Girl Who Got an Upset Stomach
	//			:OR
	//			:MIA_4_011_10While playing a Reg-related event from Encounter with the Cloaked Boy
	//	[Location]: Abyss 5th Layer, somewhere (first half of the 5th Layer)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when the PC arrives at the destination
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Tiare conversation
	//-------------------------------------------------------------------------
	void Deep200830_TalkTiare()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Tiare  = Ctrl.SpawnActor(383, "0383Tiare", true, 1.f);
		auto TiareB = Ctrl.SpawnActor(380, "0380Tiare");
		auto TiareC = Ctrl.SpawnActor(384, "0383Tiare", true, 0.f);
		Tiare.PlayAnimNo = 0;
		TiareB.PlayAnimNo = 2;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_D200830_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvPos99");
		Ctrl.CreateSwitcher(3, 68, n"EvCam_D200830_C2");				//Camera showing the 5th Layer scenery
		Ctrl.CreateSwitcher(4, 67, n"EvCam_D200830_C2");				//Camera showing Tiare's arrival

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Tiare);
		Ctrl.BindSwitcher(2, TiareB);
		Ctrl.BindSwitcher(4, TiareC);

		// C000 ---------------------------------------------------------------Add a view of the 5th Layer scenery and Tiare
		Ctrl.SwitchCamera(3, false);										
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(0.2f);
		Ctrl.SwitchCamera(4, false, 5.f);									//Tiare is visible
		TiareC.PlayAnim(31, 0.f, bLoop: false); // Enter walking #459
		Adv.Wait(8.f);
		Adv.BlackFadeOut(2.f);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Tiare, true);
		Tiare.LookAt(Player);
		Adv.Wait(0.5f);
		Adv.PlayBgm(43); // For field 3
		pause(); pause(); Adv.FadeIn();

		//A performance of the protagonist looking around restlessly.

		// C002 ---------------------------------------------------------------
		Msg(2008045, 383); // [???] ...You finally became a Black Whistle,\n{NAME}.

		Tiare.Facial("Idle.Happy");

		Msg(2008046, 383); // [Tiare] Congratulations. It suits you well. I'm really happy.

		Tiare.Facial("Idle.Normal");

		Msg(2008047, 383); // [Tiare] Honestly, I never thought I'd see your face again like this.
		Msg(2008048, 383); // [Tiare] I had given up, thinking there was no way I'd make it in time.

		Tiare.PlayAnim(2).Facial("Idle.Sad");

		Msg(2008049, 383); // [Tiare] If you hadn't come... my cave raiding would have ended here.

		Tiare.PlayAnim(0).Facial("Idle.Normal");

		Msg(2008050, 383); // [Tiare] To head below this 5th Layer, a White Whistle is absolutely necessary.
		Msg(2008051, 383); // [Tiare] But if you're here, I might still be able to go further.
		Msg(2008052, 383); // [Tiare] Hey, you remember, right? That promise I made with you...

		// C010 ---------------------------------------------------------------
		// Here, recreate part of a scene from a past event.
		// The image of applying a sepia-tone filter.
		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut(1.f);

		// C011 ---------------------------------------------------------------
		// MIA_2_003_80Flashback of Return to the Orphanage
		Ctrl.SwitchCamera(2, false);

		// Set to daytime
		int AbyssTime = GetAbyssTime();
		Adv.SetAbyssTimeAndReset(11, 0);

		auto Pic1069 = Ctrl.SpawnPicture(1069).Show();
		Ctrl.SetLightColorToAllActor(FLinearColor(0.9f, 0.6f, 0.3f, 1.f));
		TiareB.Facial("Idle.Angry");
		Adv.Wait(1.f);
		Adv.PlayBgm(32); // Mysterious
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(2003156); // [Tiare] Let's do our best to become White Whistles together!

		TiareB.PlayAnim(0).Facial("Idle.Happy");

		Msg(2003157); // [Tiare] Okay? This is a special promise just between the two of us, right?

		// C013 ---------------------------------------------------------------
		// Here, return from the flashback scene and display the current scene.
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);
		Ctrl.DestroyPicture(Pic1069);

		// Restore the time
		Adv.SetAbyssTimeAndReset(AbyssTime / 100, AbyssTime % 10);

		// C014 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.PlayAnim(15, 0.f).Facial("Idle.Sleep").NoLook(true);
		Tiare.PlayAnim(0).Facial("Idle.Normal");
		Adv.Wait(1.f);
		Adv.ResumeEnvSound();
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(2008053, 383); // [Tiare] Do you understand why I asked that of you?

		Player.LookAt(Tiare).PlayAnim(0).Facial("Idle.Normal");

		Msg(2008054, 383); // [Tiare] That was necessary for me, and for you too.
		Msg(2008055, 383); // [Tiare] Unlike up through Black Whistle, a White Whistle isn't something someone gives you.
		Msg(2008056, 383); // [Tiare] You still plan to become a White Whistle and aim for the bottom of the Abyss, don't you?

		// C018 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C019 ---------------------------------------------------------------
		Tiare.Facial("Idle.Happy");

		Msg(2008057, 383); // [Tiare] Good. Then it looks like I won't have to break the promise.

		Tiare.Facial("Idle.Normal");

		Msg(2008058, 383); // [Tiare] A White Whistle, you see, is something a Cave Raider can't obtain without staking everything...
		Msg(2008059, 383); // [Tiare] And it is something that cannot be obtained alone.

		Tiare.PlayAnim(4, bLoop: false);
		Adv.PlayBgm(31); // Heroic

		Msg(2008060, 383); // [Tiare] If it's the 2 of us, you and me, I'm sure we can see it through.

		Tiare.StopAnim().PlayAnim(2);

		Msg(2008061, 383); // [Tiare] But...

		Tiare.Facial("Idle.Painful");

		Msg(2008062, 383); // [Tiare] I need just a little more time. I haven't fully adjusted yet...

		Tiare.PlayAnim(0).Facial("Idle.Normal");

		Msg(2008063, 383); // [Tiare] If you want to obtain a White Whistle, I want you to come to the Front Base (Ido Front).
		Msg(2008064, 383); // [Tiare] I'll be waiting there.

		Adv.MsgClose();

		Tiare.PlayAnim(29, bLoop:false);	//Exit walking
		Adv.Wait(2.f);
		Tiare.Hide();

		// Settle quest: 5th Layer Survey
		Adv.QuestClear(51);
		// Accept quest: Aim for the Front Base
		Adv.QuestOrders(52);

		Adv.BlackFadeOut();

		// MIA_2_009_10 to
		SetEventNo(200910);

		Adv.WarpPlayer(n"EvPlayer_D200830");

		// Update event state
		UpdateEvent();

		// Player control becomes available as is.
		Adv.OnSaveAndEndEvent();
	}

}; // class DeepEvent39
