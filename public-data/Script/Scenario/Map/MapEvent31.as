//*****************************************************************************
//	Map31 4th Layer / Nanachi's Hideout
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Deep.DeepEvent31;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent31 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 31;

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
			EventScript = DeepEvent31();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int MapNo) override
	{
		if((MapNo / 100) == 31)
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
		WarpPlayer(FName(FString::Printf("FromSt31_%d", Point)));
		// Minimap display control
		GI.SetMiniMapUnknown(PlayerIsSafeHouse());
		FadeIn();
		bIsPlayEvent = false;
	}

}; // class MapEvent31
