//*****************************************************************************
//	 sequence
//*****************************************************************************
import DebugMenu.AdDebugMenuClass;

struct FEventInfo
{
	/** Map number */
	int MapNo;

	/** time */
	int AbyssTime;

	/** Custom event name */
	FName SeqName;

	/** event name */
	FString EventName;

	FEventInfo(
		const int MapNo,
		const int AbyssTime,
		const FName SeqName,
		const FString& EventName
	) {
		this.MapNo	   = MapNo;
		this.AbyssTime = AbyssTime;
		this.SeqName   = SeqName;
		this.EventName = EventName;
	}
}

class DebugMenuPageSequence : UDebugMenuPage
{
	/** Event list */
	private TArray<FEventInfo> EventInfo;

	/** Constructor */
	DebugMenuPageSequence()
	{
		EventInfo.Empty();
		// -- HELLO
		EventInfo.Add(FEventInfo(80, 1200, n"SEQ_MIA_1_001_00", "M80 opening"));
		EventInfo.Add(FEventInfo(80, 1200, n"SEQ_MIA_1_001_10", "M80 Belchero Orphanage, classroom"));
// Different mechanism
		// Help Nat!
// Different mechanism
		// Escape from the Crimson Splitjaw
		EventInfo.Add(FEventInfo( 2, 1200, n"SEQ_MIA_1_002_30", "M02 Encounter with Reg"));
		EventInfo.Add(FEventInfo(80, 2000, n"SEQ_MIA_1_002_41", "M80 Carry Reg to the Belchero Orphanage"));
		EventInfo.Add(FEventInfo(80, 2000, n"SEQ_MIA_1_003_10", "M80 Let's examine Reg"));
		EventInfo.Add(FEventInfo( 3,  600, n"SEQ_MIA_1_004_51", "M03 Departure"));
		EventInfo.Add(FEventInfo( 8, 1200, n"SEQ_MIA_1_006_20", "M08 Found by the Silkfang"));
		EventInfo.Add(FEventInfo( 8, 1200, n"SEQ_MIA_1_006_30", "M08 Escape from the Silkfang"));
		EventInfo.Add(FEventInfo(10, 1200, n"SEQ_MIA_1_007_10", "M10 Arrive at the Forest of Temptation"));
		EventInfo.Add(FEventInfo(11, 1200, n"SEQ_MIA_1_007_20", "M11 Run from the Corpse-weeper!"));
		EventInfo.Add(FEventInfo(11, 1200, n"SEQ_MIA_1_007_30", "M11 Incinerator"));
		EventInfo.Add(FEventInfo(15, 1200, n"SEQ_MIA_1_008_10", "M15 On the way through the Inverted Forest"));
		EventInfo.Add(FEventInfo(15, 1200, n"SEQ_MIA_1_008_20", "M15 Unmovable Sovereign"));
		EventInfo.Add(FEventInfo(16, 1200, n"SEQ_MIA_1_008_50", "M16 Riko's upbringing"));
		EventInfo.Add(FEventInfo(16, 1200, n"SEQ_MIA_1_008_60", "M16 After battle with Ozen"));
		EventInfo.Add(FEventInfo(16, 1200, n"SEQ_MIA_1_009_50", "M16 The truth of the Abyss"));
		EventInfo.Add(FEventInfo(19, 1200, n"SEQ_MIA_1_010_10", "M19 epilogue"));
		// -- DEEP
		EventInfo.Add(FEventInfo(80, -1, n"SEQ_MIA_2_001_00", "M80 Opening event"));
		EventInfo.Add(FEventInfo(80, -1, n"SEQ_MIA_2_001_10", "M80 Protagonist is introduced"));
		EventInfo.Add(FEventInfo(80, -1, n"SEQ_MIA_2_001_20", "M80 Meeting the companions"));
		EventInfo.Add(FEventInfo( 1, -1, n"SEQ_MIA_2_002_10", "M01 Spot a dangerous primeval creature A"));
		EventInfo.Add(FEventInfo( 1, -1, n"SEQ_MIA_2_002_11", "M01 Spot a dangerous primeval creature B"));
		EventInfo.Add(FEventInfo( 1, -1, n"SEQ_MIA_2_002_20", "M01 Raul nearly falls off a cliff"));
		EventInfo.Add(FEventInfo( 1, -1, n"SEQ_MIA_2_002_30", "M01 Go to rescue Raul"));
		EventInfo.Add(FEventInfo( 8, -1, n"SEQ_MIA_2_003_20", "M08 Encounter with a dangerous primeval creature"));
		EventInfo.Add(FEventInfo( 8, -1, n"SEQ_MIA_2_003_30", "M08 Escape from dangerous primeval creatures"));
		EventInfo.Add(FEventInfo( 8, -1, n"SEQ_MIA_2_003_40", "M08 Trapped in the unexplored area"));
		EventInfo.Add(FEventInfo( 9, -1, n"SEQ_MIA_3_019_20", "M09 First encounter with the 1st Layer Interference Device"));
		EventInfo.Add(FEventInfo(10, -1, n"SEQ_MIA_2_006_40", "M10 Decide to search for Tiare"));
		EventInfo.Add(FEventInfo(11, -1, n"SEQ_MIA_2_007_20", "M11 Discover a dangerous primeval creature"));
		EventInfo.Add(FEventInfo(11, -1, n"SEQ_MIA_2_007_30", "M11 Attacked by dangerous primeval creatures"));
		EventInfo.Add(FEventInfo(19, -1, n"SEQ_MIA_3_019_50", "M19 First encounter with interference device 2"));
		EventInfo.Add(FEventInfo(19, -1, n"SEQ_MIA_3_019_51", "M19 Battle with Interference Device 2 ended"));
		EventInfo.Add(FEventInfo(22, -1, n"SEQ_MIA_2_007_70", "M22 Near miss with Riko and Reg"));
		EventInfo.Add(FEventInfo(30, -1, n"SEQ_MIA_2_007_80", "M30 Nanachi's first appearance"));
		EventInfo.Add(FEventInfo(29, -1, n"SEQ_MIA_3_019_60", "M29 First encounter with interference device 3"));
		EventInfo.Add(FEventInfo(29, -1, n"SEQ_MIA_3_019_61", "M29 Battle with Interference Device 3 ended"));
		EventInfo.Add(FEventInfo(48, -1, n"SEQ_MIA_2_009_10", "M48 Final battle with Tiare"));
		EventInfo.Add(FEventInfo(48, -1, n"SEQ_MIA_2_009_20", "M48 After the battle with Tiare A"));
		EventInfo.Add(FEventInfo(48, -1, n"SEQ_MIA_2_009_22", "M48 After the battle with Tiare C"));
		EventInfo.Add(FEventInfo(48, -1, n"SEQ_MIA_2_009_23", "M48 After the battle with Tiare D"));
		EventInfo.Add(FEventInfo(50, -1, n"SEQ_MIA_2_010_10", "M50 epilogue"));
		// --- SUB
		EventInfo.Add(FEventInfo(24, -1, n"SEQ_MIA_3_020_20", "M24 Trapped in the frigid area"));
		EventInfo.Add(FEventInfo(46, -1, n"SEQ_MIA_3_004_50", "M46 Showdown with Detchuanga"));
		EventInfo.Add(FEventInfo(46, -1, n"SEQ_MIA_3_004_60", "M46 Battle with Detchuanga ended"));
		EventInfo.Add(FEventInfo( 9, -1, n"SEQ_MIA_3_006_10", "M09 Find the requested recovery Relic"));
		EventInfo.Add(FEventInfo(26, -1, n"SEQ_MIA_3_015_20", "M26 Crimson Splitjaw encounter"));
		EventInfo.Add(FEventInfo(38, -1, n"SEQ_MIA_3_019_70", "M38 First encounter with interference device 4"));
		EventInfo.Add(FEventInfo(38, -1, n"SEQ_MIA_3_019_71", "M38 Battle with Interference Device 4 ended"));
		EventInfo.Add(FEventInfo(41, -1, n"SEQ_MIA_3_019_80", "M41 First encounter with interference device 5"));
		EventInfo.Add(FEventInfo(41, -1, n"SEQ_MIA_3_019_81", "M41 Battle with Interference Device 5 ended"));
		EventInfo.Add(FEventInfo(29, -1, n"SEQ_MIA_3_021_30", "M29 Trapped in the scorching area"));
		EventInfo.Add(FEventInfo( 3, -1, n"SEQ_MIA_3_028_20", "M03 Cave Raider attacked by a Head-tail"));
		// --- CHARA
		EventInfo.Add(FEventInfo(30, -1, n"SEQ_MIA_4_003_10", "M30 Riko talks passionately about whistles"));
		EventInfo.Add(FEventInfo(33, -1, n"SEQ_MIA_4_005_10", "M33 Riko talks passionately about primeval creatures"));
		EventInfo.Add(FEventInfo(37, -1, n"SEQ_MIA_4_006_20", "M37 Find Reg in the Unyielding Flower Garden"));
		EventInfo.Add(FEventInfo(30, -1, n"SEQ_MIA_4_009_10", "M30 Riko's home cooking, part 3"));
		EventInfo.Add(FEventInfo(30, -1, n"SEQ_MIA_4_010_10", "M30 Reencounter a deadly primeval creature"));
		EventInfo.Add(FEventInfo(30, -1, n"SEQ_MIA_4_010_20", "M30 Battle with the primeval creature ended"));
		EventInfo.Add(FEventInfo(30, -1, n"SEQ_MIA_4_010_30", "M30 Discover Reg lying down"));
		EventInfo.Add(FEventInfo(30, -1, n"SEQ_MIA_4_010_40", "M30 Continue guarding the collapsed Reg"));
		EventInfo.Add(FEventInfo(33, -1, n"SEQ_MIA_4_014_10", "M33 Attacked by a dangerous primeval creature"));
		EventInfo.Add(FEventInfo(30, -1, n"SEQ_MIA_4_015_10", "M30 Rescue Riko from a primeval creature"));
		EventInfo.Add(FEventInfo(30, -1, n"SEQ_MIA_4_015_40", "M30 Guide to the collapsed Reg"));
		EventInfo.Add(FEventInfo(31, -1, n"SEQ_MIA_4_016_10", "M31 The protagonist collapses near death"));
		EventInfo.Add(FEventInfo(15, -1, n"SEQ_MIA_4_019_10", "M15 Encounter with a stronger primeval creature A"));
		EventInfo.Add(FEventInfo(15, -1, n"SEQ_MIA_4_019_20", "M15 Battle with a stronger primeval creature ends A"));
		EventInfo.Add(FEventInfo(15, -1, n"SEQ_MIA_4_020_10", "M15 Encounter with a stronger primeval creature B"));
		EventInfo.Add(FEventInfo(15, -1, n"SEQ_MIA_4_020_20", "M15 Battle with a stronger primeval creature ends B"));
		EventInfo.Add(FEventInfo(18, -1, n"SEQ_MIA_4_023_10", "M18 Find the flower field"));
		EventInfo.Add(FEventInfo(18, -1, n"SEQ_MIA_4_023_20", "M18 Battle with the primeval creature in the flower field ended"));
		EventInfo.Add(FEventInfo(19, -1, n"SEQ_MIA_4_024_10", "M19 Battle with serious Ozen"));
		EventInfo.Add(FEventInfo(19, -1, n"SEQ_MIA_4_024_20", "M19 Lost the battle against serious Ozen"));
		EventInfo.Add(FEventInfo(19, -1, n"SEQ_MIA_4_024_30", "M19 Victory against serious Ozen"));
		EventInfo.Add(FEventInfo(49, -1, n"SEQ_MIA_4_026_10", "M49 Hand over Bondrewd's requested item"));
		EventInfo.Add(FEventInfo(49, -1, n"SEQ_MIA_4_026_20", "M49 Battle with Bondrewd ended"));
		EventInfo.Add(FEventInfo( 5, -1, n"SEQ_MIA_4_036_20", "M05 Jiruo evaluates the cave raiding A"));
		EventInfo.Add(FEventInfo( 5, -1, n"SEQ_MIA_4_036_21", "M05 Jiruo evaluates the cave raiding B"));

		// page(tab)Name
		PageName = "Cinema";

		for(int i = 0 ; i < EventInfo.Num() ; ++ i)
		{
			if(i == 0)
			{
				AddItemLabel("HELLO");
			}
			else if(i == 18)
			{
				for(int j = 0 ; j < 8 ; ++ j) AddItemSpacer();
				AddItemLabel("DEEP");
			}
			else if(i == 44)
			{
				AddItemLabel("SUB");
			}
			else if(i == 55)
			{
				AddItemSpacer();
				AddItemLabel("CHARA");
			}

			auto Item = AddItemButton(EventInfo[i].EventName);
			Item.UID = i;
		}
	}

	/** Item was pressed */
	void OnPressItem(UAsDebugMenuBase Parent) override
	{
		auto GI = GameInst();
		int Idx = GetCurrentItem().UID;

		if(EventInfo[Idx].MapNo != GI.PlayMapNo)
		{
			Parent.MapChange(EventInfo[Idx].MapNo);
		}
		else
		{
			if(EventInfo[Idx].AbyssTime != -1)
			{
				GI.SetAbyssTime(
					EventInfo[Idx].AbyssTime / 100,
					EventInfo[Idx].AbyssTime % 100
				);
			}

			Parent.PlaySequuence(EventInfo[Idx].SeqName);
		}
	}

}; // class DebugMenuPageSequence : UDebugMenuPage
