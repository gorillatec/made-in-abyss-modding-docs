//*****************************************************************************
//	Map33 4th Layer / Giant Vine Bridge
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent33;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent33 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 33;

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
			EventScript = DeepEvent33();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent33
