//*****************************************************************************
//	Map08 1st Layer / Jumping Rock
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent08;
import Scenario.Deep.DeepEvent08;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent08 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 8;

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
			EventScript = HelloEvent08();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent08();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent08
