//*****************************************************************************
//	Map25 3rd Layer / Quadruple Pit
//
//	MIA_3_004 Side Quest arc Relic Collector: Part 4
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent25 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_3_004_10Encounter with Detchuanga in the Abyss
	private		UASPreloadActor		TalkDechu;		// Detchuanga
	private		UASPreloadActor		TalkCaveRaider;	// Hired Cave Raider
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// MIA_3_004_10Encounter with Detchuanga in the Abyss
		if(Sub3004_IsActive(0))
		{
			TalkDechu	   = Adv.PreloadTalkActor("0372Dechuanga"	   , "Ev", n"EvPos_S300410");
			TalkCaveRaider = Adv.PreloadTalkActor("0420HiredCaveRaider", "Ev", n"EvPos_S300411");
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
		// MIA_3_004_10Encounter with Detchuanga in the Abyss
		if(Sub3004_IsActive(0))
		{
			TalkDechu.Show().PlayAnim(1).Facial("Idle.Normal");
			TalkCaveRaider.Show().PlayAnim(7).Facial("Idle.Normal");
		}

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// Detchuanga ! mark settings
		if(TalkDechu != nullptr) TalkDechu.ShowCaution(EventStatus.GetCautionType(25, 370), false);

		// MIA_3_004_10Encounter with Detchuanga in the Abyss
		if(Sub3004_IsActive(0)) EnableCollisionFromFindTag(n"EvOverlap_S300410");
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		if(Sub3004_IsActive(0) && CallEvNo == 300410) OnExecEvent(n"Sub300410_TalkDechu");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
//*****************************************************************************
//	MIA_3_004 Side Quest arc Relic Collector: Part 4
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_004_10Encounter with Detchuanga in the Abyss
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//			:MIA_3_003Relic Collector: Part 3 cleared
	//	[Location]: Abyss 3rd Layer, *Undecided* (somewhere around the middle)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	* The Detchuanga graphic displayed in this event has the colors of both eyes
	//	 It is a design that matches Tiare's abnormal color.
	//
	//	Note: Show Detchuanga on this map, and when you talk to him,
	//	 This event is expected to occur.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Detchuanga conversation
	//-------------------------------------------------------------------------
	void Sub300410_TalkDechu()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Raider = Ctrl.SpawnActor(420, "0420HiredCaveRaider", true, -1.f);
		auto Dechu  = Ctrl.SpawnActor(370, "0372Dechuanga"		, true,  1.f);
		Raider.PlayAnimNo = 0;
		Dechu.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.2f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 41, n"EvCam_S300410_C1");
		Ctrl.CreateSwitcher(2, 25, n"EvCam_S300410_C2");
		Ctrl.CreateSwitcher(3, 41, n"EvCam_S300411_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Raider);
		Ctrl.BindSwitcher(1, Dechu);
		Ctrl.BindSwitcher(3, Player);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Raider.LookAtCamera(true);
		Dechu.LookAtCamera();
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Dechu.PlayAnim(1).Facial("Idle.Happy");

		Msg(3004001); // [Detchuanga] ...I'm glad. I got to see you again.

		// C002 ---------------------------------------------------------------
		Raider.Facial("Idle.Happy");
		Dechu.PlayAnim(0).Facial("Idle.Normal");

		Msg(3004002); // [Hired Cave Raider] Diving this far down at your age... you're pretty good.

		// C003 ---------------------------------------------------------------
		Raider.Facial("Idle.Normal");
		Dechu.LookAt(Raider);

		Msg(3004003); // [Detchuanga] That's right. This child is aiming to become a White Whistle.

		// C004 ---------------------------------------------------------------
		Raider.Facial("Idle.Amazed").LookAt(Dechu);

		Msg(3004004); // [Hired Cave Raider] A White Whistle? All Cave Raiders look up to them.

		// C005 ---------------------------------------------------------------
		Raider.PlayAnim(7).Facial("Idle.Normal");

		Msg(3004005); // [Hired Cave Raider] If you say I'm aiming for it too, then yes, I am aiming for it.

		// C006 ---------------------------------------------------------------
		Raider.PlayAnim(0).LookAtCamera();
		Dechu.LookAtCamera();

		Msg(3004006); // [Detchuanga] You saved my life, and I have high hopes for you.

		// C007 ---------------------------------------------------------------
		Dechu.PlayAnim(9, bLoop: false).Facial("Idle.Happy");

		Msg(3004007); // [Detchuanga] So I can be of even a little help to you, I'll give you this.

		// C008 ---------------------------------------------------------------
		//	* Here, hand over cash as aid. Since they are set as very rich,
		//	 Set it as a fairly large sum of money, within a range that does not break the game balance.
		//
		//	-> If handing over a large sum of money keeps coming up and the impact wears thin,
		//	Also consider other processes, such as giving an item. Decide by play feel.
		//
		//	Note: This event also uses a structure that gives a reward just for meeting, without doing anything.
		//	 a kind person who gives the player something each time they meet or As a generous person,
		//	 To improve the impression in the scenario.
		Adv.GI.AddMoney(10000);
		PlaySystemSe(43);
		Msg(9001018); // [Information] You got 10000 Orth from Detchuanga.

		// C009 ---------------------------------------------------------------
		Dechu.Facial("Idle.Normal");

		Msg(3004008); // [Detchuanga] I hope you will keep growing like this. Well then, I'll take my leave.

		// C010 ---------------------------------------------------------------
		Adv.MsgClose();

		Dechu.PlayAnim(22, bLoop:false);	//Exit walking
		Adv.Wait(2.f);
		Dechu.Hide();

		Adv.BlackFadeOut();

		Raider.SetPos(1.f);
		Ctrl.BindSwitcher(3, Raider);
		Ctrl.SwitchCamera(3, false);

		Raider.NoLook(true).Facial("Idle.Amazed");
		Adv.Wait(2.f);
		pause(); pause(); Adv.FadeIn();

		Msg(3004009); // [Hired Cave Raider] Seriously, what a generous guy. To a tycoon, it's probably pocket change, though.

		// C011 ---------------------------------------------------------------
		Player.LookAt(Raider);
//		Raider.LookAt(Player).Facial("Idle.Normal");
		Raider.PlayAnim(0+25).Facial("Idle.Normal"); // #1852 Hand-keyed look-at

		Msg(3004010); // [Hired Cave Raider] ...What? You're asking why I'm diving this deep?
		Msg(3004011); // [Hired Cave Raider] Can't be helped. It's the client's request.

		// C013 ---------------------------------------------------------------
		Raider.PlayAnim(7+25).Facial("Idle.Amazed"); // #1852 Hand-keyed look-at

		Msg(3004012); // [Hired Cave Raider] I did say to turn back right away if it was impossible, but...

		// C014 ---------------------------------------------------------------
		Raider.Facial("Idle.Normal");

		Msg(3004013); // [Hired Cave Raider] For now, I'm managing somehow.

		// C015 ---------------------------------------------------------------
		Raider.PlayAnim(0+25); // #1852 Hand-keyed look-at

		Msg(3004014); // [Hired Cave Raider] Sure, he doesn't have any knowledge as a Cave Raider, and he's definitely an amateur, but his movements are something else.

		// C016 ---------------------------------------------------------------
		Raider.PlayAnim(4+25, bLoop: false); // #1852 Hand-keyed look-at

		Msg(3004015); // [Hired Cave Raider] Well, I just gotta stick with it until the client's satisfied.

		// C017 ---------------------------------------------------------------
		Adv.MsgClose();

		Raider.PlayAnim(10, bLoop:false);	//Exit walking
		Adv.Wait(2.f);
		Raider.Hide();

		Adv.BlackFadeOut();

		// Delete Detchuanga and the hired Cave Raider
		Adv.DestroyPreloadActor(TalkDechu);
		Adv.DestroyPreloadActor(TalkCaveRaider);
		TalkDechu = TalkCaveRaider = nullptr;

		SetEvVal(EEventValue::SUB_RELIC_COLLECTOR_4, 1);
		EventStatus.EventCleared();

		// Update event state
		UpdateEvent();

		// After that, player control becomes possible.
		Adv.OnSaveAndEndEvent();
	}

}; // class DeepEvent25
