//*****************************************************************************
//	Map18 2nd Layer / Edge of the Abyss
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent18;
import Scenario.Deep.DeepEvent18;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent18 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 18;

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
			EventScript = HelloEvent18();
		}
		else
		{
			EventScript = DeepEvent18();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent18
