//*****************************************************************************
//	Map40 5th Layer / Sea of Corpses2
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent40;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent40 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 40;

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
			EventScript = DeepEvent40();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent40
