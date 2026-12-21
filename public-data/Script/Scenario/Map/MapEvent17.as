//*****************************************************************************
//	Map17 2nd Layer / Terminal Pond
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent17;
import Scenario.Deep.DeepEvent17;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent17 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 17;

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
			EventScript = HelloEvent17();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent17();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent17
