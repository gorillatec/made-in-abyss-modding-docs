//*****************************************************************************
//	Map50 5th Layer / Altar of the Absolute Boundary
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent50;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent50 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 50;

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
			EventScript = DeepEvent50();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent50
