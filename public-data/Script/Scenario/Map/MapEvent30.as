//*****************************************************************************
//	Map30 4th Layer / Goblets of Giants
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent30;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent30 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 30;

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
			EventScript = DeepEvent30();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent30
