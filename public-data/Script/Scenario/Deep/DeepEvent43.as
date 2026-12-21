//*****************************************************************************
//	Map43 5th Layer / Water Crystals2
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent43 : DeepEventBase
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
		int RandomMap = GetEvVal(EEventValue::RANDOM_MAP_43);

		// If before the draw, run the draw
		if(RandomMap == 0)
		{
			RandomMap = FMath::RandRange(1, 3);
			SetEvVal(EEventValue::RANDOM_MAP_43, RandomMap);
		}

		// Sublevel loading
		SubLevelList.Empty();

		FString BaseName = "/Game/MadeInAbyss/Maps/43/";

		// ARoute
		if( RandomMap == 1 )
		{
			SubLevelList.Add(BaseName + "M43A_Area01");
			SubLevelList.Add(BaseName + "M43A_Gimmick");
			LoadEnemiesLevel("_A");
		}
		// BRoute
		else if( RandomMap == 2 )
		{
			SubLevelList.Add(BaseName + "M43B_Area01");
			SubLevelList.Add(BaseName + "M43B_Gimmick");
			LoadEnemiesLevel("_B");
		}
		// CRoute
		else if( RandomMap == 3 )
		{
			SubLevelList.Add(BaseName + "M43C_Area01");
			SubLevelList.Add(BaseName + "M43C_Frost_FT09");
			SubLevelList.Add(BaseName + "M43C_Frost_FT10");
			SubLevelList.Add(BaseName + "M43C_Gimmick");
			LoadEnemiesLevel("_C");
		}
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// Delete restore point
		int RandomMap = GetEvVal(EEventValue::RANDOM_MAP_43);
		TArray<AActor> Actors;
			 if(RandomMap == 1) DestroyActorFromFindTag(n"Root_A_Destroy");
		else if(RandomMap == 2) DestroyActorFromFindTag(n"Root_B_Destroy");
		else					DestroyActorFromFindTag(n"Root_C_Destroy");

		// Update event state
		UpdateEvent();

		return false;
	}

}; // class DeepEvent43
