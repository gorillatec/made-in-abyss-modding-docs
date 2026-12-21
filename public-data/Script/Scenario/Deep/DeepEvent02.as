//*****************************************************************************
//  Map02 1st Layer / Tree/Fossil Abode
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent02 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Tree before burning with the Incinerator
		SubLevelList.Add("/Game/MadeInAbyss/Maps/02/M02_Area02_Kasouhou");

		// Before clearing the quest 2-person material search, forbid random silkfang placement
		if(!Adv.IsClearedQuest(39)) Adv.bStopRandomSpawn = true;

		// Add enemy sublevel loading
		LoadEnemiesLevel("_HD");
		// Sublevel loading
		Adv.LoadSubLevels(SubLevelList);

		// Helloarc Crimson Splitjaw blocking the way
		Adv.RemoteEvent(n"BeniBlockOFF");
	}

}; // class DeepEvent02
