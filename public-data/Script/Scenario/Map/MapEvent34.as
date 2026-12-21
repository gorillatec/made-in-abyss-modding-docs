//*****************************************************************************
//	Map34 4th Layer / Floating Rocks
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent34;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent34 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 34;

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
			EventScript = DeepEvent34();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent34
