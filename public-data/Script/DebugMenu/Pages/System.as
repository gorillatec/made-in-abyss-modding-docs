//*****************************************************************************
//	 system
//*****************************************************************************
import DebugMenu.AdDebugMenuClass;
import Core.ASDebugActor;

class DebugMenuPageSystem : UDebugMenuPage
{
	/** Slot used for save and load */
	private int SelectSlot = 0;

	/** Abnormal state list */
	private TArray<FString> SpeedList;

	/** Language list */
	private TArray<FString> LangList;

	/** Pad list */
	private TArray<FString> PadList;

	/** Constructor */
	DebugMenuPageSystem()
	{
		auto GI = GameInst();
		if(GI == nullptr) return;

		SpeedList.Empty();
		SpeedList.Add("25%");
		SpeedList.Add("50%");
		SpeedList.Add("100%");
		SpeedList.Add("200%");
		SpeedList.Add("300%");

		LangList.Empty();
		LangList.Add("en");
		LangList.Add("ja");
		LangList.Add("zh-hant");
		LangList.Add("zh-hans");

		PadList.Empty();
		PadList.Add("Gamepad");
		PadList.Add("DUALSHOCK");
		PadList.Add("Keyboard");

		// page(tab)Name
		PageName = "system";

		auto& DebugFlag = UMIASingletonObject::GetInstance().DebugFlag;

		AddItemLabel("save");
		AddItemButton("Slot 1");
		AddItemButton("Slot 2");
		AddItemButton("Slot 3");
		AddItemSpacer();

		AddItemLabel("Game");
		AddItemString("Game Speed", 2, SpeedList);
		AddItemBool("Player position"  , DebugFlag.bShowPlayerPosition);
		AddItemBool("Floor material"          , DebugFlag.bShowFloorMaterial);
		AddItemBool("GameplayTag"     , DebugFlag.bShowGameplayTag);
		AddItemBool("Territory"      , DebugFlag.bShowTerritory);
		AddItemBool("Spawn info"    , DebugFlag.bShowSpawnInfo);
		AddItemBool("Sneaking info", DebugFlag.bShowSneakingInfo);
		AddItemBool("HelloCleared" , GI.bClearedHello);
		AddItemButton("Combat detail log");
		AddItemButton("Restore point range");
		AddItemSpacer();

		AddItemLabel("UI");
		AddItemButton("HUDshow OFF");
		AddItemButton("HUDshow ON");
		for(int j = 0 ; j < 7 ; ++ j) AddItemSpacer();

		AddItemLabel("Engine");
		AddItemButton("stat fps+unit");
		AddItemButton("stat memory");
		AddItemButton("stat engine");
		AddItemButton("stat game");
		AddItemButton("show navigation");
		AddItemButton("show collision");
		AddItemButton("Debug Camera");
		AddItemSpacer();

		AddItemLabel("Sound");
		AddItemButton("stat SoundCues");
		AddItemButton("stat SoundWaves");
		AddItemSpacer();

		AddItemLabel("Options");
		AddItemString("Language", GI.Option.DisplayLanguage, LangList);
		AddItemString("Voice"   , GI.Option.VoiceLanguage  , LangList);
		AddItemString("Guide"   , GI.Option.HelpGuide      , PadList);
	}

	/** boolValue update callback */
	void OnUpdateBoolValue(const FString ItemName, const bool Value) override
	{
		auto GI = GameInst();
		auto& DebugFlag = UMIASingletonObject::GetInstance().DebugFlag;

			 if(ItemName == "Player position"  ) DebugFlag.bShowPlayerPosition = Value;
		else if(ItemName == "Floor material"          ) DebugFlag.bShowFloorMaterial  = Value;
		else if(ItemName == "GameplayTag"     ) DebugFlag.bShowGameplayTag    = Value;
		else if(ItemName == "Territory"      ) DebugFlag.bShowTerritory      = Value;
		else if(ItemName == "Spawn info"    ) DebugFlag.bShowSpawnInfo      = Value;
		else if(ItemName == "Sneaking info") DebugFlag.bShowSneakingInfo   = Value;
		else if(ItemName == "HelloCleared" ) GI.bClearedHello = Value;
	}

	/** intValue update callback */
	void OnUpdateIntValue(const FString ItemName, const int Value) override
	{
		// Options
		if(ItemName == "Language")
		{
			ULibDebug::SetDisplayLanguageForDebug(Value);
		}
		else if(ItemName == "Voice")
		{
			ULibDebug::SetVoiceLanguageForDebug(Value);
		}
		else if(ItemName == "Guide")
		{
			ULibDebug::SetHelpGuideForDebug(Value);
		}
	}

