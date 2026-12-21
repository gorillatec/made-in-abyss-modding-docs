//*****************************************************************************
//	Map06 1st Layer / Wind-Waiting Windmill
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent06;
import Scenario.Deep.DeepEvent06;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent06 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 6;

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
			EventScript = HelloEvent06();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent06();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent06
