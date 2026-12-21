//*****************************************************************************
//	Map13 2nd Layer / Hell's Crossing
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent13 : HelloEventBase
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
		// MIA_1_008_10On the way through the Inverted Forest
		if(EvNo == 100810 && !Adv.IsClearedQuest(10))
		{
			OnExecEvent(n"Hello100810_Quest");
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
		if(EvNo == 100810) EnableCollisionFromFindTag(n"EvOverlap_H000015", true, EMIACautionEnum::Main);
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_1_008_10On the way through the Inverted Forest
		if(EvNo == 100810 && MapNo != 1500)
		{
			InformationEvent(9001002, Overlaped); // [Information] Let's go to the ! location!
			return true;
		}

		return false;
	}
//*****************************************************************************
//	MIA_1_008 "Hello" Arc: The Immovable
//*****************************************************************************
	//-------------------------------------------------------------------------
	//	Accept quest
	//-------------------------------------------------------------------------
	void Hello100810_Quest()
	{
		auto Ctrl = Adv.OnBeginEvent(false, bSkipMute: true);
		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"SuppoterFromSt12_0_0"));
		Adv.FadeIn();

		// Settle quest: 2nd Layer Journey 3
		Adv.QuestClear(10);

		// Accept quest: 2nd Layer Journey 4
		Adv.QuestOrders(11);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent(false);

		// place name display
		Adv.PC.OpenMapNamePlate(Adv.PlayMapNo);
	}

}; // class HelloEvent13
