//*****************************************************************************
//	Map15 2nd Layer / Seeker Camp
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent15;
import Scenario.Deep.DeepEvent15;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent15 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 15;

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
			EventScript = HelloEvent15();

			// Keep the gondola lowered
			RemoteEvent(n"RemoteAS_Gondola_Bottom");
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent15();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent15
