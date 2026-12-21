//*****************************************************************************
//	Map11 2nd Layer / Corpse-Weeper Den
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent11;
import Scenario.Deep.DeepEvent11;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent11 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 11;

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
			EventScript = HelloEvent11();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent11();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent11
