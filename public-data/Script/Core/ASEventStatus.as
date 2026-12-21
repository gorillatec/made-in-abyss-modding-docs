//*****************************************************************************
//	Event occurrence state
//*****************************************************************************
import Core.Utils;
import Core.ASEventUtils;
//*****************************************************************************
//	Event info struct
//*****************************************************************************
struct FASEventInfo
{
	/** caution type */
	EMIACautionEnum Type = EMIACautionEnum::None;
	/** Event number */
	int EventNo = 0;

	/*
	 * Constructor
	 *
	 * @param Type     caution type
	 * @param EventNo  Event number
	*/
	FASEventInfo(const EMIACautionEnum Type, const int EventNo)
	{
		this.Type    = Type;
		this.EventNo = EventNo;
	}

} //struct FASEventInfo
//*****************************************************************************
//	Event occurrence state struct
//*****************************************************************************
struct FASEventStatus
{
	//-------------------------------------------------------------------------
	//	variable
	//-------------------------------------------------------------------------
	/** Event occurrence list */
	TMap<int, FASEventInfo> OpenEventList;

	/** State initialization */
	void Initialize()
	{
		OpenEventList.Empty();
	}

	/**
	 * Add to the event list
	 *
	 * @param MapNo    Map number
	 * @param CharaID  characterID(orUUID)
	 * @param Type     caution type
	 * @param EventNo  Event number
	 * @param RoomNo   Room number
	 *
	 * @note
	 *   UUID 900: Bulletin board
	 */
	void AddEvent(
		const int MapNo,
		const int CharaID,
		const EMIACautionEnum Type,
		const int EventNo,
		const int RoomNo = 0
	) {
		// There is no event
		if(Type == EMIACautionEnum::None) return;

		const int ParentKey = MapNo * 10000;
		const int ChildKey  = ParentKey + CharaID;
		const FASEventInfo EventInfo = FASEventInfo(Type, EventNo);

		// Error if already registered
		if(CharaID != 0 && OpenEventList.Contains(ChildKey))
		{
			PrintLog(FString::Printf(
				"Error: Event Conflict: MapNo(%d), CharaID(%d), EventNo(%d)",
				MapNo, CharaID, EventNo
			));
		}

		// AbyssRegister event in
		if(IsMapOfAbyss(MapNo))
		{
			AddEvent(0, EventInfo);
			AddEvent(60 * 10000, EventInfo);
		}
		// Register event on map
		AddEvent(ParentKey, EventInfo);

		// Register an event to the room and facility
		if(RoomNo > 0)
		{
			const int RoomKey = ParentKey + RoomNo;
			AddEvent(RoomKey, EventInfo);
		}

		// Register event to child
		if(CharaID != 0) OpenEventList.Add(ChildKey, EventInfo);
	}

	/**
	 * Register a high-priority event
	 *
	 * @param Key		 Key
	 * @param EventInfo  Event info
	 */
	private void AddEvent(
		const int Key, const FASEventInfo& EventInfo
	) {
		if(OpenEventList.Contains(Key))
		{
			if(int(OpenEventList[Key].Type) < int(EventInfo.Type)) OpenEventList[Key] = EventInfo;
		}
		else OpenEventList.Add(Key, EventInfo);
	}

	/**
	 * Get event occurrence state
	 *
	 * @param MapNo    Map number
	 * @param CharaID  characterID(orUUID)
	 *
	 * @return  caution type
	 */
	EMIACautionEnum GetCautionType(const int MapNo, const int CharaID = 0)
	{
		const int Key = MapNo * 10000 + CharaID;

		return OpenEventList.Contains(Key)
			? OpenEventList[Key].Type
			: EMIACautionEnum::None;
	}

	/**
	 * Get event occurrence state
	 *
	 * @param MapNo    Map number
	 * @param CharaID  characterID(orUUID)
	 *
	 * @return  caution type
	 */
	EMappingEventType GetMappingType(const int MapNo, const int CharaID = 0)
	{
		EMIACautionEnum Type = GetCautionType(MapNo, CharaID);

		return (
			Type == EMIACautionEnum::None ? EMappingEventType::MET_None  :
			Type == EMIACautionEnum::Main ? EMappingEventType::MET_MainEvent :
											EMappingEventType::MET_SubEvent
		);
	}

	/**
	 * Can the event be accepted?
	 *
	 * @param CharaID  characterID
	 */
	bool CanEventOrders(const int CharaID) const
	{
		EEventValue FlagEnum = GetFlagEnum(CharaID);

		return FlagEnum != EEventValue::ENUM_MAX ? GetEvVal(FlagEnum) == 0 : true;
	}

	/**
	 * Accepted the event
	 *
	 * @param CharaID  characterID
	 * @param Counter  Counter value
	 */
	void EventOrders(const int CharaID, const int Counter = 2)
	{
		EEventValue FlagEnum = GetFlagEnum(CharaID);

		if(FlagEnum != EEventValue::ENUM_MAX) SetEvVal(FlagEnum, Counter);
	}

