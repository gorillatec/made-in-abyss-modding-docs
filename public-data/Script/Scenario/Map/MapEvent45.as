//*****************************************************************************
//	Map45 5th Layer / In front of the Frontline Base
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent45;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent45 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 45;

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
			EventScript = DeepEvent45();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent45
