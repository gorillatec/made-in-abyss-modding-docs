//*****************************************************************************
//	Map19 2nd Layer / Heaven's Waterfall
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent19;
import Scenario.Deep.DeepEvent19;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent19 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 19;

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
			EventScript = HelloEvent19();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent19();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent19
