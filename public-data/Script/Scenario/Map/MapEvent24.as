//*****************************************************************************
//	Map24 3rd Layer / Cold Heat Layer
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent24;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent24 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 24;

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
			EventScript = DeepEvent24();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent24
