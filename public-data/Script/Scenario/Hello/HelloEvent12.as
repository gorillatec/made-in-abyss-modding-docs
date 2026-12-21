//*****************************************************************************
//	Map12 2nd Layer / Inverted Forest
//
//	MIA_1_008 "Hello" Arc: The Immovable
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent12 : HelloEventBase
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
		// MIA_1_008_00Arrive at the Inverted Forest
		if(EvNo == 100800)
		{
			OnExecEvent(n"Hello100800_Seq");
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

		// MIA_1_008_10On the way through the Inverted Forest
		if(EvNo == 100810) EnableCollisionFromFindTag(n"EvOverlap_H000013", true, EMIACautionEnum::Main);
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_1_008_10On the way through the Inverted Forest
		if(EvNo == 100810 && MapNo != 1300)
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
		// MIA_1_008_00Arrive at the Inverted Forest
		if(EvNo == 100800) Hello100800_FreePlay();
	}
//*****************************************************************************
//	MIA_1_008 "Hello" Arc: The Immovable
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_008_00Arrive at the Inverted Forest
	//
	//	[Location]: Abyss 2nd Layer, Forest of Temptation (near the entrance)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you arrive at the entrance of the Forest of Temptation.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Hello100800_Seq()
	{
/*
		Msg(1006167); // [Riko] Wow!
		Msg(1008255); // [Reg] ...!
		Msg(1008135); // [Riko] Huh!?
		Msg(1006066); // [Riko] ...!?
		Msg(1008262); // [Reg] Ri...Riko!
		Msg(1008303); // [Reg] Kuh...!
		Msg(1002025); // [Riko] Aah! Aaaaaahh!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1006167, 1006167);
		Adv.AddSequenceBacklogs(1008255, 1008255);
		Adv.AddSequenceBacklogs(1008135, 1008135);
		Adv.AddSequenceBacklogs(1006066, 1006066);
		Adv.AddSequenceBacklogs(1008262, 1008262);
		Adv.AddSequenceBacklogs(1008303, 1008303);
		Adv.AddSequenceBacklogs(1002025, 1002025);

		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_1_008_00");

		// After sequence play Hello100800_FreePlay to
	}
	//-------------------------------------------------------------------------
	//	Free play after playing the sequence
	//-------------------------------------------------------------------------
	void Hello100800_FreePlay()
	{
		auto Ctrl = Adv.OnBeginEvent();
		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"SuppoterFromSt11_0_0"));
		pause(); pause(); Adv.FadeIn();

		// Settle quest: 2nd Layer Journey 2
		Adv.QuestClear(9);

		// Accept quest: 2nd Layer Journey 3
		Adv.QuestOrders(10);

		// MIA_1_008_10 to
		SetEventNo(100810);

		// Update event state
		UpdateEvent();

		// Free play
		Adv.OnSaveAndEndEvent(false);

		// place name display
		Adv.PC.OpenMapNamePlate(Adv.PlayMapNo);
	}

}; // class HelloEvent12
