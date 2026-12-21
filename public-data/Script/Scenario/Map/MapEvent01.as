//*****************************************************************************
//	Map01 1st Layer / Abyss Gate
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent01;
import Scenario.Deep.DeepEvent01;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent01 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 1;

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
			EventScript = HelloEvent01();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent01();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent01
