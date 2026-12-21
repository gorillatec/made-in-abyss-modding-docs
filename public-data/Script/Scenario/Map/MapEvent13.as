//*****************************************************************************
//	Map13 2nd Layer / Hell's Crossing
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent13;
import Scenario.Deep.DeepEvent13;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent13 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 13;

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
			EventScript = HelloEvent13();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent13();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent13
