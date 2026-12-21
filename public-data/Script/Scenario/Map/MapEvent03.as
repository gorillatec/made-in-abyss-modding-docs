//*****************************************************************************
//	Map03 1st Layer / Grand Bridge Way
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent03;
import Scenario.Deep.DeepEvent03;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent03 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 3;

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
			EventScript = HelloEvent03();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent03();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent03
