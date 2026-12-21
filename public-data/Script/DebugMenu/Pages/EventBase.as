//*****************************************************************************
//	Event play base process
//*****************************************************************************
import DebugMenu.AdDebugMenuClass;
import Core.ASWidget;

class DebugMenuPageEventBase : UDebugMenuPage
{
	/** event name */
	private FString EventName;

	/**
	 * Add to event list
	 *
	 * @param InEventName  tab event name
	 * @param ReplaceName  String to remove from the label
	 */
	void AddEventLit(
		FString& InEventName, FString& ReplaceName
	) {
		EventName = InEventName;

		PageName = "Event " + InEventName;

		TArray<FDebugEventStruct> List;
		GetEventList(List);

		for(int i = 0 ; i < List.Num() ; ++ i)
		{
			if(List[i].EventNo == 0)
			{
				auto EvName = List[i].EventName.Replace(ReplaceName + "[", "");
				EvName = EvName.Replace("]", "");
				AddItemLabel(EvName);
			}
			else
			{
				auto EvName = List[i].EventName.Replace(" ", "");
				EvName = EvName.Replace("[", "").Replace("]", "").Replace("_", "");

				auto Item = AddItemButton(EvName);
				Item.UID = i;
			}
		}
	}

	/** Item was pressed */
	void OnPressItem(UAsDebugMenuBase Parent) override
	{
		auto GI   = GameInst();
		auto Info = GetEventInfo(GetCurrentItem().UID);

		auto& DebugFlag = UMIASingletonObject::GetInstance().DebugFlag;

		GI.PlayEventNo = 0;
		DebugFlag.EventNo = Info.EventNo;
		DebugExecEvent(0, true);
		GI.PlayEventNo = 0;
		GI.bIsHelloMode = DebugFlag.EventNo <= 199999;
		Parent.MapChange(Info.MapNo);
	}

	/** Get the event list */
	private void GetEventList(TArray<FDebugEventStruct>& List)
	{
		DebugWidget_GetEventList(
			List,
			EventName == "Hello",
			EventName == "Deep",
			EventName == "Sub",
			EventName == "Chara",
			0
		);
	}

	/** Get event info */
	private FDebugEventStruct GetEventInfo(const int Index)
	{
		TArray<FDebugEventStruct> List;
		GetEventList(List);

		return List[Index];
	}

}; // class DebugMenuPageEventBase : UDebugMenuPage
