//*****************************************************************************
//	Map07 1st Layer / Stone Ark
//
//	MIA_1_005 "Hello" arc: Edge of Abyss
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent07 : HelloEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Random placement prohibited
		Adv.bStopRandomSpawn = true;
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// MIA_1_005_10Edge of the Abyss
		if(EvNo == 100510)
		{
			Adv.SetAbyssTimeAndReset(12, 0);

			OnExecEvent(n"Hello100510_Adv");
			return true;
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
		const int EvNo = GetEventNo();

		// MIA_1_006_10Shake off the pursuers!
		if(EvNo == 100610)
		{
			// Map09To the movement point!
			EnableCollisionFromFindTag(n"EvOverlap_H000009", true, EMIACautionEnum::Main);
		}
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_1_006_10Shake off the pursuers!
		if(EvNo == 100610 && MapNo != 900)
		{
			InformationEvent(9001002, Overlaped); // [Information] Let's go to the ! location!
			return true;
		}

		return false;
	}
//*****************************************************************************
//	MIA_1_005 "Hello" arc: Edge of Abyss
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_005_10Edge of the Abyss
	//
	//	Place: Abyss 1st Layer, Edge of the Abyss
	//	[Time]: Daytime (or evening?)
	//	[Weather]: sunny
	//
	//	Note: This event occurs when you arrive at the Edge of the Abyss.
	//*************************************************************************
	void Hello100510_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent(EnvVolume: 0.075f);
		
		// Character loading
		auto Riko = Ctrl.SpawnActor( 10, "0010Riko", true,  1.f);
		auto Reg  = Ctrl.SpawnActor( 20, "0020Reg" , true, -1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 37, n"EvCam_H100510_C1");
//		Ctrl.CreateSwitcher(1, 10, n"EvCam_H100510_C1");
//!		Ctrl.CreateSwitcher(2, 04, n"EvCam_H100510_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);

		Adv.PlayBgm(14); // 1st Layer 2

		// C004 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Reg.LookAt(Riko, true);
		pause(); pause(); Adv.FadeIn();

		Msg(1005001); // [Reg] What happened, Riko.

		Reg.NoLook();
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		// C005 ---------------------------------------------------------------
		// Still picture of "Edge of the Abyss"
//!		Riko.SetAlpha(1.f, 0.f);
//!		Reg.SetAlpha(1.f, 0.f);
//!
//!		Ctrl.SwitchCamera(2, false, 2.f);

		auto Pic1042 = Ctrl.SpawnPicture(1042, true).Show();
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(0.5f);

		Msg(1005002); // [Reg] Ohh... It's much brighter than near the surface, isn't it.

		// Delete the sunset line if it does not match the graphics.
//		Msg(1005003); // [Reg] It's just like a sunset.
		Msg(1005004); // [Riko] Amazing...!

		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1042);

		// C007 ---------------------------------------------------------------
		// Show "Stone Ark" with camera work * changed to a still picture
		auto Pic1043 = Ctrl.SpawnPicture(1043, true).Show();
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(0.5f);

		Msg(1005005); // [Riko] Ah! Over there!
		Msg(1005006); // [Riko] The Stone Ark at a depth of 600 meters...
		Msg(1005007); // [Riko] It's so far above us!

		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);
		Ctrl.DestroyPicture(Pic1043);

		// C008 ---------------------------------------------------------------
//!		Riko.Show().SetAlpha(1.f).Facial("Idle.Happy_EyeOpen");
//!		Reg.Show().SetAlpha(1.f);
//!		Ctrl.SwitchCamera(1, false);

		Riko.Facial("Idle.Happy_EyeOpen");

		pause(); pause(); Adv.FadeIn();

		Msg(1005008); // [Reg] Is the surface invisible too because of the force field's distortion?
		Msg(1005009); // [Reg] Oh? That boundary is awfully bright...
		Msg(1005010); // [Reg] Is that distortion carrying the light...?

		Riko.LookAt(Reg);
		Reg.LookAt(Riko);

		Riko.Facial("Idle.Happy").PlayAnim(1);

		Msg(1005011); // [Riko] You're amazing, Reg! At this speed, we can make it.!!\nBottom of the Abyss!!!
		Msg(1005012); // [Riko] Of course, we can't let our guard down! We might reach the 2nd Layer in one go before pursuers catch us!
		Msg(1005013); // [Reg] W-Well, that's good to hear.

/* The cooking tutorial here is cut
		Msg(1005014); // [Reg] By the way, Riko...

		// Stomach growlsSE
		Adv.PlaySe(EEventSE::GrowlingStomach);	// Growl!
		Adv.Wait(1.f);
//Todo Reg blushing
		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(0);
		Reg.Facial("Idle.Sleep");

		Msg(1005015); // [Riko] ...Let's have a meal.

		Reg.Facial("Idle.Normal").PlayAnim(4, 0.1f, false);

		Msg(1005016); // [Reg] Yeah.
*/
		// Settle quest: 1st Layer Journey 2
		Adv.QuestClear(5);

		// Accept quest: 1st Layer Journey 3
		Adv.QuestOrders(6);

		Adv.BlackFadeOut();

		// MIA_1_006_10 to
		SetEventNo(100610);

		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"SuppoterFromSt08_0_0"));

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();

		// place name display
		Adv.PC.OpenMapNamePlate(Adv.PlayMapNo);
	}

}; // class HelloEvent07
