//*****************************************************************************
//	Map35 4th Layer / Glowing Crystal Valley
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent35 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// While quest Monstrous Rainbow Bird is accepted
		if(!Adv.IsClearedQuest(187) && (EnemyID == 1290))
		{
			Adv.SetQuestValue(187, 0);
			if(Adv.GI.GetOrderQuestWork(187, 0) == 1)
			{
				Adv.QuestAchieved(187);
			}
		}
	}

}; // class DeepEvent35
