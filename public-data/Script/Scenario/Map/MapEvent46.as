//*****************************************************************************
//	Map46 5th Layer / Sandy Ice Area1
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent46;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent46 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 46;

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
			EventScript = DeepEvent46();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent46
