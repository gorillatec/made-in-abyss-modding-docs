//*****************************************************************************
//	Map29 3rd Layer / Freezing Hot Mines
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent29;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent29 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 29;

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
			EventScript = DeepEvent29();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent29
