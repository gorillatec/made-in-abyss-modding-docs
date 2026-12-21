//*****************************************************************************
//	Map03 1st Layer / Grand Bridge Way
//
//	MIA_1_004 "HelloArc: Departure
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent03 : HelloEventBase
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
		// MIA_1_004_51Departure
		if(EvNo == 100451)
		{
			Hello100451_Movie();
			return true;
		}
		else if(EvNo == 100452)
		{
			Hello100451_Seq();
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

		// MIA_1_005_10Edge of the Abyss
		if(EvNo == 100510)
		{
			// Map08To the movement point!
			EnableCollisionFromFindTag(n"EvOverlap_H000008", true, EMIACautionEnum::Main);
		}
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_1_005_10Edge of the Abyss
		if(EvNo == 100510 && MapNo != 800)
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
		// MIA_1_004_51Departure
			 if(SeqNo == 100451) Hello100451_Seq();
		else if(SeqNo == 100452) Hello100451_Quest();
	}
//*****************************************************************************
//	MIA_1_004 "HelloArc: Departure
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_004_51Departure
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	play opening
	//-------------------------------------------------------------------------
	void Hello100451_Movie()
	{
		Adv.SequenceSetup(ESoundMode::STOP, true, -1.f);
		Adv.DirectPlaySequence("PlayOpening", 100451);
	}
	//-------------------------------------------------------------------------
	//	C001~C006(Play sequence)
	//-------------------------------------------------------------------------
	void Hello100451_Seq()
	{
		SetEventNo(100452);

		Adv.SetAbyssTimeAndReset(6, 0);
/*
		Msg(1004269); // [Riko] Let's go, Reg!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1004269, 1004269);

		Adv.SequenceSetup(ESoundMode::STOP, true, -1.f);
		Adv.DirectPlaySequence("SEQ_MIA_1_004_51", 100452);

		// After sequence play Hello100451_Quest to
	}
	//-------------------------------------------------------------------------
	//	Accept quest
	//-------------------------------------------------------------------------
	void Hello100451_Quest()
	{
		auto Ctrl = Adv.OnBeginEvent(false, bSkipMute: true);
		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"SuppoterFromSt04_0_0"));
		Adv.FadeIn();

		// Accept quest: 1st Layer Journey 1
		Adv.QuestOrders(4);

		// MIA_1_005_10to
		SetEventNo(100510);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent(false);

		// place name display
		Adv.PC.OpenMapNamePlate(Adv.PlayMapNo);
	}

}; // class HelloEvent03