	/**
	 * Cleared the event
	 *
	 * @param CharaID  characterID
	 * @param bReset   trueIf so, no one-time rest
	 *
	 * @note
	 *   Counter value
	 *     0: can accept event
	 *     1: The previous event was this one
	 *     2: Event order in progress
	 */
	void EventCleared(const int CharaID = 0, bool bReset = false)
	{
		EEventValue FlagEnum = GetFlagEnum(CharaID);

		if(FlagEnum != EEventValue::ENUM_MAX) CoundDown(FlagEnum);

		// Quest occurrence wait counter(Jiruo)
		if(CharaID != 140) CoundDown(EEventValue::EVENT_COUNT_JIRUO);
		// Quest occurrence wait counter(Shiggy)
		if(CharaID != 150) CoundDown(EEventValue::EVENT_COUNT_SHIGGY);
		// Quest occurrence wait counter(Kiyui)
//		if(CharaID != 170) CoundDown(EEventValue::EVENT_COUNT_KIYUI);
		// Quest occurrence wait counter(Cave Raider Guild Headquarters)
		if(CharaID != 300) CoundDown(EEventValue::EVENT_COUNT_UNION);
		// Quest occurrence wait counter(Laffi's shop)
		if(CharaID != 110) CoundDown(EEventValue::EVENT_COUNT_LAFFY);
		// Quest occurrence wait counter(Caravan Fleet)
//		if(CharaID != 220) CoundDown(EEventValue::EVENT_COUNT_CARAVAN);

		if(CharaID == 170 || CharaID == 220) return;

		EventOrders(CharaID, !bReset ? 1 : 0);
	}

	/**
	 * Countdown(0If so, do not count down)
	 *
	 * @param Flag  flag name
	 */
	private void CoundDown(const EEventValue Flag)
	{
		int Value = GameInst().EventValues[int(Flag)];

		if(Value == 1) -- GameInst().EventValues[int(Flag)];
	}

	/**
	 * Get counter flag
	 *
	 * @param CharaID  characterID
	 *
	 * @return  counter flag
	 */
	private EEventValue GetFlagEnum(const int CharaID) const
	{
		EEventValue FlagEnum = EEventValue::ENUM_MAX;

		switch(CharaID)
		{
			// Jiruo
			case 140: FlagEnum = EEventValue::EVENT_COUNT_JIRUO  ; break;
			// Shiggy
			case 150: FlagEnum = EEventValue::EVENT_COUNT_SHIGGY ; break;
			// Kiyui
			case 170: FlagEnum = EEventValue::EVENT_COUNT_KIYUI  ; break;
			// Cave Raider Guild Headquarters
			case 300: FlagEnum = EEventValue::EVENT_COUNT_UNION  ; break;
			// Laffi's shop
			case 110: FlagEnum = EEventValue::EVENT_COUNT_LAFFY  ; break;
			// Caravan Fleet
			case 220: FlagEnum = EEventValue::EVENT_COUNT_CARAVAN; break;
			// Nanachi
			case  80: FlagEnum = EEventValue::EVENT_COUNT_NANACHI; break;
		}

		return FlagEnum;
	}

	/**
	 * Dump event state
	 */
	void DebugDump(FString Header)
	{
		TArray<FString> Type;
		Type.Add("None");
		Type.Add(" Sub");
		Type.Add("Main");

		TMap<int, FString> ExName;
		ExName.Add(600001, "Cave Raider Guild Headquarters");
		ExName.Add(600004, "Laffi's shop");
		ExName.Add(600005, "Caravan Fleet");
		ExName.Add(800001, "Classroom");
		ExName.Add(800002, "Riko's room");
		ExName.Add(800003, "My room");
		ExName.Add(800004, "Director's office");
		ExName.Add(800005, "Shiggy's room");
		ExName.Add(800006, "Dorothea's room");

		Log(Header + "(" + GameInst().PlayEventNo + ") ----------------");

		TArray<int> KeyList;
		KeyList.Reserve(OpenEventList.Num());
		for(auto& it : OpenEventList) { KeyList.Add(it.Key); }
		KeyList.Sort();

		for(auto Key : KeyList)
		{
			const int MapNo   = Key / 10000;
			const int CharaID = Key % 10000;
			const auto EventInfo = OpenEventList[Key];

			int H = EventInfo.EventNo / 100000;
			int M = (EventInfo.EventNo % 100000) / 100;
			int L = EventInfo.EventNo % 100;

			if(CharaID == 0)
			{
				Log(FString::Printf(
					"  %s: %d_%03d_%02d / Map%02d",
					Type[int(EventInfo.Type)],
					H, M, L,
					MapNo
				));
			}
			else
			{
				Log(FString::Printf(
					"    %s:%d_%03d_%02d / %04d(%s)",
					Type[int(EventInfo.Type)],
					H, M, L,
					CharaID,
					ExName.Contains(Key)
						? ExName[Key]
						: MIADatabase::GetMIACharacterName(CharaID).ToString()
				));
			}
		}
	}

} // struct FASEventStatus
