//*****************************************************************************
//	Event flag
//*****************************************************************************
import DebugMenu.AdDebugMenuClass;
import Core.ASWidget;

class DebugMenuPageEventFlags : UDebugMenuPage
{
	/** Constructor */
	DebugMenuPageEventFlags()
	{
		auto GI = GameInst();
		if(GI == nullptr) return;

		// page(tab)Name
		PageName = "Event Flags";

		AddItemLabel("info");
		AddItemInt("Event number", GI.PlayEventNo).Selectable(false);
		AddItemInt("Playthrough count"		 , GI.PlayCount).Selectable(false);
		AddItemSpacer();

		// Get bit flag list
		TArray<FString> BitList;
		DebugWidget_GetBitFlagList(BitList);

		// Add bit flags
		AddItemLabel("Bit flag");
		for(int i = 0 ; i < BitList.Num() ; ++ i)
		{
			AddItemBool(BitList[i], GetEvFlag(EEventFlag(i)), true).Selectable(false);
		}

		// Get event flag list
		TArray<FDebugValueFlagStruct> FlagList;
		DebugWidget_GetValueFlagList(FlagList);

		// Add value flags
		for(int i = 0 ; i < FlagList.Num() ; ++ i)
		{
			if(i == int(EEventValue::BGM_NO))
			{
				AddItemSpacer();
				AddItemLabel("Dual-use flag");
			}
			else if(i == int(EEventValue::SUB_RELIC_COLLECTOR_1))
			{
				AddItemSpacer();
				AddItemLabel("Sub-event");
			}
			else if(i == int(EEventValue::CHR_RIKO))
			{
				AddItemSpacer();
				AddItemLabel("Character event");
			}
			else if(i == int(EEventValue::ETC_301520_BENI))
			{
				AddItemSpacer();
				AddItemLabel("Situation flag");
			}

			AddItemInt(FlagList[i].FlagName, GetEvVal(EEventValue(i))).Selectable(false);

			// 1:Red Whistle, 2:Blue Whistle, 3:Moon Whistle, 4:Black Whistle, 5:White Whistle
			auto Item = Items[Items.Num() - 1];
			switch(FlagList[i].Whistle)
			{
				case 1: Item.Color = EDebugMenuColor::RED   ; break;
				case 2: Item.Color = EDebugMenuColor::BLUE  ; break;
				case 3: Item.Color = EDebugMenuColor::YELLOW; break;
				case 4: Item.Color = EDebugMenuColor::GRAY  ; break;
				case 5: Item.Color = EDebugMenuColor::WHITE ; break;
			}
		}
	}

}; // class DebugMenuPageEventFlags : UDebugMenuPage
