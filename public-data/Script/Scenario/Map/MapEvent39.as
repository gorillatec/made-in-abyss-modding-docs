//*****************************************************************************
//	Map39 5th Layer / Sea of Corpses1
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent39;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent39 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 39;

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
			EventScript = DeepEvent39();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent39
