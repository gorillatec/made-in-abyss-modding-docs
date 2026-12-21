//*****************************************************************************
//	Map37 4th Layer / Unyielding Flower Garden
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent37;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent37 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 37;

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
			EventScript = DeepEvent37();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent37
