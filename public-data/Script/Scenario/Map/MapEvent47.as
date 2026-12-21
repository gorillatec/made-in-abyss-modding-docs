//*****************************************************************************
//	Map47 5th Layer / Sandy Ice Area2
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent47;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent47 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 47;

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
			EventScript = DeepEvent47();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent47
