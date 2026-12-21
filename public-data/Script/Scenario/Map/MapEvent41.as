//*****************************************************************************
//	Map41 5th Layer / Hail Jail
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent41;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent41 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 41;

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
			EventScript = DeepEvent41();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent41