	/** Item was pressed */
	void OnPressItem(UAsDebugMenuBase Parent) override
	{
		auto& Item = GetCurrentItem();

		// Save
		if(Item.ItemName.Left(5) == "Slot " && Item.ItemName.Right(1) != " ")
		{
			SelectSlot = ULibUtilities::Atoi(FText::FromString(Item.ItemName.Right(1)));
			Parent.OnExecEvent(n"SaveGame", this);
		}
		// Game
		else if(Item.ItemName == "Game Speed")
		{
			System::ExecuteConsoleCommand(
				"slomo " + (
					Item.NowVal == 0 ? "0.25" :
					Item.NowVal == 1 ? "0.5"  :
					Item.NowVal == 2 ? "1.0"  :
					Item.NowVal == 3 ? "2.0"  : "3.0"
				)
			);
		}
		else if(Item.ItemName == "Combat detail log")
		{
			System::ExecuteConsoleCommand("log LogBattle Verbose");
		}
		else if(Item.ItemName == "Restore point range")
		{
			UpdateReturnPointBox();
		}
		// UI
		else if(Item.ItemName == "HUDshow OFF")
		{
			UMIASingletonObject::GetInstance().DebugFlag.bHideWidget = true;
			MIAUI::ShowAllWidgets(WorldContext, false);
		}
		else if(Item.ItemName == "HUDshow ON")
		{
			UMIASingletonObject::GetInstance().DebugFlag.bHideWidget = false;
			MIAUI::ShowAllWidgets(WorldContext, true);
		}
		// Engine
		else if(Item.ItemName == "stat fps+unit")
		{
			System::ExecuteConsoleCommand("stat fps");
			System::ExecuteConsoleCommand("stat unit");
		}
		else if(Item.ItemName == "stat memory")
		{
			System::ExecuteConsoleCommand("stat memory");
		}
		else if(Item.ItemName == "stat engine")
		{
			System::ExecuteConsoleCommand("stat engine");
		}
		else if(Item.ItemName == "stat game")
		{
			System::ExecuteConsoleCommand("stat game");
		}
		else if(Item.ItemName == "show navigation")
		{
			System::ExecuteConsoleCommand("show navigation");
		}
		else if(Item.ItemName == "show collision")
		{
			System::ExecuteConsoleCommand("show collision");
		}
		else if(Item.ItemName == "Debug Camera")
		{
			System::ExecuteConsoleCommand("ToggleDebugCamera");
		}
		// Sound
		else if(Item.ItemName == "stat SoundCues")
		{
			System::ExecuteConsoleCommand("stat SoundCues");
		}
		else if(Item.ItemName == "stat SoundWaves")
		{
			System::ExecuteConsoleCommand("stat SoundWaves");
		}
	}

	private void SaveGame()
	{
		auto GI = GameInst();

		GI.MakeSaveData();
		GI.SaveGame(SelectSlot, GI.bIsHelloMode);
		while(!GI.bSaveLoadCompleted) { pause(); }
		GI.CleanupSaveData();
	}

	private void UpdateReturnPointBox()
	{
		TArray<AActor> ReturnPointList;
		Gameplay::GetAllActorsWithTag(n"ReturnPoint_View", ReturnPointList);

		// Visualize restore points
		if(ReturnPointList.Num() == 0)
		{
			// Get class
			auto PointClass1 = Cast<UClass>(FindObject(
				"/Game/MadeInAbyss/Events/BP_ReturnPoint.BP_ReturnPoint_C"
			));
			if(PointClass1 == nullptr) return;

			auto PointClass2 = Cast<UClass>(FindObject(
				"/Game/MadeInAbyss/Events/BP_ReturnPointToCylinder.BP_ReturnPointToCylinder_C"
			));
			if(PointClass2 == nullptr) return;

			auto ViewClass1 = Cast<UClass>(FindObject(
				"/Game/MadeInAbyss/Events/Dummy/BP_ReturnPoint_ViewBox.BP_ReturnPoint_ViewBox_C"
			));
			if(ViewClass1 == nullptr) return;

			auto ViewClass2 = Cast<UClass>(FindObject(
				"/Game/MadeInAbyss/Events/Dummy/BP_ReturnPoint_ViewCylinder.BP_ReturnPoint_ViewCylinder_C"
			));
			if(ViewClass2 == nullptr) return;

			// Collect restore points
			TArray<AActor> PointList;
			TArray<AActor> TempList;

			GetAllActorsOfClass(PointClass1, PointList);
			GetAllActorsOfClass(PointClass2, TempList);
			PointList.Append(TempList);

			float ColorH = 0.f;
			for(auto& Point : PointList)
			{
				// Box
				TArray<UBoxComponent> BoxList;
				Point.GetComponentsByClass(UBoxComponent::StaticClass(), BoxList);
				for(auto& it : BoxList)
				{
					it.GetWorldTransform();
					auto Actor = Cast<AReturnPoint_ViewBase>(
						SpawnActor(ViewClass1, it.GetWorldLocation(), it.GetWorldRotation())
					);
					Actor.SetActorScale3D(it.BoxExtent / 50.f);
					Actor.SetColor(ColorH);
				}

				// Cylinder
				TArray<UStaticMeshComponent> MeshList;
				Point.GetComponentsByClass(UStaticMeshComponent::StaticClass(), MeshList);
				for(auto& it : MeshList)
				{
					it.GetWorldTransform();
					auto Actor = Cast<AReturnPoint_ViewBase>(
						SpawnActor(ViewClass2, it.GetWorldLocation(), it.GetWorldRotation())
					);
					Actor.SetActorScale3D(it.GetWorldScale());
					Actor.SetColor(ColorH);
				}

				ColorH = (ColorH + 23.f) % 360.f;
			}
		}
		// Delete visualized restore points
		else
		{
			for(auto& it : ReturnPointList)
			{
				it.DestroyActor();
			}
		}
	}

}; // class DebugMenuPageSystem : UDebugMenuPage
