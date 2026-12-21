//*****************************************************************************
//	Map28 3rd Layer / Rock Slide Hall
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent28;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent28 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 28;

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
			EventScript = DeepEvent28();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent28
