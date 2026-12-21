//*****************************************************************************
//	Map21 3rd Layer / The Great Fault
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent21;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent21 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 21;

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
			EventScript = DeepEvent21();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent21
