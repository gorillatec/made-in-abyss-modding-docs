//*****************************************************************************
//	Map14 2nd Layer / Inverted Arbor
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent14;
import Scenario.Deep.DeepEvent14;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent14 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 14;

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
			EventScript = HelloEvent14();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent14();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent14
