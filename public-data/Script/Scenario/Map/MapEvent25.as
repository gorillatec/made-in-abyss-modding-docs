//*****************************************************************************
//	Map25 3rd Layer / Quadruple Pit
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent25;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent25 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 25;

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
			EventScript = DeepEvent25();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent25
