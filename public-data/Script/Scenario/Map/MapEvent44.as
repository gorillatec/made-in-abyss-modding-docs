//*****************************************************************************
//	Map44 5th Layer / Eternal Garden
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent44;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent44 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 44;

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
			EventScript = DeepEvent44();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent44
