//*****************************************************************************
//	Map12 2nd Layer / Inverted Forest
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent12;
import Scenario.Deep.DeepEvent12;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent12 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 12;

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
			EventScript = HelloEvent12();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent12();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent12
