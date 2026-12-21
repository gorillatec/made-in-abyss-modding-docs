//*****************************************************************************
//	Map42 5th Layer / Water Crystals1
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent42 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Random map loading
		LoadRandomMap();

		// Sublevel loading
		Adv.LoadSubLevels(SubLevelList);
	}
	//*************************************************************************
	//	Random map loading
	//*************************************************************************
	private void LoadRandomMap()
	{
		int RandomMap = GetEvVal(EEventValue::RANDOM_MAP_42);

		// If before the draw, run the draw
		if(RandomMap == 0)
		{
			RandomMap = FMath::RandRange(1, 3);
			SetEvVal(EEventValue::RANDOM_MAP_42, RandomMap);
		}

		// Sublevel loading
		SubLevelList.Empty();

		FString BaseName = "/Game/MadeInAbyss/Maps/42/";

		// ARoute
		if( RandomMap == 1 )
		{
			SubLevelList.Add(BaseName + "M42A_Area01");
			SubLevelList.Add(BaseName + "M42A_Gimmick");
			LoadEnemiesLevel("_A");
		}
		// BRoute
		else if( RandomMap == 2 )
		{
			SubLevelList.Add(BaseName + "M42B_Area01");
			SubLevelList.Add(BaseName + "M42B_Gimmick");
			LoadEnemiesLevel("_B");
		}
		// CRoute
		else if( RandomMap == 3 )
		{
			SubLevelList.Add(BaseName + "M42C_Area01");
			SubLevelList.Add(BaseName + "M42C_Gimmick");
			LoadEnemiesLevel("_C");
		}
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// Delete restore point
		int RandomMap = GetEvVal(EEventValue::RANDOM_MAP_42);
		TArray<AActor> Actors;
			 if(RandomMap == 1) DestroyActorFromFindTag(n"Root_A_Destroy");
		else if(RandomMap == 2) DestroyActorFromFindTag(n"Root_B_Destroy");
		else					DestroyActorFromFindTag(n"Root_C_Destroy");

		// Update event state
		UpdateEvent();

		return false;
	}

}; // class DeepEvent42
