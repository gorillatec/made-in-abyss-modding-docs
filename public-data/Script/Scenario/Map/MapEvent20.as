//*****************************************************************************
//	Map20 2nd Layer / Updraft Wasteland
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent20;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent20 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 20;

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
			EventScript = DeepEvent20();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent20
