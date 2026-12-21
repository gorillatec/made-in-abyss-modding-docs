//*****************************************************************************
//	Map36 4th Layer / Lower part of the spiral wind hole
//*****************************************************************************
import Scenario.Map.MapEventBase;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent36 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 36;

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

}; // class MapEvent36
