//*****************************************************************************
//	Map22 3rd Layer / Captive pirate ship
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent22;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent22 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 22;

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
			EventScript = DeepEvent22();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent22
