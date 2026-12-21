//*****************************************************************************
//	 map
//*****************************************************************************
import DebugMenu.AdDebugMenuClass;

class DebugMenuPageMap : UDebugMenuPage
{
	/** Constructor */
	DebugMenuPageMap()
	{
		/** is Abyss */
		bool bIsAbyss;

		auto GI = GameInst();
		if(GI == nullptr) return;

		auto& DebugFlag = UMIASingletonObject::GetInstance().DebugFlag;
		bIsAbyss = IsMapOfAbyss(GI.PlayMapNo);

		// Map reached state
		TArray<FString> MapOpenTable;
		MapOpenTable.Add("Not reached");
		MapOpenTable.Add("Reached");

		// page(tab)Name
		PageName = "Map";

		// info
		AddItemLabel("info");
		AddItemInt("Current map number",   GI.PlayMapNo   ).Selectable(false);
		AddItemInt("Previous map number", GI.PrevMapNo   ).Selectable(false);
		AddItemInt("Previous map position", GI.PrevMapPoint).Selectable(false);
		AddItemSpacer();

		// settings
		AddItemLabel("settings");
		AddItemButton("All maps reached");
		{
			auto Item = AddItemBool("Show all random placements", DebugFlag.bStopRandomSpawn);
			Item.Selectable(!bIsAbyss);
			Item.Color = !bIsAbyss ? EDebugMenuColor::WHITE : EDebugMenuColor::GRAY;
		}
		AddItemSpacer();

		// Orth
		AddItemLabel("Orth");
		AddItemButton("60: city of Orth").SetUserValue(60);
		AddItemButton("80: Belchero Orphanage").SetUserValue(80);
		AddItemSpacer();

		// Random map
		AddItemLabel("Random map");
		AddItemInt("Map30", GetEvVal(EEventValue::RANDOM_MAP_30), 0, 3);
		AddItemInt("Map42", GetEvVal(EEventValue::RANDOM_MAP_42), 0, 3);
		AddItemInt("Map43", GetEvVal(EEventValue::RANDOM_MAP_43), 0, 3);
		AddItemSpacer();
/*
		// Check
		AddItemLabel("Check");
		AddItemButton("enemy check: Original-work creatures").SetUserValue(-1);
		AddItemButton("enemy check: Original 1").SetUserValue(-2);
		AddItemButton("enemy check: Original 2").SetUserValue(-3);
		AddItemSpacer();
*/
		// Abyss
		for(int i = 1 ; i <= 50 ; ++ i)
		{
			auto Info = MIADatabase::GetMIAMapInfomation(i, 0);

			if(i ==  1)
			{
				for(int j = 0 ; j < 9 ; ++ j) AddItemSpacer();
				AddItemLabel("1st Layer");
			}
			else if(i == 10)
			{
				AddItemSpacer();
				AddItemLabel("2nd Layer");
			}
			else if(i == 21)
			{
				for(int j = 0 ; j < 4 ; ++ j) AddItemSpacer();
				AddItemLabel("3rd Layer");
			}
			else if(i == 30)
			{
				AddItemSpacer();
				AddItemLabel("4th Layer");
			}
			else if(i == 39)
			{
				for(int j = 0 ; j < 6 ; ++ j) AddItemSpacer();
				AddItemLabel("5th Layer");
			}

			AddItemString(
				FString::Printf("%02d: %s", i, Info.Name.ToString()),
				GI.GetFlagManager().IsEnteredStage(i) ? 1 : 0,
				MapOpenTable,
				true
			).SetUserValue(i).SetIdentifier("MapCrossed");
		}
	}

	/** boolValue update callback */
	void OnUpdateBoolValue(const FString ItemName, const bool Value) override
	{
		auto& DebugFlag = UMIASingletonObject::GetInstance().DebugFlag;

		if(ItemName == "Show all random placements")
		{
			DebugFlag.bStopRandomSpawn		 = Value;
			DebugFlag.bMiningPointsUnlimited = Value;
		}
	}

	/** intValue update callback */
	void OnUpdateIntValue(const FString ItemName, const int Value) override
	{
			 if(ItemName == "Map30") SetEvVal(EEventValue::RANDOM_MAP_30, Value);
		else if(ItemName == "Map42") SetEvVal(EEventValue::RANDOM_MAP_42, Value);
		else if(ItemName == "Map43") SetEvVal(EEventValue::RANDOM_MAP_43, Value);
	}

