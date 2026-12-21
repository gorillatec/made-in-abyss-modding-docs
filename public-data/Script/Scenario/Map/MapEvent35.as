//*****************************************************************************
//	Map35 4th Layer / Glowing Crystal Valley
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent35;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent35 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 35;

		// Call parent function(required)
		Super::OnPostInitializeComponents();
	}
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup() override
	{
		//---------------------------------------------------------------------
		//	Setup for each event
		//---------------------------------------------------------------------
		// Deeparc
		if(!IsHelloMode())
		{
			EventScript = DeepEvent35();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent35
