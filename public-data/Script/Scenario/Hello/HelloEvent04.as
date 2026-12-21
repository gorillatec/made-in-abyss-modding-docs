//*****************************************************************************
//	Map04 1st Layer / Waterfall Gondola
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent04 : HelloEventBase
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

		// Hide bloodstains
		Adv.RemoteEvent(n"HideBlood_200520");
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		const int EvNo = GetEventNo();

		// MIA_1_002_10Help Nat!
		if(EvNo == 100210)
		{
			// To the mining point!
			int MiningIndex = GetNextMining();
			for(int i = 1 ; i <= 4 ; ++ i)
			{
				EnableCollisionFromFindTag(
					FName(FString::Printf("EvOverlap_H10021%d", i)),
					MiningIndex == 5 + i - 1,
					EMIACautionEnum::Main, true, 1,
					SubIndex: i
				);
			}
			// Map02's move point!
			if(MiningIndex >= 9)
			{
				EnableCollisionFromFindTag(n"EvOverlap_H000002", true, EMIACautionEnum::Main);
			}
		}
	}
	//*************************************************************************
	//	Mining event
	//*************************************************************************
	bool OnMiningEvent(const int EvNo, const int32 ItemId, const AActor Actor) override
	{
		// MIA_1_002_10Help Nat!
		if(EvNo == 100210 && ItemId == 4915)
		{
			// Mark the Sun Stone mining point as mined
			SetMined(Actor);

			// Update event state
			UpdateEvent();
		}
		return false;
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_1_002_10Help Nat!
		if(EvNo == 100210)
		{
			// Have not gathered 9 Relics
			if(GetNextMining() != 9)
			{
				InformationEvent(9001001, Overlaped); // [Information] Find Relics on this map!
				return true;
			}
			// Map02Tried to go elsewhere
			else if(MapNo != 200)
			{
				InformationEvent(9001002, Overlaped); // [Information] Let's go to the ! location!
				return true;
			}
		}
		// MIA_1_003_32"Settle 2 quests"
		else if(EvNo == 100332)
		{
			// Map01, Map02Tried to go elsewhere
			if(MapNo != 100 && MapNo != 200)
			{
				InformationEvent(9001003, Overlaped); // [Information] You cannot proceed any further yet!
				return true;
			}
		}

		return false;
	}

}; // class HelloEvent04