	/** Item was pressed */
	void OnPressItem(UAsDebugMenuBase Parent) override
	{
		auto GI = GameInst();
		auto& Item = GetCurrentItem();

		// All maps reached
		if(Item.ItemName == "All maps reached")
		{
			// Game-side flag settings
			for(int i = 1 ; i <= 50 ; ++ i) GI.GetFlagManager().StageFlagOn(i);
			// Rewrite current item values
			for(auto& it : Items)
			{
				if(it.GetIdentifier() == "MapCrossed") it.NowVal = 1;
			}

			GI.GetFlagManager().SetMappingLink(60,  1, 0);
			GI.GetFlagManager().SetMappingLink( 1,  4, 0);
			GI.GetFlagManager().SetMappingLink( 1,  5, 0);
			GI.GetFlagManager().SetMappingLink( 2,  4, 0);
			GI.GetFlagManager().SetMappingLink( 2,  6, 0);
			GI.GetFlagManager().SetMappingLink( 3,  4, 0);
			GI.GetFlagManager().SetMappingLink( 3,  5, 0);
			GI.GetFlagManager().SetMappingLink( 3,  8, 0);
			GI.GetFlagManager().SetMappingLink( 4,  7, 0);
			GI.GetFlagManager().SetMappingLink( 5, 27, 0);
			GI.GetFlagManager().SetMappingLink( 6,  9, 0);
			GI.GetFlagManager().SetMappingLink( 7,  8, 0);
			GI.GetFlagManager().SetMappingLink( 7,  9, 0);
			GI.GetFlagManager().SetMappingLink( 8,  9, 0);
			GI.GetFlagManager().SetMappingLink( 9, 10, 0);
			GI.GetFlagManager().SetMappingLink(10, 11, 0);
			GI.GetFlagManager().SetMappingLink(10, 12, 0);
			GI.GetFlagManager().SetMappingLink(10, 21, 0);
			GI.GetFlagManager().SetMappingLink(11, 12, 0);
			GI.GetFlagManager().SetMappingLink(11, 14, 0);
			GI.GetFlagManager().SetMappingLink(12, 13, 0);
			GI.GetFlagManager().SetMappingLink(13, 14, 0);
			GI.GetFlagManager().SetMappingLink(13, 15, 0);
			GI.GetFlagManager().SetMappingLink(14, 15, 0);
			GI.GetFlagManager().SetMappingLink(15, 16, 0);
			GI.GetFlagManager().SetMappingLink(15, 18, 0);
			GI.GetFlagManager().SetMappingLink(15, 19, 0);
			GI.GetFlagManager().SetMappingLink(17, 18, 0);
			GI.GetFlagManager().SetMappingLink(19, 20, 0);
			GI.GetFlagManager().SetMappingLink(19, 21, 0);
			GI.GetFlagManager().SetMappingLink(19, 21, 1);
			GI.GetFlagManager().SetMappingLink(20, 24, 0);
			GI.GetFlagManager().SetMappingLink(21, 22, 0);
			GI.GetFlagManager().SetMappingLink(21, 22, 1);
			GI.GetFlagManager().SetMappingLink(21, 23, 0);
			GI.GetFlagManager().SetMappingLink(21, 30, 0);
			GI.GetFlagManager().SetMappingLink(22, 23, 0);
			GI.GetFlagManager().SetMappingLink(22, 25, 0);
			GI.GetFlagManager().SetMappingLink(23, 24, 0);
			GI.GetFlagManager().SetMappingLink(23, 25, 0);
			GI.GetFlagManager().SetMappingLink(24, 26, 0);
			GI.GetFlagManager().SetMappingLink(24, 27, 0);
			GI.GetFlagManager().SetMappingLink(25, 26, 0);
			GI.GetFlagManager().SetMappingLink(25, 26, 1);
			GI.GetFlagManager().SetMappingLink(25, 28, 0);
			GI.GetFlagManager().SetMappingLink(25, 28, 1);
			GI.GetFlagManager().SetMappingLink(26, 29, 0);
			GI.GetFlagManager().SetMappingLink(28, 29, 0);
			GI.GetFlagManager().SetMappingLink(28, 29, 1);
			GI.GetFlagManager().SetMappingLink(29, 30, 0);
			GI.GetFlagManager().SetMappingLink(30, 31, 0);
			GI.GetFlagManager().SetMappingLink(30, 33, 0);
			GI.GetFlagManager().SetMappingLink(30, 39, 0);
			GI.GetFlagManager().SetMappingLink(31, 32, 0);
			GI.GetFlagManager().SetMappingLink(32, 35, 0);
			GI.GetFlagManager().SetMappingLink(33, 34, 0);
			GI.GetFlagManager().SetMappingLink(33, 35, 0);
			GI.GetFlagManager().SetMappingLink(33, 37, 0);
			GI.GetFlagManager().SetMappingLink(34, 35, 0);
			GI.GetFlagManager().SetMappingLink(35, 36, 0);
			GI.GetFlagManager().SetMappingLink(35, 37, 0);
			GI.GetFlagManager().SetMappingLink(36, 40, 0);
			GI.GetFlagManager().SetMappingLink(37, 38, 0);
			GI.GetFlagManager().SetMappingLink(38, 39, 0);
			GI.GetFlagManager().SetMappingLink(39, 40, 0);
			GI.GetFlagManager().SetMappingLink(39, 41, 0);
			GI.GetFlagManager().SetMappingLink(39, 42, 0);
			GI.GetFlagManager().SetMappingLink(40, 44, 0);
			GI.GetFlagManager().SetMappingLink(41, 45, 0);
			GI.GetFlagManager().SetMappingLink(41, 47, 0);
			GI.GetFlagManager().SetMappingLink(42, 43, 0);
			GI.GetFlagManager().SetMappingLink(42, 45, 0);
			GI.GetFlagManager().SetMappingLink(43, 44, 0);
			GI.GetFlagManager().SetMappingLink(43, 46, 0);
			GI.GetFlagManager().SetMappingLink(45, 48, 0);
			GI.GetFlagManager().SetMappingLink(46, 48, 0);
			GI.GetFlagManager().SetMappingLink(47, 48, 0);
			GI.GetFlagManager().SetMappingLink(48, 49, 0);
			GI.GetFlagManager().SetMappingLink(49, 50, 0);

			Redraw();
		}
		// map change
		else if(Item.GetUserValue() != 0)
		{
			Parent.MapChange(Item.GetUserValue());
		}
	}

}; // class DebugMenuPageMap : UDebugMenuPage
