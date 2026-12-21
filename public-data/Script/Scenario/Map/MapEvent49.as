//*****************************************************************************
//	Map49 5th Layer / Frontline Base interior
//
//	BP_ChangeMap49_01	Entrance
//	BP_ChangeMap49_02	Deepest part
//	BP_ChangeMap49_03	Hallway
//	BP_ChangeMap49_04	Prushka's room
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent49;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent49 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 49;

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
			EventScript = DeepEvent49();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int MapNo) override
	{
		if((MapNo / 100) == 49)
		{
			OnExecEvent(n"OnTravelEvent");
			return true;
		}

		return false;
	}
	//*************************************************************************
	//	Movement within the same map
	//*************************************************************************
	void OnTravelEvent()
	{
		int Point = TravelMapNo % 100;

		BlackFadeOut();
		WarpPlayer(FName(FString::Printf("FromSt49_%d", Point)));
		// Minimap display control
		GI.SetMiniMapUnknown(PlayerIsSafeHouse());
		FadeIn();
		bIsPlayEvent = false;
	}

}; // class MapEvent49
