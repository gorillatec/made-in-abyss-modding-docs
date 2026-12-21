//*****************************************************************************
//	Map05 1st Layer / Twin Falls
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent05;
import Scenario.Deep.DeepEvent05;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent05 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 5;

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
			EventScript = HelloEvent05();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent05();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent05
