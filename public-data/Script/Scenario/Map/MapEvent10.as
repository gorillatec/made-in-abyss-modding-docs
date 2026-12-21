//*****************************************************************************
//	Map10 2nd Layer / Forest of Temptation
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent10;
import Scenario.Deep.DeepEvent10;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent10 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 10;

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
			EventScript = HelloEvent10();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent10();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent10
