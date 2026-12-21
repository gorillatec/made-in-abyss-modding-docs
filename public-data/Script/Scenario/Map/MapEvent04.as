//*****************************************************************************
//	Map04 1st Layer / Waterfall Gondola
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent04;
import Scenario.Deep.DeepEvent04;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent04 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 4;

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
		// Helloarc
		if(IsHelloMode())
		{
			EventScript = HelloEvent04();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent04();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent04
