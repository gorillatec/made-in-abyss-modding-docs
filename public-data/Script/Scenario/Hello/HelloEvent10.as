//*****************************************************************************
//	Map10 2nd Layer / Forest of Temptation
//
//	MIA_1_007 "Hello" arc: Incinerator
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent10 : HelloEventBase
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
		// MIA_1_007_10Arrive at the Forest of Temptation
		if(EvNo == 100710)
		{
			OnExecEvent(n"Hello100710_C004_Seq");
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

		// MIA_1_007_20Run from the Corpse-weeper!
		if(EvNo == 100720) EnableCollisionFromFindTag(n"EvOverlap_H000011", true, EMIACautionEnum::Main);
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_1_007_20Run from the Corpse-weeper!
		if(EvNo == 100720 && MapNo != 1100)
		{
			InformationEvent(9001002, Overlaped); // [Information] Let's go to the ! location!
			return true;
		}

		return false;
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_1_007_10Arrive at the Forest of Temptation
		if(EvNo == 100710) Hello100710_C010_Adv();
	}
//*****************************************************************************
//	MIA_1_007 "Hello" arc: Incinerator
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_007_10Arrive at the Forest of Temptation
	//
	//	[Location]: Abyss 2nd Layer, Forest of Temptation (near the entrance)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you arrive at the entrance of the Forest of Temptation.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C004~C009(Play sequence)
	//-------------------------------------------------------------------------
	void Hello100710_C004_Seq()
	{
		SubLevelList.Empty();
		SubLevelList.Reserve(4);

		FString BasePath = "/Game/MadeInAbyss/Maps/Sequence/10/Event/MIA_1_007_10/";
		SubLevelList.Add(BasePath + "MIA_1_007_10_WIND_MILL");
		SubLevelList.Add(BasePath + "MIA_1_007_10_FT01");
		SubLevelList.Add(BasePath + "MIA_1_007_10_FT02");
		SubLevelList.Add(BasePath + "MIA_1_007_10_FT03");

		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();
/*
		Msg(1007001); // [Riko] ...Ah, Reg! Look at that!
		Msg(1007002); // [Riko] It's a Wind-Riding Windmill!
		Msg(1007003); // [Reg] Whoa!? What, what.
		Msg(1007004); // [Riko] They say people used to catch updrafts with that. Apparently it's been around for over 4000 years.
		Msg(1007005); // [Reg] They've done well to last so long.
		Msg(1007006); // [Riko] And the fact that we've passed them means...
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1007001, 1007006);

		// Play sequence
		Adv.SequenceSetup(ESoundMode::STOP, true, -1.f);
		Adv.DirectPlaySequence("SEQ_MIA_1_007_10");

		// After sequence play Hello100710_C010_Adv to
	}
	//-------------------------------------------------------------------------
	//	C010~C028
	//-------------------------------------------------------------------------
	void Hello100710_C010_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		Adv.UnloadSubLevels(SubLevelList);

		// Character loading
		auto Riko  = Ctrl.SpawnActor( 10, "0010Riko" , true,  1.f);
		auto Reg   = Ctrl.SpawnActor( 20, "0020Reg"  , true, -1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_H100710_C1");
		Ctrl.CreateSwitcher(2, 23, n"EvCam_H100710_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);

		// C010 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.LookAt(Reg).Facial("Idle.Happy_EyeOpen");
		Reg.LookAt(Riko, true);
		Adv.Wait(0.5f);
		Adv.PlayBgm(43); // For field 3
		pause(); pause(); Adv.FadeIn();

		Msg(1007007); // [Reg] This is... the 2nd Layer...!
		Msg(1007008); // [Riko] We made it to the Forest of Temptation!

		Riko.Facial("Idle.Happy").PlayAnim(2);

		Msg(1007009); // [Riko] We did it, Reg!!!!
		Msg(1007010); // [Riko] We... made it through the leader's last lesson!!!
		Msg(1007011); // [Reg] Is that so?
		Msg(1007012); // [Riko] That's right! Leader, we did it!!!
		Msg_(1007013);// [Reg] ......
		Msg(1007014); // [Reg] ...It doesn't really feel real, but did we truly get away?

		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(1);

		Msg(1007015); // [Riko] That's right! We don't have to worry about pursuers anymore.!!
//		Msg(1007016); // [Cry] ROO! MRAAAA!
		Adv.MsgHide();

		// C019 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious
		Ctrl.SwitchCamera(2);
		Riko.Facial("Idle.Angry").PlayAnim(0).NoLook();
		Adv.Wait(1.f);

		// The text is long, so cutting it would improve the pacing, but Reg's feelings would be lost.
		Msg(1007017); // [Reg] If we've come this far, no pursuers will come.
		Msg(1007018); // [Reg] Because both going and returning become extremely difficult...


//		Msg(1007019); // [Cry] RO! MRAAAA!
		Msg(1007020); // [Reg] I’m quite sure that’s what Shiggy said.
		Msg(1007021); // [Reg] That means even the search party would be the ones being pursued...
		Msg(1007022); // [Reg] We haven't escaped at all, have we?
		Msg(1007023); // [Reg] Won't we be pursued by everything that has left the human realm...?
		Adv.MsgClose();

		Adv.StopBgm(1.5f);
		Adv.Wait(1.f);
		Adv.PlaySe(EEventSE::Nakikabane_Vox_Forest_2,0.6f);
		Adv.Wait(2.f);

		// C024 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
//		Adv.Wait(2.f);
		Riko.PlayAnim(33, 0.5f, false).WaitAnime();

		Riko.LookAt(Reg);

		Msg(1007024); // [Riko] Let's hurry, Reg. It might be calling its companions.

		Reg.Facial("Idle.Angry").PlayAnim(4, 0.2f, false);

		Msg(1007025); // [Reg] Roger.
		Msg(1007026); // [Riko] Our goal is "Seeker Camp" at the end of the 2nd Layer!

		// Settle quest: 1st Layer Journey 4
		Adv.QuestClear(7);

		// Accept quest: 2nd Layer Journey 1
		Adv.QuestOrders(8);

		Adv.BlackFadeOut();

		// MIA_1_007_20 to
		SetEventNo(100720);

		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"SuppoterFromSt09_0_0"));

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();

		// place name display
		Adv.PC.OpenMapNamePlate(Adv.PlayMapNo);
	}

}; // class HelloEvent10
