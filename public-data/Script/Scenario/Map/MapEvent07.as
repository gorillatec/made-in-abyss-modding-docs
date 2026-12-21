//*****************************************************************************
//	Map07 1st Layer / Stone Ark
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent07;
import Scenario.Deep.DeepEvent07;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent07 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 7;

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
			EventScript = HelloEvent07();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent07();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent07
