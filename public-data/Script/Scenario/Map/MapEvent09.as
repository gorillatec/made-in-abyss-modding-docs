//*****************************************************************************
//	Map09 1st Layer / Multilayer Hill
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent09;
import Scenario.Deep.DeepEvent09;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent09 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 9;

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
			EventScript = HelloEvent09();

			// Map10Open entrance to
			RemoteEvent(n"Enemy1600_After");
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent09();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent09
