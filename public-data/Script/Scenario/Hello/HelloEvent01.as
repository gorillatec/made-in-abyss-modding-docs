//*****************************************************************************
//	Map01 1st Layer / Abyss Gate
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent01 : HelloEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	private		TArray<int>			TutoList;
	private		UASEventPicture		Pic1082;
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Random placement prohibited
		Adv.bStopRandomSpawn = true;

		// Create tutorial list
		TutoList.Empty();
		if(EvNo < 100332)
		{
			if(!Adv.GI.IsTutorialViewed(11))
			{
				TutoList.Add(1); // Item ring
			}
		}
		else
		{
			if(!Adv.GI.IsTutorialViewed(21))
			{
				TutoList.Add(1); // save(2)
			}
		}
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// PS4can time out, so forcibly cache
		if(EvNo < 100332 && !Adv.GI.IsTutorialViewed(11))
		{
			auto PicClass = Cast<UASEventPicture>(NewObject(
				WorldContext, UASEventPicture::StaticClass()
			));
			auto Component = Cast<UCameraComponent>(
				Adv.OriginalViewTarget.GetComponentByClass(UCameraComponent::StaticClass())
			);
			Pic1082 = PicClass.Spawn(
				nullptr, Component, 300.f, 1082, true
			);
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

		// MIA_1_002_10Help Nat!
		if(EvNo == 100210)
		{
			// To the mining point!
			int MiningIndex = GetNextMining();
			for(int i = 1 ; i <= 5 ; ++ i)
			{
				EnableCollisionFromFindTag(
					FName(FString::Printf("EvOverlap_H10021%d", i)),
					MiningIndex == i - 1,
					EMIACautionEnum::Main, true, 1,
					SubIndex: i
				);
			}
			// Map04's move point!
			if(MiningIndex >= 5)
			{
				EnableCollisionFromFindTag(n"EvOverlap_H000004", true, EMIACautionEnum::Main);
			}
		}
		// MIA_1_003_32"Settle 2 quests"
		else if(EvNo == 100332)
		{
			if(Hello100332_IsActive())
			{
				// To Orth's travel point!
				EnableCollisionFromFindTag(n"EvOverlap_H000060", true, EMIACautionEnum::Main);
			}
		}

		// Tutorial
		for(const auto TutoID : TutoList)
		{
			int FlagNo = TutoID * 10 + 1;
			if(TutoID == 1 && EvNo > 100210) FlagNo = 21;
			if(Adv.IsShowedTutorial(FlagNo, false))
			{
				EnableCollisionFromFindTag(GetTutorialTag(TutoID), true, EMIACautionEnum::Main, true);
			}
		}
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// Tutorial
		if(!Adv.bPlayedTutorial)
		{
			for(const auto TutoID : TutoList)
			{
				auto ID = 800000 + TutoID;

				if(ID == CallEvNo)
				{
					if(ID == 800001)
					{
						// Item ring or save
						Adv.GI.PlayTutorial(EvNo <= 100210 ? 11 : 21, true);
					}
					break;
				}
			}
		}

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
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
			// Have not gathered 5 Relics
			if(GetNextMining() != 5)
			{
				InformationEvent(9001001, Overlaped); // [Information] Find Relics on this map!
				return true;
			}
			// Map04Tried to go elsewhere
			else if(MapNo != 400)
			{
				InformationEvent(9001002, Overlaped); // [Information] Let's go to the ! location!
				return true;
			}
		}
		// MIA_1_003_32"Settle 2 quests"
		else if(EvNo == 100332)
		{
			// Map04, Tried to go somewhere other than Orth
			if(MapNo != 400 && MapNo != 6000)
			{
				InformationEvent(9001003, Overlaped); // [Information] You cannot proceed any further yet!
				return true;
			}
		}

		return false;
	}

}; // class HelloEvent01
