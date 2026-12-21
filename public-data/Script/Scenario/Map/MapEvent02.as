//*****************************************************************************
//  Map02 1st Layer / Tree/Fossil Abode
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent02;
import Scenario.Deep.DeepEvent02;
//*****************************************************************************
//  event
//*****************************************************************************
class MapEvent02 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 2;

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
			EventScript = HelloEvent02();
			RemoteEvent(n"BeniBlockOFF");
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent02();
			RemoteEvent(n"BeniBlockOFF");
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}

}; // class MapEvent02
