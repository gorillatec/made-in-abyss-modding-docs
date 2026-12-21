//*****************************************************************************
//	Map16 2nd Layer / Seeker Camp interior
//
//	FromSt16_1			To the guest room
//	FromSt16_2			To the food storage
//	FromSt16_3			To Ozen's private room
//	FromSt16_4			To the telescope room
//
//	TriggerGotoSt16_1	Guest room door
//	TriggerGotoSt16_2	Food storage door
//	TriggerGotoSt16_3	Ozen's private room door
//	TriggerGotoSt16_4	Telescope room door
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent16;
import Scenario.Deep.DeepEvent16;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent16 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 16;

		// Call parent function(required)
		Super::OnPostInitializeComponents();
		// PlayerStart Prevent falling to death when PlayerStart cannot be found
		GI.PrevMapNo = 15;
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
			EventScript = HelloEvent16();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent16();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int MapNo) override
	{
		OnExecEvent(n"OnTravelEvent");
		return true;
	}
	//*************************************************************************
	//	Destination selection
	//*************************************************************************
	void OnTravelEvent()
	{
		auto Ctrl = OnBeginEvent(true, true, true, true);
		// Seeker Camp exterior
		auto PicBG = Ctrl.SpawnPicture(1017, true).Show();

		TArray<int> IDs;
		TArray<EMappingEventType> Types;

		int Point = TravelMapNo % 100;
		int EvNo = GetEventNo();

		// Guest room
		IDs.Add(1601);
		Types.Add(EventScript.EventStatus.GetMappingType(16, 1));
		// Food storage
		IDs.Add(1602);
		Types.Add(EventScript.EventStatus.GetMappingType(16, 2));
		// Ozen's private room
		IDs.Add(1603);
		Types.Add(EventScript.EventStatus.GetMappingType(16, 3));
		// Telescope room
		IDs.Add(1604);
		Types.Add(EventScript.EventStatus.GetMappingType(16, 4));
		// Go outside
		if(!bMapChangeBlocked)
		{
			IDs.Add(8007);
			Types.Add(EventScript.EventStatus.GetMappingType(0, 0));
		}

		FadeIn();
		SetEvFlag(EEventFlag::IS_SELECT_DESTINATION, true);

		auto Result = SelectRoom(TravelMapNo, IDs, Types);

		SetEvFlag(EEventFlag::IS_SELECT_DESTINATION, false);
		BlackFadeOut();
		Ctrl.DestroyPicture(PicBG);

		if(IDs[Result] != 8007)
		{
			WarpPlayer(FName(FString::Printf("FromSt16_%d", IDs[Result] % 100)));
			OnEndEvent();
		}
		else
		{
			OnEndEvent(false, true);
			if(!EventScript.TravelEvent(EvNo, 1500)) OnChangeMap(15, 0);
		}
	}

}; // class MapEvent16
