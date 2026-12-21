//*****************************************************************************
//	Map38 4th Layer / Deep Tree Remains
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent38;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent38 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 38;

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
			EventScript = DeepEvent38();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent38
