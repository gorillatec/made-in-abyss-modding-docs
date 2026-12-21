//*****************************************************************************
//	Map80 Belchero Orphanage
//
//	FromSt00_0			To the orphanage
//	FromSt00_1			To the classroom
//	FromSt00_2			To Riko's room
//	FromSt00_3			To one's own room
//	FromSt00_4			Director's office
//	FromSt00_5			Kiyui's room
//	FromSt00_6			Children's room
//
//	BP_ChangeMap_80_0	To Orth
//	BP_ChangeMap_80_1	Classroom door
//	BP_ChangeMap_80_2	Riko's room door
//	BP_ChangeMap_80_3	Own room door
//	BP_ChangeMap_80_4	Director's office
//	BP_ChangeMap_80_5	Kiyui's room
//	BP_ChangeMap_80_6	Door to enter the classroom
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent80;
import Scenario.Deep.DeepEvent80;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent80 : MapEventBase
{
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 80;

		// Call parent function(required)
		Super::OnPostInitializeComponents();

		if(GetEventNo() == 100101)
		{
			GI.CleanupSaveData();
			GI.InitializeNewGame(false);
			GI.PlayMapNo = 80;

			// Reset progress
			GI.EventProgress = 1;

			SetEventNo(100100);
		}
		else if(GetEventNo() >= 200530 && GetEventNo() < 300000)
		{
			// Tiare's whistle(second whistle)get
			SetSecondWhistle();
		}
	}
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup() override
	{
		auto EvNo = GI.PlayEventNo;
		//---------------------------------------------------------------------
		//	Setup for each event
		//---------------------------------------------------------------------
		// Helloarc
		if(IsHelloMode())
		{
			EventScript = HelloEvent80();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent80();
		}

		DestroyActorFromFindTag(!IsHelloMode() ? n"Travel0003" : n"Travel0004");

		// Call parent function(required)
		Super::OnLevelSetup();
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int MapNo) override
	{
		// Item box
		if(MapNo == 1)
		{
			OnExecEvent(n"OpenItemBox");
			return true;
		}
		// Change appearance
		else if(MapNo == 2)
		{
			OnExecEvent(n"OpenAppearanceMenu");
			return true;
		}
		// save
		else if(MapNo == 3 || MapNo == 4)
		{
			OnExecEvent(n"OpenSaveMenu");
			return true;
		}
		// To Orth
		else if(MapNo == 6000)
		{
			return false;
		}

		OnExecEvent(n"OnTravelEvent");
		return true;
	}
	//*************************************************************************
	//	Item box
	//*************************************************************************
	void OpenItemBox()
	{
		OpenMenu("ItemBoxMenu", false);
		GimmickReOverlaped(n"Travel0001");

		// Update event state(For Shiggy and Kiyui events)
		EventScript.UpdateEvent();
	}
	//*************************************************************************
	//	Change appearance
	//*************************************************************************
	void OpenAppearanceMenu()
	{
		OpenMenu("AppearanceMenu", true);
		RemoteEvent(n"ResetCostume");
		GimmickReOverlaped(n"Travel0002");
	}
	//*************************************************************************
	//	save
	//*************************************************************************
	void OpenSaveMenu()
	{
		OpenMenu("SavePoint", false);
		GimmickReOverlaped(IsHelloMode() ? n"Travel0003" : n"Travel0004");
	}
	//*************************************************************************
	//	Destination selection
	//*************************************************************************
	void OnTravelEvent()
	{
		bool bOldCanOpenSystemMenu = PC.bCanOpenSystemMenu;
		PC.bCanOpenSystemMenu = false;

		auto Ctrl = OnBeginEvent(false, true, true, true);

		// MIA_1_002_10Help Nat!
		if(GetEventNo() == 100210 && IsShowedTutorial(431, false))
		{
			FadeIn();
			PC.bCanOpenSystemMenu = bOldCanOpenSystemMenu;
			OnDrawTutorial(431, true); // Tutorial: Save in your room
			PC.bCanOpenSystemMenu = false;
		}
		else BlackFadeOut();

		// Orphanage exterior
		auto PicBG = Ctrl.SpawnPicture(1009, true).Show();

		TArray<int> IDs;
		TArray<EMappingEventType> Types;

		int Point = TravelMapNo % 100;
		int EvNo = GetEventNo();

		// Protagonist's room
		if(!IsHelloMode())
		{
			IDs.Add(8003);
			Types.Add(EventScript.EventStatus.GetMappingType(80, 3));

			// To casual clothes
			auto Player = GetPlayer();
			if(!Player.IsWearingRoomwear()) Player.ChangeClothes(true);
		}
		// Belchero Orphanage classroom
		IDs.Add(8001);
		Types.Add(EventScript.EventStatus.GetMappingType(80, 1));
		// Director's office
		IDs.Add(8004);
		Types.Add(EventScript.EventStatus.GetMappingType(80, 4));
		// Kiyui's room
		IDs.Add(8005);
		Types.Add(EventScript.EventStatus.GetMappingType(80, 5));
		// Children's room
		if(!IsHelloMode())
		{
			IDs.Add(8006);
			Types.Add(EventScript.EventStatus.GetMappingType(80, 6));
		}
		// Riko's room
		IDs.Add(8002);
		Types.Add(EventScript.EventStatus.GetMappingType(80, 2));
		// city of Orth
		if(false
			// No event
			|| EvNo == 0
			// MIA_1_002_10Help Nat!
			|| EvNo == 100210
			// MIA_1_003_32"Settle 3 quests"
			|| EvNo == 100332
			// MIA_1_004_10Black Whistle Habo's triumphant return
			|| EvNo == 100410
			// MIA_1_004_30"View Lyza's sealed letter"
			|| EvNo == 100430
			// MIA_1_004_50Departure
			|| EvNo == 100450
			// Deeparc
			|| (!IsHelloMode() && EvNo >= 200210 && EvNo != 200710)
		) {
			IDs.Add(6000);
			Types.Add(EventScript.EventStatus.GetMappingType(60, 0));
		}

		FadeIn();
		PC.bCanOpenSystemMenu = bOldCanOpenSystemMenu;
		SetEvFlag(EEventFlag::IS_SELECT_DESTINATION, true);

		auto Result = SelectRoom(8000, IDs, Types);

		SetEvFlag(EEventFlag::IS_SELECT_DESTINATION, false);
		PC.bCanOpenSystemMenu = false;
		BlackFadeOut();
		Ctrl.DestroyPicture(PicBG);

		// Other than Orth
		if(IDs[Result] != 6000)
		{
			WarpPlayer(FName(FString::Printf("FromSt00_%d", IDs[Result] % 100)));

			// My room
			if(IDs[Result] == 8003 && IsShowedTutorial(361, false))
			{
				FadeIn();
				OnDrawTutorial(361); // Tutorial: Your own room
				OnEndEvent(false);
			}
			// Kiyui's room
			else if(IDs[Result] == 8005 && !IsHelloMode())
			{
				// Update event state(For Shiggy and Kiyui events)
				EventScript.UpdateEvent();
				OnEndEvent();
			}
			else OnEndEvent();

			PC.bCanOpenSystemMenu = bOldCanOpenSystemMenu;
		}
		// Orth
		else
		{
			OnEndEvent(false, true);
			PC.bCanOpenSystemMenu = bOldCanOpenSystemMenu;
			if(!EventScript.TravelEvent(EvNo, 6000)) OnChangeMap(60, 0);
		}
	}

}; // class MapEvent80
