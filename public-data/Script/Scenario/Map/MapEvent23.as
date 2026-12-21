//*****************************************************************************
//	Map23 3rd Layer / Hexagonal Stone Pillar Layer
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent23;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent23 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 23;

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
			EventScript = DeepEvent23();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent23
