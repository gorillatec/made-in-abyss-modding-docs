//*****************************************************************************
//	Map32 4th Layer / Aged beast's secret hot spring
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent32 : DeepEventBase
{
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Prohibit moving to Nanachi's Hideout
		if(!IsEvCleared(EEventValue::CHR_NANACHI))
		{
			FindTargetPoint(n"Travel3100").DestroyActor();
		}
	}

}; // class DeepEvent32
