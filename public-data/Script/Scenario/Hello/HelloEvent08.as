//*****************************************************************************
//	Map08 1st Layer / Jumping Rock
//
//	MIA_1_005 "Hello" arc: Edge of Abyss
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent08 : HelloEventBase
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
		if(EvNo == 100510 && !Adv.IsClearedQuest(4))
		{
			OnExecEvent(n"Hello100452_Quest");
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
			// Map07To the movement point!
			EnableCollisionFromFindTag(n"EvOverlap_H000007", true, EMIACautionEnum::Main);
		}
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_1_005_10Edge of the Abyss
		if(EvNo == 100510 && MapNo != 700)
		{
			InformationEvent(9001002, Overlaped); // [Information] Let's go to the ! location!
			return true;
		}

		return false;
	}
//*****************************************************************************
//	MIA_1_005_10Edge of the Abyss
//*****************************************************************************
	//-------------------------------------------------------------------------
	//	Accept quest
	//-------------------------------------------------------------------------
	void Hello100452_Quest()
	{
		auto Ctrl = Adv.OnBeginEvent(false, bSkipMute: true);
		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"SuppoterFromSt03_0_0"));
		Adv.FadeIn();

		// Settle quest: 1st Layer Journey 1
		Adv.QuestClear(4);

		// Accept quest: 1st Layer Journey 2
		Adv.QuestOrders(5);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent(false);

		// place name display
		Adv.PC.OpenMapNamePlate(Adv.PlayMapNo);
	}


}; // class HelloEvent08
