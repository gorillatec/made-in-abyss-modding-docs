//*****************************************************************************
//	Map43 5th Layer / Water Crystals2
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent43;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent43 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 43;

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
			EventScript = DeepEvent43();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent43
