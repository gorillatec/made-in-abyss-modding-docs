//*****************************************************************************
//	Map44 5th Layer / Eternal Garden
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent44 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// While quest Amaranthine-deceptor is accepted
		if(!Adv.IsClearedQuest(199) && (EnemyID == 1130))
		{
			Adv.SetQuestValue(199, 0);
			if(Adv.GI.GetOrderQuestWork(199, 0) == 10)
			{
				Adv.QuestAchieved(199);
			}
		}
	}

}; // class DeepEvent44
