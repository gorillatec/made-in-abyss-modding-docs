//*****************************************************************************
//	Map48 5th Layer / Front Base
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent48;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent48 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 48;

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
			EventScript = DeepEvent48();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent48
