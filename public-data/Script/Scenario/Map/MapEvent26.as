//*****************************************************************************
//	Map26 3rd Layer / Glass Layer
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent26;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent26 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 26;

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
		// Deeparc
		if(!IsHelloMode())
		{
			EventScript = DeepEvent26();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent26
