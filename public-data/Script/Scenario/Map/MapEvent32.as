//*****************************************************************************
//	Map32 4th Layer / Aged beast's secret hot spring
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent32;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent32 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 32;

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
			EventScript = DeepEvent32();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent32
