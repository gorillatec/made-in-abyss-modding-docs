//*****************************************************************************
//	Map27 3rd Layer / Upper part of the spiral wind hole
//*****************************************************************************
import Scenario.Map.MapEventBase;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent27 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 27;

		// Call parent function(required)
		Super::OnPostInitializeComponents();
	}
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup() override
	{
		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent27
