//*****************************************************************************
//	For debug
//*****************************************************************************
import Core.ASEventFlags;
import Core.ASEventUtils;
import Core.Utils;

/** Event list struct */
struct FDebugEventStruct
{
	/** Event number */
	UPROPERTY()
	int EventNo;

	/** Map number */
	UPROPERTY()
	int MapNo;

	/** event name */
	UPROPERTY()
	FString EventName;

	FDebugEventStruct(
		const int InEventNo,
		const int InMapNo,
		const FString InEventName
	) {
		EventNo   = InEventNo;
		MapNo     = InMapNo;
		EventName = InEventName;
	}

	FString GetEventName()
	{
		return MapNo == 0
			? EventName
			: FString::Printf(" [M%02d] %s", MapNo, EventName);
	}

} // struct FDebugEventStruct

/** Value flag list struct */
struct FDebugValueFlagStruct
{
	/** Whistle color */
	UPROPERTY()
	int Whistle;

	/** flag name */
	UPROPERTY()
	FString FlagName;

	FDebugValueFlagStruct(const int InWhistle, const FString InFlagName)
	{
		Whistle  = InWhistle;
		FlagName = InFlagName;
	}
} // struct FDebugValueFlagStruct

/** Event list */
UFUNCTION(Category = "AS Widget")
void DebugWidget_GetEventList(
	TArray<FDebugEventStruct>& List,
	const bool HelloOnly = true,
	const bool DeepOnly	 = true,
	const bool SubOnly	 = true,
	const bool CharaOnly = true,
	const int  MapNo	 = 0
) {
	TArray<FDebugEventStruct> EventList;
	EventList.Empty();

	EventList.Add(FDebugEventStruct(     0,  0, "Hello[Prologue]"));
	EventList.Add(FDebugEventStruct(100100, 80, " [C80] 1_001_00 opening"));
	EventList.Add(FDebugEventStruct(100110, 80, " [C80] 1_001_10 Orphanage classroom(Part 1)"));
	EventList.Add(FDebugEventStruct(100120, 80, " [M80] 1_001_20 Orphanage classroom(Part 2)"));
	EventList.Add(FDebugEventStruct(100130, 80, " [M80] 1_001_30 the Relic10Let's bring some back"));
	EventList.Add(FDebugEventStruct(     0,  0, "Hello[Help Nat!]"));
	EventList.Add(FDebugEventStruct(100210,  2, " [C02] 1_002_10 Help Nat!"));
	EventList.Add(FDebugEventStruct(100230,  2, " [C02] 1_002_30 Encounter with Reg"));
	EventList.Add(FDebugEventStruct(100240,  2, " [M02] 1_002_40 Carry Reg to the orphanage"));
	EventList.Add(FDebugEventStruct(100241, 80, " [C80] 1_002_41 Carry Reg to the orphanage"));
	EventList.Add(FDebugEventStruct(     0,  0, "Hello[Supreme Treasure of the Abyss]"));
	EventList.Add(FDebugEventStruct(100310, 80, " [C80] 1_003_10 Let's examine Reg"));
	EventList.Add(FDebugEventStruct(100320, 80, " [M80] 1_003_20 Fool Jiruo!"));
	EventList.Add(FDebugEventStruct(100330, 80, " [M80] 1_003_30 Supreme Treasure of the Abyss"));
	EventList.Add(FDebugEventStruct(100331, 80, " [M80] 1_003_31 Accept 3 quests"));
	EventList.Add(FDebugEventStruct(100332, 80, " [M80] 1_003_32 Settle 3 quests"));
	EventList.Add(FDebugEventStruct(     0,  0, "Hello[Depart]"));
	EventList.Add(FDebugEventStruct(100410, 80, " [M80] 1_004_10 Black Whistle Habo's triumphant return"));
	EventList.Add(FDebugEventStruct(100420, 80, " [M80] 1_004_20 Listen to Lyza's story"));
	EventList.Add(FDebugEventStruct(100430, 80, " [M80] 1_004_30 View Lyza's sealed letter"));
	EventList.Add(FDebugEventStruct(100440, 80, " [M80] 1_004_40 Reg decides to go to the Abyss"));
	EventList.Add(FDebugEventStruct(100450, 80, " [M80] 1_004_50 Departure"));
	EventList.Add(FDebugEventStruct(100451,  3, " [C03] 1_004_51 opening"));
	EventList.Add(FDebugEventStruct(100452,  3, " [C03] 1_004_52 Departure"));
	EventList.Add(FDebugEventStruct(     0,  0, "Hello[Edge of the Abyss]"));
	EventList.Add(FDebugEventStruct(100510,  7, " [M07] 1_005_10 Edge of the Abyss"));
	EventList.Add(FDebugEventStruct(     0,  0, "Hello[Shake off the pursuers!]"));
	EventList.Add(FDebugEventStruct(100610,  9, " [M09] 1_006_10 Shake off the pursuers!"));
	EventList.Add(FDebugEventStruct(100620,  9, " [C09] 1_006_20 Found by the Silkfang"));
	EventList.Add(FDebugEventStruct(     0,  0, "Hello[Incinerator]"));
	EventList.Add(FDebugEventStruct(100710, 10, " [C10] 1_007_10 Arrive at the Forest of Temptation"));
	EventList.Add(FDebugEventStruct(100720, 11, " [C11] 1_007_20 Run from the Corpse-weeper!"));
	EventList.Add(FDebugEventStruct(     0,  0, "Hello[Unmovable Sovereign]"));
	EventList.Add(FDebugEventStruct(100800, 12, " [C12] 1_008_00 Arrive at the Inverted Forest"));
	EventList.Add(FDebugEventStruct(100810, 15, " [C15] 1_008_10 On the way through the Inverted Forest"));
	EventList.Add(FDebugEventStruct(100820, 15, " [C15] 1_008_20 Unmovable Sovereign"));
	EventList.Add(FDebugEventStruct(100830, 16, " [M16] 1_008_30 Conversation with Ozen"));
	EventList.Add(FDebugEventStruct(100840, 16, " [M16] 1_008_40 Conversation with Marulk"));
	EventList.Add(FDebugEventStruct(100850, 16, " [C16] 1_008_50 Riko's upbringing"));
	EventList.Add(FDebugEventStruct(     0,  0, "Hello[Survival Training]"));
	EventList.Add(FDebugEventStruct(100910, 18, " [M18] 1_009_10 Survival training"));
	EventList.Add(FDebugEventStruct(100920, 18, " [M18] 1_009_20 Old Man Zapo watching over(3rd day)"));
	EventList.Add(FDebugEventStruct(100930, 18, " [M18] 1_009_30 Old Man Zapo watching over(5th day)"));
	EventList.Add(FDebugEventStruct(100940, 18, " [M18] 1_009_40 Clear the survival training"));
	EventList.Add(FDebugEventStruct(100941, 16, " [M16] 1_009_41 Clear the survival training"));
	EventList.Add(FDebugEventStruct(100950, 16, " [C16] 1_009_50 The truth of the Abyss"));
	EventList.Add(FDebugEventStruct(     0,  0, "Hello[Epilogue]"));
	EventList.Add(FDebugEventStruct(101010, 16, " [M16] 1_010_10 epilogue"));
	EventList.Add(FDebugEventStruct(101011, 19, " [C19] 1_010_11 epilogue"));

	EventList.Add(FDebugEventStruct(     0,  0, "Deep[Prologue]"));
	EventList.Add(FDebugEventStruct(200100, 80, " [C80] 2_001_00 opening"));
	EventList.Add(FDebugEventStruct(200110, 80, " [C80] 2_001_10 Protagonist is introduced"));
	EventList.Add(FDebugEventStruct(200120, 80, " [C80] 2_001_20 Meeting the companions"));
	EventList.Add(FDebugEventStruct(200130, 80, " [M80] 2_001_30 Listen to the explanation of the town facilities"));
	EventList.Add(FDebugEventStruct(     0,  0, "Deep[Best Friend 1]"));
	EventList.Add(FDebugEventStruct(200210,  1, " [C01] 2_002_10 Spot a primeval creature"));
	EventList.Add(FDebugEventStruct(200220,  1, " [C01] 2_002_20 Raul nearly falls"));
	EventList.Add(FDebugEventStruct(     0,  0, "Deep[Best Friend 2]"));
	EventList.Add(FDebugEventStruct(200310, 80, " [M80] 2_003_10 Report the fall accident to Jiruo"));
	EventList.Add(FDebugEventStruct(200320,  8, " [C08] 2_003_20 Encounter with a dangerous primeval creature"));
	EventList.Add(FDebugEventStruct(200350,  8, " [M08] 2_003_50 Unexplored survival 1"));
	EventList.Add(FDebugEventStruct(200360,  8, " [M08] 2_003_60 Unexplored survival 2"));
	EventList.Add(FDebugEventStruct(200370,  8, " [M08] 2_003_70 Search party arrives"));
	EventList.Add(FDebugEventStruct(200380, 80, " [M80] 2_003_80 Return to the orphanage"));
	EventList.Add(FDebugEventStruct(200381, 80, " [M80] 2_003_81 Return to the orphanage/move"));
	EventList.Add(FDebugEventStruct(     0,  0, "Deep[Best Friend 3]"));
	EventList.Add(FDebugEventStruct(200410, 80, " [M80] 2_004_10 Search for materials with Tiare"));
	EventList.Add(FDebugEventStruct(200420,  3, " [M03] 2_004_20 Get materials with Tiare"));
	EventList.Add(FDebugEventStruct(200430, 80, " [M80] 2_004_30 Clear with Tiare"));
	EventList.Add(FDebugEventStruct(200431, 80, " [M80] 2_004_31 Clear with Tiare/move"));
	EventList.Add(FDebugEventStruct(     0,  0, "Deep[Best Friend 4]"));
	EventList.Add(FDebugEventStruct(200510, 80, " [M80] 2_005_10 Tiare is missing"));
	EventList.Add(FDebugEventStruct(200520,  4, " [M04] 2_005_20 Discover Tiare's Red Whistle"));
	EventList.Add(FDebugEventStruct(200530, 80, " [M80] 2_005_30 Return and talk to Jiruo"));
	EventList.Add(FDebugEventStruct(200531, 80, " [M80] 2_005_31 Return and talk to Jiruo/move"));
	EventList.Add(FDebugEventStruct(     0,  0, "Deep[Best Friend 5]"));
	EventList.Add(FDebugEventStruct(200610, 80, " [M80] 2_006_10 Accept the promotion to Blue Whistle"));
	EventList.Add(FDebugEventStruct(200611,  9, " [C09] 2_006_11 Accept the promotion to Blue Whistle/move"));
	EventList.Add(FDebugEventStruct(200620, 80, " [M80] 2_006_20 Achieve promotion to Blue Whistle"));
	EventList.Add(FDebugEventStruct(200630, 80, " [M80] 2_006_30 Promote to Blue Whistle"));
	EventList.Add(FDebugEventStruct(     0,  0, "Deep[Best Friend 6]"));
	EventList.Add(FDebugEventStruct(200710, 80, " [M80] 2_007_10 Primeval creature survey request"));
	EventList.Add(FDebugEventStruct(200711, 10, " [C10] 2_007_11 Decide to search for Tiare"));
	EventList.Add(FDebugEventStruct(200720, 11, " [C11] 2_007_20 Discover a primeval creature"));
	EventList.Add(FDebugEventStruct(200740, 80, " [M80] 2_007_40 Report on the creature and Tiare"));
	EventList.Add(FDebugEventStruct(200741, 80, " [M80] 2_007_41 Report on the creature and Tiare/move"));
	EventList.Add(FDebugEventStruct(200750, 80, " [M80] 2_007_50 Accept the promotion to Moon Whistle"));
	EventList.Add(FDebugEventStruct(200751, 19, " [C19] 2_007_51 Accept the promotion to Moon Whistle/move"));
	EventList.Add(FDebugEventStruct(200760, 80, " [M80] 2_007_60 Promote to Moon Whistle"));
	EventList.Add(FDebugEventStruct(200770, 22, " [C22] 2_007_70 Near miss with Riko and Reg"));
	EventList.Add(FDebugEventStruct(200780, 30, " [C30] 2_007_80 Nanachi's first appearance"));
	EventList.Add(FDebugEventStruct(200781, 80, " [M80] 2_007_81 Nanachi's first appearance/move"));
	EventList.Add(FDebugEventStruct(     0,  0, "Deep[Best Friend 7]"));
	EventList.Add(FDebugEventStruct(200810, 60, " [M60] 2_008_10 Accept the promotion to Black Whistle/Cave Raider Guild"));
	EventList.Add(FDebugEventStruct(200811, 38, " [C38] 2_008_11 Accept the promotion to Black Whistle/move"));
	EventList.Add(FDebugEventStruct(200820, 60, " [M60] 2_008_20 Promote to Black Whistle/Cave Raider Guild"));
	EventList.Add(FDebugEventStruct(200830, 39, " [M39] 2_008_30 Reunion with best friend Tiare"));
	EventList.Add(FDebugEventStruct(     0,  0, "Deep[Best Friend 8]"));
	EventList.Add(FDebugEventStruct(200910, 50, " [C50] 2_009_10 Final battle with Tiare"));
	EventList.Add(FDebugEventStruct(200923, 50, " [C50] 2_009_23 It was an eyeball"));
	EventList.Add(FDebugEventStruct(     0,  0, "Deep[Epilogue]"));
	EventList.Add(FDebugEventStruct(201010, 50, " [C50] 2_010_10 epilogue"));

	EventList.Add(FDebugEventStruct(     0,  0, "Subquest arc: Relic Collector"));
	EventList.Add(FDebugEventStruct(300110,  6, " [M06] 3_001_10 Find a collapsed person"));
	EventList.Add(FDebugEventStruct(300120,  6, " [M06] 3_001_20 Find the hired Cave Raider"));
	EventList.Add(FDebugEventStruct(300121, 80, " [M80] 3_001_21 Return to the orphanage"));
	EventList.Add(FDebugEventStruct(300210, 60, " [M60] 3_002_10 Accept Mio's medicinal herb request/ship"));
	EventList.Add(FDebugEventStruct(300220, 60, " [M60] 3_002_20 Mio's medicinal herb delivery/ship"));
	EventList.Add(FDebugEventStruct(300310, 60, " [M60] 3_003_10 Mio's Detchuanga situation/ship"));
	EventList.Add(FDebugEventStruct(300320, 60, " [M60] 3_003_20 Reunion with Detchuanga/Cave Raider Guild"));
	EventList.Add(FDebugEventStruct(300410, 25, " [M25] 3_004_10 Encounter with Detchuanga"));
	EventList.Add(FDebugEventStruct(300420, 33, " [M33] 3_004_20 Find Detchuanga's escort"));
	EventList.Add(FDebugEventStruct(     0,  0, "Subquest Relic Collector: Hidden"));
	EventList.Add(FDebugEventStruct(300450, 46, " [C46] 3_004_50 Showdown with Detchuanga"));
	EventList.Add(FDebugEventStruct(     0,  0, "Subquest [Mysterious Cave Raiding Party]"));
	EventList.Add(FDebugEventStruct(300510, 80, " [M80] 3_005_10 Accept a high-grade Relic recovery request"));
	EventList.Add(FDebugEventStruct(300610, 11, " [C11] 3_006_10 Find the requested Relic"));
	EventList.Add(FDebugEventStruct(300710, 80, " [M80] 3_007_10 Deliver the recovered Relic"));
	EventList.Add(FDebugEventStruct(     0,  0, "Subquest [Trap of the Abyss]"));
	EventList.Add(FDebugEventStruct(300910, 16, " [M16] 3_009_10 Accept a Moon Whistle Cave Raider search"));
	EventList.Add(FDebugEventStruct(301010, 28, " [M28] 3_010_10 Find the stranded Cave Raider"));
	EventList.Add(FDebugEventStruct(301020, 28, " [M28] 3_010_20 Hand the splint to the Cave Raider"));
	EventList.Add(FDebugEventStruct(301110, 16, " [M16] 3_011_10 Give the letter to Marulk"));
	EventList.Add(FDebugEventStruct(     0,  0, "Subquest [Cave Raider's Pride]"));
	EventList.Add(FDebugEventStruct(301210, 30, " [M30] 3_012_10 Find the attacked Black Whistle"));
	EventList.Add(FDebugEventStruct(301220, 30, " [M30] 3_012_20 Battle with the Orb Piercer"));
	EventList.Add(FDebugEventStruct(301320, 60, " [M60] 3_013_20 Deliver the Relic/Cave Raider Guild"));
	EventList.Add(FDebugEventStruct(     0,  0, "Subquest [Forgotten Item]"));
	EventList.Add(FDebugEventStruct(301410, 80, " [M80] 3_014_10 Forgotten-item retrieval request"));
	EventList.Add(FDebugEventStruct(301420,  5, " [M05] 3_014_20 After forgotten-item retrieval"));
	EventList.Add(FDebugEventStruct(301510, 80, " [M80] 3_015_10 Additional forgotten-item retrieval request"));
	EventList.Add(FDebugEventStruct(301520, 26, " [C26] 3_015_20 Crimson Splitjaw encounter"));
	EventList.Add(FDebugEventStruct(301610, 80, " [M80] 3_016_10 Forgotten-item retrieval report"));
	EventList.Add(FDebugEventStruct(     0,  0, "Subquest [A Certain Wish]"));
	EventList.Add(FDebugEventStruct(301710, 80, " [M80] 3_017_10 Accept a request to offer a Relic"));
	EventList.Add(FDebugEventStruct(301720,  6, " [C06] 3_017_20 Offer a Relic to the deceased"));
	EventList.Add(FDebugEventStruct(301730, 80, " [M80] 3_017_30 Report request completion"));
	EventList.Add(FDebugEventStruct(     0,  0, "Subquest [Poison Research]"));
	EventList.Add(FDebugEventStruct(301810, 60, " [M60] 3_018_10 Accept large sample order/Cave Raider Guild"));
	EventList.Add(FDebugEventStruct(301820, 60, " [M60] 3_018_20 Deliver a large quantity of samples/Cave Raider Guild"));
	EventList.Add(FDebugEventStruct(     0,  0, "Subquest [Legendary robot]"));
	EventList.Add(FDebugEventStruct(301960, 29, " [C29] 3_019_60 First encounter with the 3rd Layer interference device"));
	EventList.Add(FDebugEventStruct(301980, 41, " [C41] 3_019_80 First encounter with the 5th Layer interference device"));
	EventList.Add(FDebugEventStruct(     0,  0, "Subquest arc: Extreme Cold Survival"));
	EventList.Add(FDebugEventStruct(302010, 24, " [M24] 3_020_10 Eerie ground rumble"));
	EventList.Add(FDebugEventStruct(302020, 24, " [M24] 3_020_20 Trapped in the frigid area"));
//	EventList.Add(FDebugEventStruct(302030, 24, " [M24] 3_020_30 Rescue team in the extreme cold area"));
	EventList.Add(FDebugEventStruct(     0,  0, "Subquest arc: Scorching Survival"));
	EventList.Add(FDebugEventStruct(302110, 80, " [M80] 3_021_10 Accept the high-temperature region ecology survey"));
	EventList.Add(FDebugEventStruct(302120, 29, " [M29] 3_021_20 Eerie ground rumble"));
	EventList.Add(FDebugEventStruct(302130, 29, " [C29] 3_021_30 Trapped in the scorching area"));
	EventList.Add(FDebugEventStruct(302140, 29, " [M29] 3_021_40 Rescue team in the scorching area"));
	EventList.Add(FDebugEventStruct(     0,  0, "Subquest [Mail Balloon]"));
	EventList.Add(FDebugEventStruct(302210,  7, " [M07] 3_022_10 Discover a fallen Mail Balloon"));
	EventList.Add(FDebugEventStruct(302220, 60, " [M60] 3_022_20 Deliver the Mail Balloon letter/Cave Raider Guild"));
	EventList.Add(FDebugEventStruct(     0,  0, "Subquest arc: Move! Gondola"));
	EventList.Add(FDebugEventStruct(302310, 60, " [M60] 3_023_10 Accept Big Gondola request/Cave Raider Guild"));
	EventList.Add(FDebugEventStruct(302320,  4, " [M04] 3_023_20 Deliver Big Gondola parts"));
	EventList.Add(FDebugEventStruct(     0,  0, "Subquest [Ecology Survey]"));
	EventList.Add(FDebugEventStruct(302410, 60, " [M60] 3_024_10 Request an unexplored region survey/Cave Raider Guild"));
	EventList.Add(FDebugEventStruct(302420, 14, " [M14] 3_024_20 Ecological survey of the unexplored region ended"));
	EventList.Add(FDebugEventStruct(302430, 60, " [M60] 3_024_30 Unexplored region survey report/Cave Raider Guild"));
	EventList.Add(FDebugEventStruct(     0,  0, "Subquest [Legendary Recipe]"));
	EventList.Add(FDebugEventStruct(302610, 60, " [M60] 3_026_10 Legendary recipe/Cave Raider Guild"));
	EventList.Add(FDebugEventStruct(302620, 60, " [M60] 3_026_20 Legendary recipe tasting/Cave Raider Guild"));
	EventList.Add(FDebugEventStruct(     0,  0, "Subquest: Companions"));
	EventList.Add(FDebugEventStruct(302810, 80, " [M80] 3_028_10 Head-tail subjugation request"));
	EventList.Add(FDebugEventStruct(302820,  3, " [C03] 3_028_20 Attacked by a Head-tail"));
	EventList.Add(FDebugEventStruct(302840, 80, " [M80] 3_028_40 Head-tail subjugation report"));

	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Riko]"));
	EventList.Add(FDebugEventStruct(400110, 30, " [M30] 4_001_10 Encounter with the girl who got a stomachache"));
	EventList.Add(FDebugEventStruct(400210, 30, " [M30] 4_002_10 Give medicinal herbs to the girl"));
	EventList.Add(FDebugEventStruct(400310, 30, " [C30] 4_003_10 Riko talks about whistles"));
	EventList.Add(FDebugEventStruct(400510, 33, " [C33] 4_005_10 Passionate about primeval creatures"));
	EventList.Add(FDebugEventStruct(400410, 33, " [M33] 4_004_10 Speak passionately about Relics"));
	EventList.Add(FDebugEventStruct(400610, 37, " [M37] 4_006_10 Speak about the Abyss"));
	EventList.Add(FDebugEventStruct(400620, 37, " [C37] 4_006_20 Find Reg in the Unyielding Flower Garden"));
	EventList.Add(FDebugEventStruct(400720, 37, " [M37] 4_007_20 Riko's home cooking, part 1"));
	EventList.Add(FDebugEventStruct(400810, 33, " [M33] 4_008_10 Riko's home cooking, part 2"));
	EventList.Add(FDebugEventStruct(400910, 30, " [C30] 4_009_10 Riko's home cooking, part 3"));
	EventList.Add(FDebugEventStruct(401010, 30, " [C30] 4_010_10 Reencounter a deadly primeval creature"));
	EventList.Add(FDebugEventStruct(401030, 30, " [C30] 4_010_30 Discover Reg lying down"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Reg]"));
	EventList.Add(FDebugEventStruct(401110, 30, " [C30] 4_011_10 Encounter with the cloaked boy"));
	EventList.Add(FDebugEventStruct(401210, 30, " [M30] 4_012_10 Reg gets lost"));
	EventList.Add(FDebugEventStruct(401310, 30, " [M30] 4_013_10 Meal break with Reg"));
	EventList.Add(FDebugEventStruct(401410, 33, " [C33] 4_014_10 Attacked by a dangerous primeval creature"));
	EventList.Add(FDebugEventStruct(401510, 30, " [C30] 4_015_10 Rescue Riko from a primeval creature"));
	EventList.Add(FDebugEventStruct(401530, 30, " [M30] 4_015_30 Join up with Riko at Reg's request"));
	EventList.Add(FDebugEventStruct(401540, 30, " [C30] 4_015_40 Guide to the collapsed Reg"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Nanachi]"));
	EventList.Add(FDebugEventStruct(401610, 30, " [M30] 4_016_10 Collapse near death/before"));
	EventList.Add(FDebugEventStruct(401611, 31, " [C31] 4_016_10 Collapse near death/after"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character Quest arc: Request from Nanachi"));
	EventList.Add(FDebugEventStruct(401710, 31, " [M31] 4_017_10 Asked by Nanachi for materials"));
	EventList.Add(FDebugEventStruct(401720, 31, " [M31] 4_017_20 Give materials to Nanachi"));
	EventList.Add(FDebugEventStruct(401730, 31, " [M31] 4_017_30 Random errand"));
	EventList.Add(FDebugEventStruct(401740, 31, " [M31] 4_017_40 Clear random errand"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character Quest arc: A Meal for Nanachi"));
	EventList.Add(FDebugEventStruct(401810, 31, " [M31] 4_018_10 A meal for Nanachi"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Seeker Camp 1]"));
	EventList.Add(FDebugEventStruct(401910, 15, " [C15] 4_019_10 Encounter with a stronger creature 1"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Seeker Camp 2]"));
	EventList.Add(FDebugEventStruct(402010, 15, " [C15] 4_020_10 Encounter with a stronger creature 2"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Seeker Camp 3]"));
	EventList.Add(FDebugEventStruct(402110, 16, " [M16] 4_021_10 Face-to-face with Ozen"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character Quest arc: Seeker Camp 4, 5"));
	EventList.Add(FDebugEventStruct(402210, 16, " [M16] 4_022_10 Search for an antidote with Marulk"));
	EventList.Add(FDebugEventStruct(402220, 18, " [M18] 4_022_20 On the way to the flower field with Marulk"));
	EventList.Add(FDebugEventStruct(402310, 18, " [C18] 4_023_10 Find the flower field"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Seeker Camp 6]"));
	EventList.Add(FDebugEventStruct(402410, 16, " [M16] 4_024_10 Battle with Ozen"));
	EventList.Add(FDebugEventStruct(402411, 19, " [C19] 4_024_10 Battle with Ozen"));
	EventList.Add(FDebugEventStruct(402420, 16, " [M16] 4_024_20 Lost the battle to Ozen"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Front Base]"));
	EventList.Add(FDebugEventStruct(402500, 48, " [M48] 4_025_00 After obtaining the White Whistle"));
	EventList.Add(FDebugEventStruct(402510, 49, " [M49] 4_025_10 Meeting with Bondrewd"));
	EventList.Add(FDebugEventStruct(402520, 49, " [M49] 4_025_20 Talk to Prushka"));
	EventList.Add(FDebugEventStruct(402610, 49, " [C49] 4_026_10 Hand over Bondrewd's requested item"));
	EventList.Add(FDebugEventStruct(402630, 49, " [M49] 4_026_30 Bondrewd battle end"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character Quest arc: Black Whistle Habo"));
	EventList.Add(FDebugEventStruct(402710, 60, " [M60] 4_027_10 Hablog White Whistle talk/Laffi"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [White Whistle Enthusiast]"));
	EventList.Add(FDebugEventStruct(402810, 60, " [M60] 4_028_10 Hablog White Whistle talk again/Laffi"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character Quest arc: Letter to Laffi"));
	EventList.Add(FDebugEventStruct(402910, 14, " [M14] 4_029_10 Entrusted with a letter by Hablog"));
	EventList.Add(FDebugEventStruct(402920, 60, " [M60] 4_029_20 Habo's letter to Laffi/Laffi"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Laffi 1]"));
	EventList.Add(FDebugEventStruct(403010, 60, " [M60] 4_030_10 store opening10Anniversary event preparations/Laffi"));
	EventList.Add(FDebugEventStruct(403020, 60, " [M60] 4_030_20 store opening10Anniversary/Laffi"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Laffi 2]"));
	EventList.Add(FDebugEventStruct(403110, 60, " [M60] 4_031_10 Letter to Uncle Habo/Laffi"));
	EventList.Add(FDebugEventStruct(403120, 16, " [M16] 4_031_20 Letter contents"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Laffi 3]"));
	EventList.Add(FDebugEventStruct(403210, 60, " [M60] 4_032_10 Spice delivery/Laffi"));
	EventList.Add(FDebugEventStruct(403220, 16, " [M16] 4_032_20 Delivery complete"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Laffi 4]"));
	EventList.Add(FDebugEventStruct(403310, 60, " [M60] 4_033_10 Trouble occurs/Laffi"));
	EventList.Add(FDebugEventStruct(403320, 60, " [M60] 4_033_20 Trouble resolved/Laffi"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Laffi 5]"));
	EventList.Add(FDebugEventStruct(403410, 60, " [M60] 4_034_10 Spirit of hospitality/Laffi"));
	EventList.Add(FDebugEventStruct(403420, 60, " [M60] 4_034_20 Mio's shop visit/Laffi"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character Quest arc: Orphanage Anniversary"));
	EventList.Add(FDebugEventStruct(403510, 80, " [M80] 4_035_10 Birth Festival preparations"));
	EventList.Add(FDebugEventStruct(403520, 80, " [M80] 4_035_20 Birth Festival held"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Master and Disciple]"));
	EventList.Add(FDebugEventStruct(403610, 80, " [M80] 4_036_10 Jiruo accompanies the cave raid"));
	EventList.Add(FDebugEventStruct(403620,  5, " [C05] 4_036_20 Jiruo evaluates cave raiding"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character Quest arc: My Master Lyza"));
	EventList.Add(FDebugEventStruct(403710, 80, " [M80] 4_037_10 Listen to Lyza's story"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character Quest arc: A Certain Girl's Story"));
	EventList.Add(FDebugEventStruct(403810, 80, " [M80] 4_038_10 Listen to Riko's story"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [To Ozen]"));
	EventList.Add(FDebugEventStruct(403910, 80, " [M80] 4_039_10 Accompany to Seeker Camp"));
	EventList.Add(FDebugEventStruct(403920, 16, " [M16] 4_039_20 Face-to-face together with Jiruo"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Nat]"));
	EventList.Add(FDebugEventStruct(404010, 80, " [M80] 4_040_10 Helping Nat"));
	EventList.Add(FDebugEventStruct(404020,  4, " [M04] 4_040_20 1st checkpoint"));
	EventList.Add(FDebugEventStruct(404110,  7, " [M07] 4_041_10 2nd checkpoint"));
	EventList.Add(FDebugEventStruct(404210,  6, " [M06] 4_042_10 3rd checkpoint"));
	EventList.Add(FDebugEventStruct(404220, 80, " [M80] 4_042_20 Return to the orphanage"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Shiggy]"));
	EventList.Add(FDebugEventStruct(404310, 80, " [M80] 4_043_10 Primeval creature survey request"));
	EventList.Add(FDebugEventStruct(404320, 80, " [M80] 4_043_20 Primeval creature report"));
	EventList.Add(FDebugEventStruct(404410, 80, " [M80] 4_044_10 Relic survey request"));
	EventList.Add(FDebugEventStruct(404420, 80, " [M80] 4_044_20 Relic Report"));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Kiyui]"));
	EventList.Add(FDebugEventStruct(404610, 80, " [M80] 4_046_10 Talk to Kiyui"));
	EventList.Add(FDebugEventStruct(404810, 80, " [M80] 4_048_10 Give an item to Kiwi."));
	EventList.Add(FDebugEventStruct(     0,  0, "Character quest [Mio]"));
	EventList.Add(FDebugEventStruct(404910, 60, " [M60] 4_049_10 Tell heroic tales to Mio"));
	EventList.Add(FDebugEventStruct(405010, 60, " [M60] 4_050_10 Teach Mio Abyss cooking"));

	FDebugEventStruct EventTitle = EventList[0];
	List.Empty();
	for(int i = 0 ; i < EventList.Num() ; ++ i)
	{
		int EventNo = EventList[i].EventNo;

		if((MapNo == 0 || MapNo == EventList[i].MapNo) && (false
			|| (HelloOnly && EventNo >= 100000 && EventNo <= 199999)
			|| (DeepOnly  && EventNo >= 200000 && EventNo <= 299999)
			|| (SubOnly   && EventNo >= 300000 && EventNo <= 399999)
			|| (CharaOnly && EventNo >= 400000 && EventNo <= 499999)
		)) {
			if(EventTitle.MapNo == 0) List.Add(EventTitle);
			List.Add(EventList[i]);
		}

		EventTitle = EventList[i];
	}
}

/** Event setup */
UFUNCTION(Category = "AS Widget")
void DebugExecEvent(const int PlayMapNo, const bool bFlagOnly = false)
{
	auto GI = UMIAGameInstance::GetGameInstance();
	const auto DebugFlag = UMIASingletonObject::GetInstance().DebugFlag;
	int EventNo = GI.PlayEventNo = DebugFlag.EventNo;
	bool bIsAbyss = IsMapOfAbyss(PlayMapNo);

	// Patch2 Deeparc unlocked from the start
//	if(!GI.bIsHelloMode) GI.bReleasedDeep = true;

	if(DebugFlag.EventNo == 1 || DebugFlag.EventNo >= 300000)
	{
		// Mark all tutorials as read
		auto List = MIADatabase::GetTutorialList();
		for( const int ID : List)
		{
			GI.SetTutorialFlag(ID);
		}
	}

	// Bit flags are allfalse
	for(int i = 0 ; i < int(EEventFlag::ENUM_MAX) ; ++ i)
	{
		SetEvFlag(EEventFlag(i), false);
	}
	// All events already cleared
	if(EventNo >= 300110)
	{
		int Start = int(EEventValue::SUB_RELIC_COLLECTOR_1);
		int End   = int(EEventValue::CLEARED_QUEST_COUNT);
		for(int i = Start ; i < End ; ++ i)
		{
			SetEvVal(EEventValue(i), -1);
		}
	}
	SetEvVal(EEventValue::CHR_SHIGGY_1_QUEST_NO, 0);
	SetEvVal(EEventValue::CHR_SHIGGY_2_QUEST_NO, 0);
	SetEvVal(EEventValue::CHR_NANACHI_QUEST_NO , 0);
	SetEvVal(EEventValue::RANDOM_MAP_30, 3);
	SetEvVal(EEventValue::ETC_301520_BENI, -1);

	if(DebugFlag.PlayCount > 1) GI.PlayCount = DebugFlag.PlayCount;

	// Helloarc
	if(EventNo < 200000)
	{
		SetEventNo(EventNo);
		// Make Reg a supporter
		if(EventNo >= 100451) AddEventSupporter(2);

		// Quest: Assignment from Jiruo
		const int TakedNum  = PlayMapNo == 1 ? 0 : PlayMapNo == 4 ? 5 : PlayMapNo == 2 ? 9 : 0;
		SetMainQuest( 1, 100210, 100242, 10 - TakedNum);
		for(int i = 0 ; i < TakedNum ; ++ i) BitSetEvVal(EEventValue::HELLO_MINING, i);
		// Quest: Defeat Man-toyer
		SetMainQuest( 2, 100332, 100332);
		// Quest: Eternal Fortunes
		SetMainQuest( 3, 100332, 100332);
		// MIA_1_005_10Edge of the Abyss
		if(EventNo >= 100510)
		{
			// Accept quest: 1st Layer Journey 1
			SetMainQuest( 4, true);
			// Accept quest: 1st Layer Journey 2
			SetMainQuest( 5, true);
			// Accept quest: 1st Layer Journey 3
			SetMainQuest( 6, EventNo >= 100620);
		}
		// MIA_1_006_40Encounter with Black Whistle Hablog
		if(EventNo >= 100640)
		{
			// Accept quest: 1st Layer Journey 4
			SetMainQuest( 7, EventNo >= 100720);
		}
		// MIA_1_007_20Run from the Corpse-weeper!
		if(EventNo >= 100720)
		{
			// Accept quest: 2nd Layer Journey 1
			SetMainQuest( 8, true);
			// Accept quest: 2nd Layer Journey 2
			SetMainQuest( 9, EventNo >= 100810);
		}
		// MIA_1_008_10On the way through the Inverted Forest
		if(EventNo >= 100810)
		{
			// Accept quest: 2nd Layer Journey 3
			SetMainQuest(10, true);
			// Accept quest: 2nd Layer Journey 4
			SetMainQuest(11, EventNo >=  100830);
		}
		// Accept quest: Edge of the Abyss
		SetMainQuest(12, 100910, 100920-1);
		// Accept quest: Survival Training 1 through Survival Training 4
		for(int i = 13 ; i <= 16 ; ++ i) SetMainQuest(i, 100920, 100930-1);
		// Accept quest: Survival Training 5 through Survival Training 8
		for(int i = 17 ; i <= 20 ; ++ i) SetMainQuest(i, 100930, 100940-1);
		// Accept quest: Survival Training 9 to Survival Training 10
		for(int i = 21 ; i <= 22 ; ++ i) SetMainQuest(i, 100940, 100950-1);
	}
	// Deeparc
	else if(EventNo < 300000)
	{
		SetEventNo(EventNo);
			 if(EventNo < 200130) SetWhistle(EWhistleRank::WR_Bell);
		else if(EventNo < 200640) SetWhistle(EWhistleRank::WR_Red);
		else if(EventNo < 200770) SetWhistle(EWhistleRank::WR_Blue);
		else if(EventNo < 200830) SetWhistle(EWhistleRank::WR_Moon);
		else if(EventNo < 201010) SetWhistle(EWhistleRank::WR_Black);
		else					  SetWhistle(EWhistleRank::WR_White);

		// MIA_2_003_60Survival in an unexplored area, part 2 upper exit already surveyed
		if(EventNo >= 200360) BitSetEvVal(EEventValue::DEEP_RESEARCH_EXIT, 0);
		// MIA_2_003_70Search party arrives at the unexplored area, lower exit already surveyed
		if(EventNo >= 200370) BitSetEvVal(EEventValue::DEEP_RESEARCH_EXIT, 1);
		// MIA_2_004_31"Clear the request together with Tiare" (Move)
		if(EventNo >= 200431) SetMainQuest(40, EventNo > 200431);
		// MIA_3_001Relic Collector: Part 1 cleared
		// MIA_4_040"Nat" already cleared
		if(EventNo >= 200410)
		{
			EvCleared(EEventValue::SUB_RELIC_COLLECTOR_1);
			EvCleared(EEventValue::CHR_NAT);
		}
		// MIA_4_035"Orphanage Anniversary" already cleared
		if(EventNo >= 200510) EvCleared(EEventValue::CHR_ANNIVERSARY);
		// MIA_3_002"Relic Collector 2" already cleared
		// MIA_3_003"Relic Collector 3" already cleared
		if(EventNo >= 200610)
		{
			EvCleared(EEventValue::SUB_RELIC_COLLECTOR_2);
			EvCleared(EEventValue::SUB_RELIC_COLLECTOR_3);
		}
		// MIA_3_019Start: Legendary robot (interference device)
		if(EventNo == 200611) SetEvVal(EEventValue::SUB_LEGENDARY_ROBOT, 1);
		// MIA_3_019"Legendary robot (interference device)" already cleared
		if(EventNo >= 200620) EvCleared(EEventValue::SUB_LEGENDARY_ROBOT);
		// MIA_4_021Seeker Camp 3 cleared
		if(EventNo >= 200750) EvCleared(EEventValue::CHR_MONITORING_BASE_3);
		// Defeated Interference Device 2
		if(EventNo >= 200760) SetEvFlag(EEventFlag::DEFEAT_ENEMY_1610);
		// MIA_3_004"Relic Collector 4" already cleared
		if(EventNo >= 200810) EvCleared(EEventValue::SUB_RELIC_COLLECTOR_4);
		// Defeated Interference Device 3
		if(EventNo >= 200820) SetEvFlag(EEventFlag::DEFEAT_ENEMY_1620);
		// Defeated Interference Device 4
		if(EventNo >= 200830) SetEvFlag(EEventFlag::DEFEAT_ENEMY_1630);
		// MIA_4_025"Frontline Base 1 and 2" already cleared
		if(EventNo >= 200910) SetEvVal(EEventValue::CHR_FRONT_BASE, 6);
		// MIA_2_009_23It was an eyeball
		if(EventNo == 200923) GI.PlayCount = 2;

		if(EventNo >= 200741)
		{
			EvCleared(EEventValue::CHR_MONITORING_BASE_1);
			EvCleared(EEventValue::CHR_MONITORING_BASE_2);
			EvCleared(EEventValue::CHR_MONITORING_BASE_3);
		}

		// Quest: Preparation Before Cave Raiding
		SetMainQuest(30, 200130, 200210-1);
		// Quest: Into the Abyss
		SetMainQuest(31, 200210, 200220-1);
		// Quest: Cave Raiding the Abyss Gate
		SetMainQuest(32, 200220, 200310-1);
		// Quest: Sad Report
		SetMainQuest(33, 200310, 200320-1);
		// Quest: Unexplored Area Survey
		SetMainQuest(34, 200320, 200381-1);
		// Quest: Escape from the Unexplored Area 1
		SetMainQuest(35, 200350, 200360-1);
		// Quest: Escape from the Unexplored Area 2
		SetMainQuest(36, 200360, 200370-1);
		// Quest: Escape from the Unexplored Area 3
		SetMainQuest(37, 200370, 200380-1);
		// Quest: 1st Layer Investigation
		if(EventNo >= 200381) SetMainQuest(38, GetEvVal(EEventValue::SUB_RELIC_COLLECTOR_1) != 0);
		// Quest: Material Group Search
		SetMainQuest(39, 200420, 200430);
		// Quest: Search for Tiare
		SetMainQuest(41, 200520, 200530);
		// Quest: Blue Whistle Trial
		SetMainQuest(42, 200620, 200620);
		// Quest: 2nd Layer Survey
		SetMainQuest(44, 200711, 200740);
		// Quest: 2nd Layer Investigation
		if(EventNo >= 200741) SetMainQuest(45, EventNo >= 200750 || IsEvCleared(EEventValue::CHR_MONITORING_BASE_2));
		// Quest: Moon Whistle Trial
		SetMainQuest(47, 200751, 200760);
		// Accept quest: Black Whistle Trial
		SetMainQuest(50, 200811, 200820);
	}
	else
	{
		switch(EventNo)
		{
			// MIA_3_001_21Return to the orphanage
			case 300121:
				IncEvVal(EEventValue::SUB_RELIC_COLLECTOR_1);
				SetEvVal(EEventValue::CHR_NAT, 0);
			// MIA_3_001_20Find the hired Cave Raider
			case 300120:
				IncEvVal(EEventValue::SUB_RELIC_COLLECTOR_1);
				if(EventNo == 300120) SetupQuest(54);
			// MIA_3_001_10Find a collapsed person
			case 300110:
				IncEvVal(EEventValue::SUB_RELIC_COLLECTOR_1);
				SetEvVal(EEventValue::SUB_RELIC_COLLECTOR_2, 0);
				SetEvVal(EEventValue::SUB_RELIC_COLLECTOR_3, 0);
				SetEvVal(EEventValue::CHR_NAT, 0);
				SetMainQuest(38, EventNo != 300110);
				SetEventNo(200381);
				break;

			// MIA_3_002_20Turn in the medicinal herbs Mio requested
			case 300220:
				IncEvVal(EEventValue::SUB_RELIC_COLLECTOR_2);
				SetMainQuest(55, SubValue: 0);
			// MIA_3_002_10Accept Mio's request to obtain medicinal herbs
			case 300210:
				IncEvVal(EEventValue::SUB_RELIC_COLLECTOR_2);
				SetEvVal(EEventValue::SUB_RELIC_COLLECTOR_3, 0);
				SetEventNo(200531);
				break;

			// MIA_3_003_20Reunion with Detchuanga
			case 300320:
				IncEvVal(EEventValue::SUB_RELIC_COLLECTOR_3);
			// MIA_3_003_10Ask Mio about Detchuanga's situation
			case 300310:
				IncEvVal(EEventValue::SUB_RELIC_COLLECTOR_3);
				SetEventNo(200531);
				break;

			// MIA_3_004_20Find Detchuanga's escort
			case 300420:
				IncEvVal(EEventValue::SUB_RELIC_COLLECTOR_4);
			// MIA_3_004_10Encounter with Detchuanga in the Abyss
			case 300410:
				IncEvVal(EEventValue::SUB_RELIC_COLLECTOR_4);
				SetWhistle(EWhistleRank::WR_Moon);
				SetEventNo(EventNo == 300410 ? 200780 : 200781);
				break;

			// MIA_3_004_50Showdown with Detchuanga
			case 300450:
			{
				IncEvVal(EEventValue::SUB_RELIC_COLLECTOR_S);
				SetWhistle(EWhistleRank::WR_White);
				SetEventNo(201010);
				if(GI.PlayCount < 2) GI.PlayCount = 2;
				break;
			}

			// MIA_3_007_10Deliver the recovered Relic
			case 300710:
				IncEvVal(EEventValue::SUB_CAVE_RAIDER);
				IncEvVal(EEventValue::SUB_CAVE_RAIDER);
			// MIA_3_006_10Find the requested recovery Relic
			case 300610:
				IncEvVal(EEventValue::SUB_CAVE_RAIDER);
				SetMainQuest(59, EventNo == 300710);
			// MIA_3_005_10Accept a high-grade Relic recovery request
			case 300510:
				IncEvVal(EEventValue::SUB_CAVE_RAIDER);
				SetWhistle(EWhistleRank::WR_Blue);
				break;

			// MIA_3_011_10Give the letter to Marulk
			case 301110:
				IncEvVal(EEventValue::SUB_ABYSSAL_TRAP);
			// MIA_3_010_20Hand the splint to the Cave Raider
			case 301020:
				IncEvVal(EEventValue::SUB_ABYSSAL_TRAP);
				SetMainQuest(61, SubValue: 0);
			// MIA_3_010_10Find the stranded Moon Whistle Cave Raider
			case 301010:
				IncEvVal(EEventValue::SUB_ABYSSAL_TRAP);
				if(EventNo <= 301020) SetMainQuest(60, false);
			// MIA_3_009_10Accept a search request for a Moon Whistle Cave Raider
			case 300910:
				IncEvVal(EEventValue::SUB_ABYSSAL_TRAP);
				SetWhistle(EWhistleRank::WR_Moon);
				break;

			// MIA_3_013_20Deliver the entrusted Relic
			case 301320:
				IncEvVal(EEventValue::SUB_EXPLORERS_PRIDE);
				IncEvVal(EEventValue::SUB_EXPLORERS_PRIDE);
				MIAStatus::PlayerAddItem(3039, 1, false);
				SetMainQuest(71, false);
			// MIA_3_012_20Battle with the Orb Piercer
			case 301220:
				IncEvVal(EEventValue::SUB_EXPLORERS_PRIDE);
			// MIA_3_012_10Find the attacked Black Whistle
			case 301210:
				IncEvVal(EEventValue::SUB_EXPLORERS_PRIDE);
				SetWhistle(EWhistleRank::WR_Black);
				break;

			// MIA_3_016_10Forgotten-item retrieval report
			case 301610:
				IncEvVal(EEventValue::SUB_LOST_AND_FOUND);
				IncEvVal(EEventValue::ETC_301520_BENI);
				if(EventNo == 301610) SetMainQuest(64, SubValue: 0);
			// MIA_3_015_20Crimson splitjaw encounter
			case 301520:
				IncEvVal(EEventValue::SUB_LOST_AND_FOUND);
				IncEvVal(EEventValue::ETC_301520_BENI);
				if(EventNo == 301520) SetMainQuest(64, false);
				SetMainQuest(63, true);
			// MIA_3_015_10Additional forgotten-item retrieval request
			case 301510:
				IncEvVal(EEventValue::SUB_LOST_AND_FOUND);
				if(EventNo == 301510) SetMainQuest(63, SubValue: 0);
			// MIA_3_014_20After lost item recovery
			case 301420:
				IncEvVal(EEventValue::SUB_LOST_AND_FOUND);
				if(EventNo == 301420) SetMainQuest(63, false);
			// MIA_3_014_10Forgotten-item retrieval request
			case 301410:
				IncEvVal(EEventValue::SUB_LOST_AND_FOUND);
				IncEvVal(EEventValue::SUB_LOST_AND_FOUND);
				SetWhistle(EWhistleRank::WR_Moon);
				break;

			// MIA_3_017_30Report request completion
			case 301730:
				IncEvVal(EEventValue::SUB_WISH);
			// MIA_3_017_20Offer a Relic to the deceased
			case 301720:
				IncEvVal(EEventValue::SUB_WISH);
			// MIA_3_017_10Accept a request to offer a Relic
			case 301710:
				IncEvVal(EEventValue::SUB_WISH);
				if(EventNo == 301720) MIAStatus::PlayerAddItem(4907, 1, false);
				SetMainQuest(53, 301720, 301730);
				break;

			// MIA_3_018_20Deliver a large quantity of samples
			case 301820:
				IncEvVal(EEventValue::SUB_POISON_RESEARCH);
				SetupQuest(69, true);
			// MIA_3_018_10Accept request to collect a large amount of samples
			case 301810:
				IncEvVal(EEventValue::SUB_POISON_RESEARCH);
				SetWhistle(EWhistleRank::WR_Black);
				break;

			// MIA_3_019_60First encounter with the 3rd Layer interference device
			case 301960:
				SetWhistle(EWhistleRank::WR_Moon);
				SetEvVal(EEventValue::SUB_RELIC_COLLECTOR_4, 1);
				SetEventNo(200780);
				break;
			// MIA_3_019_80First encounter with the 5th Layer interference device
			case 301980:
				SetWhistle(EWhistleRank::WR_Black);
				SetEvFlag(EEventFlag::DEFEAT_ENEMY_1620);
				break;

			// MIA_3_020_30Rescue team arrives at the extreme cold area
			case 302030:
				IncEvVal(EEventValue::SUB_FRIGID_SURVIVAL);
				SetMainQuest(67, SubValue: 1);
			// MIA_3_020_20Trapped in the frigid area
			case 302020:
				IncEvVal(EEventValue::SUB_FRIGID_SURVIVAL);
			// MIA_3_020_10Eerie earth rumble (extreme cold version)
			case 302010:
				IncEvVal(EEventValue::SUB_FRIGID_SURVIVAL);
				SetWhistle(EWhistleRank::WR_Moon);
				break;

			// MIA_3_021_40Rescue team arrives at the scorching area
			case 302140:
				IncEvVal(EEventValue::SUB_BURNING_SURVIVAL);
				SetMainQuest(66, SubValue: 1);
			// MIA_3_021_30Trapped in the scorching area
			case 302130:
				IncEvVal(EEventValue::SUB_BURNING_SURVIVAL);
			// MIA_3_021_20Ominous earth rumble (scorching version)
			case 302120:
				IncEvVal(EEventValue::SUB_BURNING_SURVIVAL);
				SetMainQuest(65, false);
			// MIA_3_021_10Accept the high-temperature region ecology survey
			case 302110:
				IncEvVal(EEventValue::SUB_BURNING_SURVIVAL);
				SetWhistle(EWhistleRank::WR_Moon);
				break;

			// MIA_3_022_20Deliver the Mail Balloon letter to the Cave Raider Guild
			case 302220:
				IncEvVal(EEventValue::SUB_TELEGRAM_SHIP);
				SetMainQuest(57, false);
				MIAStatus::PlayerAddItem(4906, 1, false);
			// MIA_3_022_10Discover a fallen Mail Balloon
			case 302210:
				IncEvVal(EEventValue::SUB_TELEGRAM_SHIP);
				SetEventNo(200531);
				break;

			// MIA_3_023_20Deliver repair parts to the Big Gondola
			case 302320:
				IncEvVal(EEventValue::SUB_MOVE_GONDOLA);
				SetMainQuest(56, false);
				MIAStatus::PlayerAddItem(4900, 1, false);
			// MIA_3_023_10Accept request to deliver Big Gondola parts
			case 302310:
				IncEvVal(EEventValue::SUB_MOVE_GONDOLA);
				SetEventNo(200531);
				break;

			// MIA_3_024_30Report on the ecological survey of the unexplored region
			case 302430:
				IncEvVal(EEventValue::SUB_BIOLOGICAL_RESEARCH);
				if(EventNo == 302430) SetMainQuest(58, SubValue: 0);
			// MIA_3_024_20Ecological survey of the unexplored region ended
			case 302420:
				IncEvVal(EEventValue::SUB_BIOLOGICAL_RESEARCH);
				if(EventNo == 302420) SetMainQuest(58, false);
			// MIA_3_024_10Requested to survey the unexplored area
			case 302410:
				IncEvVal(EEventValue::SUB_BIOLOGICAL_RESEARCH);
				SetWhistle(EWhistleRank::WR_Blue);
				break;

			// MIA_3_026_20Legendary recipe tasting
			case 302620:
				IncEvVal(EEventValue::SUB_LEGENDARY_RECIPE);
				SetMainQuest(70, SubValue: 0);
			// MIA_3_026_10Legendary recipe
			case 302610:
				IncEvVal(EEventValue::SUB_LEGENDARY_RECIPE);
				IncEvVal(EEventValue::SUB_LEGENDARY_RECIPE);
				SetWhistle(EWhistleRank::WR_Black);
				break;

			// MIA_3_028_40Report defeating the Head-tail
			case 302840:
				IncEvVal(EEventValue::SUB_FRIEND);
				IncEvVal(EEventValue::SUB_FRIEND);
			// MIA_3_028_20Cave Raider attacked by a Head-tail
			case 302820:
				IncEvVal(EEventValue::SUB_FRIEND);
				SetMainQuest(68, EventNo == 302840);
			// MIA_3_028_10Accept request to defeat a Head-tail
			case 302810:
				IncEvVal(EEventValue::SUB_FRIEND);
				SetWhistle(EWhistleRank::WR_Moon);
				break;

			// MIA_4_010_30Find Reg collapsed
			case 401030:
				IncEvVal(EEventValue::CHR_RIKO);
				IncEvVal(EEventValue::CHR_RIKO);
			// MIA_4_010_10Reencounter a deadly primeval creature
			case 401010:
				IncEvVal(EEventValue::CHR_RIKO);
			// MIA_4_009_10Riko's home cooking, part 3
			case 400910:
				IncEvVal(EEventValue::CHR_RIKO);
			// MIA_4_008_10Riko's home cooking 2
			case 400810:
				IncEvVal(EEventValue::CHR_RIKO);
				if(EventNo <= 401030) SetMainQuest(87, false);
				SetMainQuest(86, true);
			// MIA_4_007_20Riko's home cooking, part 1
			case 400720:
				IncEvVal(EEventValue::CHR_RIKO);
				IncEvVal(EEventValue::CHR_RIKO);
				if(EventNo == 400720) SetMainQuest(86, SubValue: 0);
				SetMainQuest(82, true);
			// MIA_4_006_20Find Reg in the Unyielding Flower Garden
			case 400620:
				IncEvVal(EEventValue::CHR_RIKO);
			// MIA_4_006_10Riko speaks passionately about the Abyss
			case 400610:
				IncEvVal(EEventValue::CHR_RIKO);
			// MIA_4_004_10Riko speaks passionately about Relics
			case 400410:
				IncEvVal(EEventValue::CHR_RIKO);
			// MIA_4_005_10Riko talks passionately about primeval creatures
			case 400510:
				IncEvVal(EEventValue::CHR_RIKO);
			// MIA_4_003_10Riko talks passionately about whistles
			case 400310:
				IncEvVal(EEventValue::CHR_RIKO);
				if(EventNo <= 400710) SetMainQuest(82, false);
				SetMainQuest(81, true);
			// MIA_4_002_10Hand medicinal grass to the girl
			case 400210:
				IncEvVal(EEventValue::CHR_RIKO);
				if(EventNo == 400210) SetMainQuest(81, SubValue: 0);
			// MIA_4_001_10Encounter with the girl who got a stomachache
			case 400110:
				IncEvVal(EEventValue::CHR_RIKO);
				SetWhistle(EWhistleRank::WR_Moon);
				SetEventNo(200781);
				if(false
					|| (EventNo >= 400310 && EventNo <= 400710)
					|| (EventNo >= 400810 && EventNo <= 401050)
				) AddEventSupporter(1);
				break;

			// MIA_4_015_40Guide to the collapsed Reg
			case 401540:
				IncEvVal(EEventValue::CHR_REG);
				if(EventNo <= 401540) SetMainQuest(97, SubValue: 0);
				SetMainQuest(96, true);
			// MIA_4_015_30Join up with Riko at Reg's request
			case 401530:
				IncEvVal(EEventValue::CHR_REG);
				if(EventNo == 401530) SetMainQuest(96, false);
				SetMainQuest(95, true);
			// MIA_4_015_20Battle with some primeval creature ended
			case 401520:
				IncEvVal(EEventValue::CHR_REG);
			// MIA_4_015_10"Rescue Riko from a primeval creature"
			case 401510:
				IncEvVal(EEventValue::CHR_REG);
				if(EventNo == 401510) SetMainQuest(95, false);
				SetMainQuest(94, true);
			// MIA_4_014_20Battle with the primeval creatures ended
			case 401420:
				IncEvVal(EEventValue::CHR_REG);
			// MIA_4_014_10"Attacked by a dangerous primeval creature"
			case 401410:
				IncEvVal(EEventValue::CHR_REG);
				if(EventNo == 401410) SetMainQuest(94, false);
				SetMainQuest(92, true);
			// MIA_4_013_10Meal break with Reg
			case 401310:
				IncEvVal(EEventValue::CHR_REG);
			// MIA_4_012_10Reg gets lost
			case 401210:
				IncEvVal(EEventValue::CHR_REG);
				if(EventNo <= 401310) SetMainQuest(92, false);
			// MIA_4_011_10Encounter with the cloaked boy
			case 401110:
				IncEvVal(EEventValue::CHR_REG);
				SetWhistle(EWhistleRank::WR_Moon);
				SetEventNo(200781);
				if(EventNo >= 401210 && EventNo <= 401520) AddEventSupporter(2);
				if(EventNo >= 401540) AddEventSupporter(1);
				break;

			// MIA_4_016_10The protagonist collapses near death, second half
			case 401611:
				IncEvVal(EEventValue::CHR_NANACHI);
				IncEvVal(EEventValue::CHR_NANACHI);
			// MIA_4_016_10The protagonist collapses near death, first half
			case 401610:
				IncEvVal(EEventValue::CHR_NANACHI);
				SetWhistle(EWhistleRank::WR_Moon);
				// Smoked fish (Nanachi: low rating)
				MIAStatus::PlayerAddItem(6230, 1, false);
				// Riko Bomb(Nanachi: medium rating)
				MIAStatus::PlayerAddItem(6010, 1, false);
				// Miso soup (Nanachi: high rating)
				MIAStatus::PlayerAddItem(6020, 1, false);
				break;

			// MIA_4_017_40Clear the randomly occurring Nanachi errand
			case 401740:
				IncEvVal(EEventValue::CHR_NANACHI_REQUEST);
				SetMainQuest(134, SubValue: 0);
			// MIA_4_017_30Randomly occurring Nanachi errand
			case 401730:
				IncEvVal(EEventValue::CHR_NANACHI_REQUEST);
			// MIA_4_017_20Give cooking ingredients to Nanachi
			case 401720:
				IncEvVal(EEventValue::CHR_NANACHI_REQUEST);
				if(EventNo == 401720) SetMainQuest(98, SubValue: 0);
			// MIA_4_017_10Asked by Nanachi for cooking ingredients
			case 401710:
				IncEvVal(EEventValue::CHR_NANACHI_REQUEST);
				SetWhistle(EWhistleRank::WR_Moon);
				break;

			// MIA_4_018_10Have Nanachi eat the meal
			case 401810:
				IncEvVal(EEventValue::CHR_NANACHI_COOKING);
				SetWhistle(EWhistleRank::WR_Moon);
				// Abyss stew(Nanachi: low rating)
				MIAStatus::PlayerAddItem(6110, 1, false);
				// Riko Bomb(Nanachi: medium rating)
				MIAStatus::PlayerAddItem(6010, 1, false);
				// Miso soup(Nanachi: high rating)
				MIAStatus::PlayerAddItem(6020, 1, false);
				break;

			// MIA_4_019_10Encounter a stronger primeval creature
			case 401910:
				IncEvVal(EEventValue::CHR_MONITORING_BASE_1);
				IncEvVal(EEventValue::CHR_MONITORING_BASE_2);
				IncEvVal(EEventValue::CHR_MONITORING_BASE_3);
				IncEvVal(EEventValue::CHR_MONITORING_BASE_4);
				IncEvVal(EEventValue::CHR_MONITORING_BASE_6);
				SetWhistle(EWhistleRank::WR_Blue);
				SetEventNo(200741);
				SetMainQuest(45, false);
				break;

			// MIA_4_020_10Encounter with a stronger primeval creature (part 2)
			case 402010:
				IncEvVal(EEventValue::CHR_MONITORING_BASE_2);
				IncEvVal(EEventValue::CHR_MONITORING_BASE_3);
				IncEvVal(EEventValue::CHR_MONITORING_BASE_4);
				IncEvVal(EEventValue::CHR_MONITORING_BASE_6);
				SetEventNo(200741);
				SetMainQuest(45, false);
				break;

			// MIA_4_021_10Face-to-face with Ozen
			case 402110:
				IncEvVal(EEventValue::CHR_MONITORING_BASE_3);
				IncEvVal(EEventValue::CHR_MONITORING_BASE_4);
				IncEvVal(EEventValue::CHR_MONITORING_BASE_6);
				SetWhistle(EWhistleRank::WR_Blue);
				AddEventSupporter(6);
				SetEventNo(200741);
				break;

			// MIA_4_023_10Find the flower field
			case 402310:
				IncEvVal(EEventValue::CHR_MONITORING_BASE_4);
			// MIA_4_022_20"On the way to the flower field with Marulk"
			case 402220:
				IncEvVal(EEventValue::CHR_MONITORING_BASE_4);
				AddEventSupporter(6);
				SetMainQuest(100, false);
			// MIA_4_022_10Go look for antidote herbs with Marulk
			case 402210:
				IncEvVal(EEventValue::CHR_MONITORING_BASE_4);
				IncEvVal(EEventValue::CHR_MONITORING_BASE_6);
				SetWhistle(EWhistleRank::WR_Moon);
				SetEventNo(200770);
				break;

			// MIA_4_024_20Lost the battle against serious Ozen
			case 402420:
				IncEvVal(EEventValue::CHR_MONITORING_BASE_6);
			// MIA_4_024_10"All-out battle with Ozen"
			case 402411:
				IncEvVal(EEventValue::CHR_MONITORING_BASE_6);
			// MIA_4_024_10"All-out battle with Ozen"
			case 402410:
				IncEvVal(EEventValue::CHR_MONITORING_BASE_6);
				break;

			// MIA_4_026_30After the battle with Bondrewd ends
			case 402630:
				IncEvVal(EEventValue::CHR_FRONT_BASE);
				IncEvVal(EEventValue::CHR_FRONT_BASE);
			// MIA_4_026_10Hand over Bondrewd's requested item
			case 402610:
				IncEvVal(EEventValue::CHR_FRONT_BASE);
				if(EventNo == 402610)
				{
					ULibDebug::SetPlayerSkillFlag(54, true, false);
					SetupQuest(104, true);
				}
			// MIA_4_025_20Talk to Prushka
			case 402520:
				IncEvVal(EEventValue::CHR_FRONT_BASE);
				IncEvVal(EEventValue::CHR_FRONT_BASE);
				IncEvVal(EEventValue::CHR_FRONT_BASE);
			// MIA_4_025_10Meeting with Bondrewd
			case 402510:
				IncEvVal(EEventValue::CHR_FRONT_BASE);
				SetWhistle(EWhistleRank::WR_Black);
				SetEventNo(200910);
				break;
			// MIA_4_025_00After obtaining the White Whistle
			case 402500:
				IncEvVal(EEventValue::CHR_FRONT_BASE);
				SetWhistle(EWhistleRank::WR_White);
				SetEventNo(201010);
				break;

			// MIA_4_027_10Hear about White Whistles from Habo
			case 402710:
				IncEvVal(EEventValue::CHR_HABOLG_BLACK_WHISTLE);
				SetEventNo(200720);
				break;

			// MIA_4_028_10Hear about White Whistles from Habo again
			case 402810:
				IncEvVal(EEventValue::CHR_HABOLG_WHITE_WHISTLE);
				break;

			// MIA_4_029_20Deliver Habo's letter to Laffi
			case 402920:
				IncEvVal(EEventValue::CHR_HABOLG_LETTER);
				SetMainQuest(79, false);
				MIAStatus::PlayerAddItem(4903, 1, false);
			// MIA_4_029_10Entrusted with a letter by Hablog
			case 402910:
				IncEvVal(EEventValue::CHR_HABOLG_LETTER);
				break;

			// MIA_4_030_20Opening10Anniversary celebration
			case 403020:
				IncEvVal(EEventValue::CHR_LAFFY_1);
				SetMainQuest(72, SubValue: 0);
			// MIA_4_030_10Opening10Anniversary celebration preparations
			case 403010:
				IncEvVal(EEventValue::CHR_LAFFY_1);
				SetWhistle(EWhistleRank::WR_Red);
				break;

			// MIA_4_031_20Letter contents
			case 403120:
				IncEvVal(EEventValue::CHR_LAFFY_2);
				SetMainQuest(78, false);
				MIAStatus::PlayerAddItem(4904, 1, false);
			// MIA_4_031_10Letter to Uncle Habo
			case 403110:
				IncEvVal(EEventValue::CHR_LAFFY_2);
				SetWhistle(EWhistleRank::WR_Blue);
				break;

			// MIA_4_032_20Delivery complete
			case 403220:
				IncEvVal(EEventValue::CHR_LAFFY_3);
				SetMainQuest(101, false);
			// MIA_4_032_10Spice delivery
			case 403210:
				IncEvVal(EEventValue::CHR_LAFFY_3);
				SetWhistle(EWhistleRank::WR_Moon);
				break;

			// MIA_4_033_20Trouble resolved
			case 403320:
				IncEvVal(EEventValue::CHR_LAFFY_4);
				SetMainQuest(102, SubValue: 0);
			// MIA_4_033_10Trouble occurs
			case 403310:
				IncEvVal(EEventValue::CHR_LAFFY_4);
				SetWhistle(EWhistleRank::WR_Moon);
				break;

			// MIA_4_034_20Mio visits the shop
			case 403420:
				IncEvVal(EEventValue::CHR_LAFFY_5);
				SetMainQuest(103, SubValue: 0);
			// MIA_4_034_10Spirit of hospitality
			case 403410:
				IncEvVal(EEventValue::CHR_LAFFY_5);
				SetWhistle(EWhistleRank::WR_Black);
				break;

			// MIA_4_035_20Birth Festival held
			case 403520:
				IncEvVal(EEventValue::CHR_ANNIVERSARY);
				SetMainQuest(73, 403520, 403520, 0);
			// MIA_4_035_10Birth Festival preparations
			case 403510:
				IncEvVal(EEventValue::CHR_ANNIVERSARY);
				SetEvVal(EEventValue::SUB_RELIC_COLLECTOR_2, 0);
				SetEventNo(200431);
				break;

			// MIA_4_036_20Jiruo evaluates the cave raid
			case 403620:
				IncEvVal(EEventValue::CHR_JIRUO_MASTER);
				SetMainQuest(74, false);
			// MIA_4_036_10Jiruo accompanies the cave raid
			case 403610:
				IncEvVal(EEventValue::CHR_JIRUO_MASTER);
				SetEventNo(200420);
				AddEventSupporter(3);
				break;

			// MIA_4_037_10Hear about Lyza from Jiruo
			case 403710:
				IncEvVal(EEventValue::CHR_LYZA);
				SetWhistle(EWhistleRank::WR_Blue);
				break;

			// MIA_4_038_10Hear about Riko from Jiruo
			case 403810:
				IncEvVal(EEventValue::CHR_GIRL_STORY);
				SetWhistle(EWhistleRank::WR_Blue);
				break;

			// MIA_4_039_20Face-to-face with Ozen together with Jiruo
			case 403920:
				IncEvVal(EEventValue::CHR_OZEN);
				SetMainQuest(80, false);
			// MIA_4_039_10Accompany Jiruo to Seeker Camp
			case 403910:
				IncEvVal(EEventValue::CHR_OZEN);
				SetWhistle(EWhistleRank::WR_Blue);
				AddEventSupporter(3);
				break;

			// MIA_4_042_20Return to the orphanage with Nat and Dorothea
			case 404220:
				IncEvVal(EEventValue::CHR_NAT);
			// MIA_4_042_10Arrive at the 3rd checkpoint
			case 404210:
				IncEvVal(EEventValue::CHR_NAT);
				SetMainQuest(77, EventNo > 404210);
			// MIA_4_041_10Arrive at the 2nd checkpoint
			case 404110:
				IncEvVal(EEventValue::CHR_NAT);
				SetMainQuest(76, EventNo > 404110);
			// MIA_4_040_20Arrive at the 1st checkpoint
			case 404020:
				IncEvVal(EEventValue::CHR_NAT);
				SetMainQuest(75, EventNo > 404020);
				AddEventSupporter(5, 10);
			// MIA_4_040_10Asked by Nat for help
			case 404010:
				IncEvVal(EEventValue::CHR_NAT);
				SetEventNo(200381);
				SetMainQuest(38, true);
				break;

			// MIA_4_043_20Report the primeval creature to Shiggy
			case 404320:
				IncEvVal(EEventValue::CHR_SHIGGY_1);
				SetupQuest(105, true);
			// MIA_4_043_10Primeval creature survey request from Shiggy
			case 404310:
				IncEvVal(EEventValue::CHR_SHIGGY_1);
				break;

			// MIA_4_044_20Report the Relic to Shiggy
			case 404420:
				IncEvVal(EEventValue::CHR_SHIGGY_2);
				SetupQuest(117, true);
			// MIA_4_044_10Relic survey request from Shiggy
			case 404410:
				IncEvVal(EEventValue::CHR_SHIGGY_2);
				SetWhistle(EWhistleRank::WR_Blue);
				break;

			// MIA_4_046_10Talk to Kiyui
			case 404610:
				SetWhistle(EWhistleRank::WR_Red);
				SetEvVal(EEventValue::NEXT_TALK_KIYUI, 999999);
				break;
			// MIA_4_048_10Give an item to Kiyui
			case 404810:
				SetWhistle(EWhistleRank::WR_Blue);
				MIAStatus::PlayerAddItem(4701, 1, false);
				MIAStatus::PlayerAddItem(4702, 1, false);
				MIAStatus::PlayerAddItem(4703, 1, false);
				MIAStatus::PlayerAddItem(4704, 1, false);
				MIAStatus::PlayerAddItem(4705, 1, false);
				SetEvVal(EEventValue::NEXT_TALK_KIYUI, 999999);
				break;

			// MIA_4_049_10Tell heroic tales to Mio
			case 404910:
				IncEvVal(EEventValue::CHR_MIO_1);
				break;
			// MIA_4_050_10Teach Mio Abyss cooking
			case 405010:
				SetWhistle(EWhistleRank::WR_White);
				// Smoked fish (Nanachi: low rating, Mio: high rating)
				MIAStatus::PlayerAddItem(6230, 1, false);
				// Riko Bomb(Nanachi: medium rating, Mio: low rating)
				MIAStatus::PlayerAddItem(6010, 1, false);
				break;
		}
	}

	// Tiare's whistle(second whistle)get
	SetSecondWhistle(false
		|| (GetEventNo() >= 200530 && GetEventNo() < 300000)
		|| CheckWhistle(EWhistleRank::WR_Blue)
	);

	// DeepArc's supporter settings
	if(EventNo >= 200000)
	{
		// Make Tiare, Dorothea, and Raul supporters.
		if(EventNo == 200210)
		{
			AddEventSupporter(9, 10, 11);
		}
		// Make Tiare a supporter
		else if(false
			|| (EventNo >= 200350 && EventNo <= 200370)
			|| (EventNo >= 200420 && EventNo <= 200430)
		) {
			AddEventSupporter(9);
		}
	}

	if(bFlagOnly) return;

	TArray<FDebugEventStruct> EventList;
	DebugWidget_GetEventList(EventList);
	bool bMapMatch = false;
	for(auto EventInfo : EventList)
	{
		if(EventInfo.EventNo == EventNo)
		{
			if(EventInfo.MapNo == PlayMapNo) bMapMatch = true;
			break;
		}
	}

	// Player start position settings
	if(bMapMatch)
	{
	  switch(EventNo)
	  {
		// MIA_1_002_10Help Nat!
		case 100210: break;
		// MIA_1_002_30Encounter with Reg
		case 100230: WarpEventStart(n"EvPos_H100230_Down", 300.f); break;
		// MIA_1_002_40Carry Reg to the Belchero Orphanage
		case 100240: WarpEventStart(n"EvPlayer_H100240", 0.f); break;
		// MMIA_1_003_20Fool Jiruo!
		case 100320: WarpEventStart(n"EvCam24_C1", 0.f); break;
		// MIA_1_004_51Departure
		case 100451: break;
		// MIA_1_005_10Edge of the Abyss
		case 100510: break;	//!WarpEventStart(n"EvCam_H100510_C1", 800.f); break;
		// MIA_1_006_10Shake off the pursuers!
		case 100610: break;	//!WarpEventStart(n"EvCam_H100610_C1", 800.f); break;
		// MIA_1_006_20Found by the Silkfang
		case 100620: WarpEventStart(FVector(-1793.f, 2688.f, 1530.f), -140.f); break;
		// MIA_1_007_10Arrive at the Forest of Temptation
		case 100710: break;
		// MIA_1_007_20Run from the Corpse-weeper!
		case 100720: WarpEventStart(FVector(1045.f, 1345.f, 19.f), -129.f); break;
		// MIA_1_008_00Arrive at the Inverted Forest
		case 100800: WarpEventStart(n"FromSt11_0", 0.f); break;
		// MIA_1_008_10On the way through the Inverted Forest
		case 100810: WarpEventStart(FVector(-76.f, -3449.f, -4194.f), 174.f); break;
		// MIA_1_008_20Unmovable Sovereign
		case 100820: WarpEventStart(FVector(-1631.f, 3366.f, -3484.f), 82.f); break;
		// MIA_1_009_10Survival training
		case 100910: break;
		// MIA_1_009_20Old Man Zapo watching over survival training(3rd day)"
		// MIA_1_009_30Old Man Zapo watching over survival training(5th day)"
		case 100920:
		case 100930: WarpEventStart(FVector(-276.f, 10683.f, 1094.f), 87.f); break;
		// MIA_1_009_40Clear the survival training
		case 100940: WarpEventStart(FVector(5601.f, 6309.f, 1219.f), -85.f); break;
		// MIA_1_010_11Epilogue
		case 101011: break;
		// MIA_2_002_10Spot a dangerous primeval creature
		case 200210: WarpEventStart(FVector(-1161.f, 3187.f, 4746.f), 0.f); break;
		// MIA_2_002_20"Companion Raul nearly falls off a cliff"
		case 200220: WarpEventStart(FVector(976.f, 7462.f, 1095.f), 105.f); break;
		// MIA_2_003_20"Encounter with a dangerous primeval creature"
		case 200320: WarpEventStart(FVector(-7408.f, -2579.f, 4073.f), 102.f); break;
		// MIA_2_003_50Survival in an unexplored area, part 1
		case 200350: WarpEventStart(FVector(-8322.f, 1990.f, 6062.f), 164.f); break;
		// MIA_2_003_60Survival in an unexplored area, part 2
		case 200360: WarpEventStart(FVector(-5832.f, 4550.f, 62.f), 23.f); break;
		// MIA_2_003_70Search party arrives at the unexplored area
		case 200370: WarpEventStart(n"EvPos_D200350", 100.f); break;
		// MIA_2_004_20"Get materials together with Tiare"
		case 200420: WarpEventStart(FVector(153.f, 1651.f, 131.f), -80.f); break;
		// MIA_2_005_20"Discover Tiare's Red Whistle"
		case 200520: WarpEventStart(FVector(2478.f, 2971.f, 1972.f), -13.f); break;
		// MIA_2_006_11Accept the promotion quest to Blue Whistle (move)
		case 200611: WarpEventStart(FVector(-2.f, -2452.f, 134.f), -95.f); break;
		// MIA_2_007_11Decide to search for Tiare
		case 200711: break;
		// MIA_2_007_51Accept the promotion quest to Moon Whistle(Move)
		case 200751: WarpEventStart(n"EvPos_S301950_Boss", 2200.f); break;
		// MIA_2_007_20"Discover a dangerous primeval creature"
		case 200720: WarpEventStart(FVector(1860.f, 1633.f, 5.f), -154.f); break;
		// MIA_2_007_70Near miss with Riko and Reg
		case 200770: WarpEventStart(FVector(1358.f, -1238.f, 5143.f), 38.f); break;
		// MIA_2_008_11Accept the Black Whistle promotion quest(Move)
		case 200811: WarpEventStart(n"EvPos_S301970", 1300.f); break;
		// MIA_2_008_30Reunion with best friend Tiare
		case 200830: WarpEventStart(n"FromSt38_0", 0.f); break;
		// MIA_2_009_10Final battle with Tiare
		case 200910: WarpEventStart(n"EvPos_D200910", 600.f); break;
		// MIA_2_009_23It was an eyeball
		case 200923: WarpEventStart(n"EvPos_D200910", 600.f); break;
		// MIA_2_010_10Epilogue
		case 201010: WarpEventStart(FVector(37.f, 5686.f, -282.f), -66.f); break;
		// MIA_3_001_10Find a collapsed person
		case 300110: WarpEventStart(FVector(574.f, 2229.f, 1373.f), -43.f); break;
		// MIA_3_001_20Find the hired Cave Raider
		case 300120: WarpEventStart(n"EvPos_S300120", 350.f); break;
		// MIA_3_004_10Encounter with Detchuanga in the Abyss
		case 300410: WarpEventStart(n"EvOverlap_S300410", 350.f); break;
		// MIA_3_004_20Find Detchuanga's escort
		case 300420: WarpEventStart(n"EvOverlap_S300420", 350.f); break;
		// MIA_3_004_50Showdown with Detchuanga
		case 300450: WarpEventStart(n"EvPos_S300450", 350.f); break;
		// MIA_3_006_10Find the requested recovery Relic
		case 300610: WarpEventStart(n"EvOverlap_S300610", 350.f); break;
		// MIA_3_010_10Find the stranded Moon Whistle Cave Raider
		case 301010: WarpEventStart(n"EvPos_S301010", 300.f); break;
		// MIA_3_010_20Hand the splint to the Cave Raider
		case 301020: WarpEventStart(n"EvPos_S301010", 300.f); break;
		// MIA_3_012_10Find the attacked Black Whistle
		case 301210: WarpEventStart(FVector(-4805.f, 3112.f, 5718.f), -30.f); break;
		// MIA_3_012_20Battle with the Orb Piercer
		case 301220: WarpEventStart(FVector(-2036.f, 4235.f, 5514.f), 107.f); break;
		// MIA_3_014_20After lost item recovery
		case 301420: WarpEventStart(n"EvOverlap_S301420", 250.f); break;
		// MIA_3_015_20Crimson splitjaw encounter
		case 301520: WarpEventStart(n"EvOverlap_S301520", 250.f); break;
		// MIA_3_017_20Offer a Relic to the deceased
		case 301720: WarpEventStart(n"EvOverlap_S301720", 350.f); break;
		// MIA_3_019_60First encounter with the 3rd Layer interference device
		case 301960: WarpEventStart(n"EvPos_S301960", 1100.f); break;
		// MIA_3_019_80First encounter with the 5th Layer interference device
		case 301980: WarpEventStart(n"EvPos_S301980", 1300.f); break;
		// MIA_3_020_10Eerie ground rumble(Extreme cold version)"
		case 302010: WarpEventStart(FVector(4242.f, 416.f, -2537.f), -104.f); break;
		// MIA_3_020_20Trapped in the frigid area
		case 302020: WarpEventStart(FVector(2829.f, 229.f, -2608.f), 83.f); break;
		// MIA_3_020_30Rescue team arrives at the extreme cold area
		case 302030: WarpEventStart(n"EvPos_S302020", 0.f); break;
		// MIA_3_021_20Eerie ground rumble(Scorching version)"
		case 302120: WarpEventStart(FVector(400.f, -769.f, 3560.f), 133.f); break;
		// MIA_3_021_30Trapped in the scorching area
		case 302130: WarpEventStart(FVector(-822.f, -719.f, -25.f), 170.f); break;
		// MIA_3_021_40Rescue team arrives at the scorching area
		case 302140: WarpEventStart(n"EvPos_S302140", 100.f); break;
		// MIA_3_022_10Discover a fallen Mail Balloon
		case 302210: WarpEventStart(n"EvPos_S302210", 300.f); break;
		// MIA_3_023_20Deliver repair parts to the Big Gondola
		case 302320: WarpEventStart(n"EvOverlap_S302320", 350.f); break;
		// MIA_3_024_20Ecological survey of the unexplored region ended
		case 302420: WarpEventStart(FVector(-228.f, 6096.f, -3836.f), -134.f); break;
		// MIA_3_028_20Cave Raider attacked by a Head-tail
		case 302820: WarpEventStart(FVector(601.f, 693.f, 62.f), -47.f); break;
		// MIA_4_001_10Encounter with the girl who got a stomachache
		case 400110: WarpEventStart(n"EvPlayer_C400110", 0.f); break;
		// MIA_4_002_10Hand medicinal grass to the girl
		case 400210: WarpEventStart(n"EvPlayer_C400110", 0.f); break;
		// MIA_4_003_10Riko talks passionately about whistles
		case 400310: WarpEventStart(n"EvCam_C400310_C1", 500.f); break;
		// MIA_4_005_10Riko talks passionately about primeval creatures
		case 400510: WarpEventStart(FVector(-1423.f, 5005.f, 5677.f), -10.f); break;
		// MIA_4_004_10Riko speaks passionately about Relics
		case 400410: WarpEventStart(n"EvPos_C400410", 350.f); break;
		// MIA_4_006_10Riko speaks passionately about the Abyss
		case 400610: break;
		// MIA_4_006_20Find Reg in the Unyielding Flower Garden
		case 400620: WarpEventStart(n"EvPos_C400620", 400.f); break;
		// MIA_4_007_20Riko's home cooking, part 1
		case 400720: WarpEventStart(n"EvPos_C400710", 200.f); break;
		// MIA_4_008_10Riko's home cooking 2
		case 400810: WarpEventStart(FVector(-879.f, -7192.f, 2925.f), 102.f); break;
		// MIA_4_009_10Riko's home cooking, part 3
		case 400910: WarpEventStart(n"EvPos_C400910", 600.f); break;
		// MIA_4_010_10Reencounter a deadly primeval creature
		case 401010: WarpEventStart(FVector(10544.f, 1340.f, 1864.f), -169.f); break;
		// MIA_4_010_30Find Reg collapsed
		case 401030: WarpEventStart(n"EvPos_C401030", 400.f); break;
		// MIA_4_010_50Collapsed Reg wakes up
		case 401050: WarpEventStart(n"EvPos_C401030", 400.f); break;
		// MIA_4_011_10Encounter with the cloaked boy
		case 401110: WarpEventStart(n"EvPos_C401110", 350.f); break;
		// MIA_4_012_10Reg gets lost
		case 401210: WarpEventStart(n"EvPos_C401210", 800.f); break;
		// MIA_4_013_10Meal break with Reg
		case 401310: WarpEventStart(FVector(12577.f, 2032.f, 1601.f), 8.f); break;
		// MIA_4_014_10"Attacked by a dangerous primeval creature"
		case 401410: WarpEventStart(n"EvPos_C401410", 300.f); break;
		// MIA_4_015_10"Rescue Riko from a primeval creature"
		case 401510: WarpEventStart(FVector(1262.f, 3638.f, 5413.f), -38.f); break;
//		case 401510: WarpEventStart(FVector(4401.f, 2533.f, 2564.f), 15.f); break;
		// MIA_4_015_30Join up with Riko at Reg's request
		case 401530: WarpEventStart(FVector(10544.f, 1340.f, 1864.f), -169.f); break;
		// MIA_4_015_40Guide to the collapsed Reg
		case 401540: WarpEventStart(FVector(1262.f, 3638.f, 5413.f), -38.f); break;
//		case 401540: WarpEventStart(FVector(4401.f, 2533.f, 2564.f), 15.f); break;
		// MIA_4_016_10The protagonist collapses near death(Part 1)"
		case 401610: break;
		// MIA_4_017_10Asked by Nanachi for cooking ingredients
		// MIA_4_017_20Give cooking ingredients to Nanachi
		// MIA_4_017_30Randomly occurring Nanachi errand
		// MIA_4_017_40Clear the randomly occurring Nanachi errand
		// MIA_4_018_10"A meal for Nanachi"
		case 401710:
		case 401720:
		case 401730:
		case 401740:
		case 401810: WarpEventStart(n"EvPos01", 150.f); break;
		// MIA_4_019_10Encounter with a stronger primeval creature (1)
		case 401910: WarpEventStart(FVector(5298.f,-8108.f, -4198.f), 139.f); break;
		// MIA_4_019_10Encounter with a stronger primeval creature (2)
		case 402010: WarpEventStart(FVector(4499.f,-5937.f, -4120.f), 90.f); break;
		// MIA_4_022_20"On the way to the flower field with Marulk"
		case 402220: WarpEventStart(n"EvPos_C402220", 400.f); break;
		// MIA_4_023_10Find the flower field
		case 402310: WarpEventStart(n"EvPos_C402310", 800.f); break;
		// MIA_4_024_10"All-out battle with Ozen"
		case 402411: break;
		// MIA_4_025_00After obtaining the White Whistle
		case 402500: WarpEventStart(n"EvPos_C402500", 200.f); break;
		// MIA_4_025_10Meeting with Bondrewd
		case 402510: WarpEventStart(n"EvOverlap_C402510", 0.f); break;
		// MIA_4_025_20Talk to Prushka
		case 402520: WarpEventStart(n"EvPos_C402520", 100.f); break;
		// MIA_4_026_10Hand over Bondrewd's requested item
		case 402610: WarpEventStart(n"EvPos_C402510", 800.f); break;
		// MIA_4_026_30After the battle with Bondrewd ends
		case 402630: WarpEventStart(n"EvPos_C402510", 800.f); break;
		// MIA_4_029_10Entrusted with a letter by Hablog
		case 402910: WarpEventStart(n"EvOverlap_C402910", 300.f); break;
		// MIA_4_036_20Jiruo evaluates the cave raid
		case 403620: WarpEventStart(FVector(2950.f, 1941.f, -1820.f), 173.f); break;
		// MIA_4_040_20Arrive at the 1st checkpoint
		case 404020: WarpEventStart(FVector(4568.f, -1930.f, 463.f), 50.f); break;
		// MIA_4_041_10Arrive at the 2nd checkpoint
		case 404110: WarpEventStart(n"EvOverlap_C404110", 500.f); break;
		// MIA_4_042_10Arrive at the 3rd checkpoint
		case 404210: WarpEventStart(n"EvOverlap_C404210", 300.f); break;
	  }
	}
}

/** Get bit flag list */
UFUNCTION(Category = "AS Widget")
void DebugWidget_GetBitFlagList(TArray<FString>& List)
{
	List.Add("Carryover");
	List.Add("clear/Riko");
	List.Add("clear/Reg");
	List.Add("Enemy level loading");
	List.Add("Selecting destination");
	List.Add("Caravan Fleet 2nd time onward");
	List.Add("Interference Device 2");
	List.Add("Interference device 3");
	List.Add("Interference Device 4");
	List.Add("Interference device 5");
	List.Add("Nanachi high rating");
	List.Add("It was an eyeball");
	List.Add("Nearly missed");
}

/** Get value flag list */
UFUNCTION(Category = "AS Widget")
void DebugWidget_GetValueFlagList(TArray<FDebugValueFlagStruct>& List)
{
	// 1:Red Whistle, 2:Blue Whistle, 3:Moon Whistle, 4:Black Whistle, 5:White Whistle
	List.Add(FDebugValueFlagStruct(0, "BGMnumber"));
	List.Add(FDebugValueFlagStruct(0, "BGMVolume"));
	List.Add(FDebugValueFlagStruct(0, "Additional supporter 1"));
	List.Add(FDebugValueFlagStruct(0, "Additional supporter 2"));
	List.Add(FDebugValueFlagStruct(0, "Additional supporter 3"));
	List.Add(FDebugValueFlagStruct(0, "Fast Travel Cost"));
	List.Add(FDebugValueFlagStruct(0, "Sun Stone mining"));

	List.Add(FDebugValueFlagStruct(1, "Exit already surveyed"));

	List.Add(FDebugValueFlagStruct(1, "Relic Collector 1"));
	List.Add(FDebugValueFlagStruct(1, "Relic Collector 2"));
	List.Add(FDebugValueFlagStruct(1, "Relic Collector 3"));
	List.Add(FDebugValueFlagStruct(1, "Relic Collector 4"));
	List.Add(FDebugValueFlagStruct(4, "Hidden Relic Collector"));
	List.Add(FDebugValueFlagStruct(2, "Mystery cave raiding party"));
	List.Add(FDebugValueFlagStruct(3, "Abyss trap"));
	List.Add(FDebugValueFlagStruct(4, "Cave Raider's Pride"));
	List.Add(FDebugValueFlagStruct(3, "Lost and Found"));
	List.Add(FDebugValueFlagStruct(1, "A Certain Wish"));
	List.Add(FDebugValueFlagStruct(4, "Poison Research"));
	List.Add(FDebugValueFlagStruct(1, "Legendary robot"));
	List.Add(FDebugValueFlagStruct(3, "Extreme Cold Survival"));
	List.Add(FDebugValueFlagStruct(3, "Scorching Survival"));
	List.Add(FDebugValueFlagStruct(1, "Mail Balloon"));
	List.Add(FDebugValueFlagStruct(1, "Move the gondola"));
	List.Add(FDebugValueFlagStruct(2, "Biological research"));
	List.Add(FDebugValueFlagStruct(4, "Legendary recipe"));
	List.Add(FDebugValueFlagStruct(3, "friend"));

	List.Add(FDebugValueFlagStruct(3, "Riko"));
	List.Add(FDebugValueFlagStruct(3, "Reg"));
	List.Add(FDebugValueFlagStruct(3, "Nanachi"));
	List.Add(FDebugValueFlagStruct(3, "Request from Nanachi"));
	List.Add(FDebugValueFlagStruct(3, "A meal for Nanachi"));
	List.Add(FDebugValueFlagStruct(2, "Seeker Camp 1"));
	List.Add(FDebugValueFlagStruct(2, "Seeker Camp 2"));
	List.Add(FDebugValueFlagStruct(2, "Seeker Camp 3"));
	List.Add(FDebugValueFlagStruct(3, "Seeker Camp 4, 5"));
	List.Add(FDebugValueFlagStruct(3, "Seeker Camp 6"));
	List.Add(FDebugValueFlagStruct(3, "Front Base"));
	List.Add(FDebugValueFlagStruct(2, "Black Whistle Hablog"));
	List.Add(FDebugValueFlagStruct(2, "White Whistle Enthusiast"));
	List.Add(FDebugValueFlagStruct(2, "Letter to Laffi"));
	List.Add(FDebugValueFlagStruct(1, "Laffi 1"));
	List.Add(FDebugValueFlagStruct(3, "Laffi 2"));
	List.Add(FDebugValueFlagStruct(3, "Laffi 3"));
	List.Add(FDebugValueFlagStruct(3, "Laffi 4"));
	List.Add(FDebugValueFlagStruct(4, "Laffi 5"));
	List.Add(FDebugValueFlagStruct(1, "Orphanage Anniversary"));
	List.Add(FDebugValueFlagStruct(1, "Master and Disciple"));
	List.Add(FDebugValueFlagStruct(2, "My mentor Lyza"));
	List.Add(FDebugValueFlagStruct(2, "A Certain Girl's Story"));
	List.Add(FDebugValueFlagStruct(3, "To Ozen"));
	List.Add(FDebugValueFlagStruct(1, "Nat"));
	List.Add(FDebugValueFlagStruct(2, "Shiggy 1"));
	List.Add(FDebugValueFlagStruct(2, "Shiggy 1/questNo"));
	List.Add(FDebugValueFlagStruct(2, "Shiggy 2"));
	List.Add(FDebugValueFlagStruct(2, "Shiggy 2/questNo"));
	List.Add(FDebugValueFlagStruct(3, "Nanachi/questNo"));
	List.Add(FDebugValueFlagStruct(3, "Caravan Fleet 1"));

	List.Add(FDebugValueFlagStruct(0, "Cleared quest count"));
	List.Add(FDebugValueFlagStruct(0, "Cunter/Jiruo"));
	List.Add(FDebugValueFlagStruct(0, "Cunter/Shiggy"));
	List.Add(FDebugValueFlagStruct(0, "Cunter/Kiyui"));
	List.Add(FDebugValueFlagStruct(0, "Cunter/Cave Raider Guild"));
	List.Add(FDebugValueFlagStruct(0, "Cunter/Laffi"));
	List.Add(FDebugValueFlagStruct(0, "Cunter/fleet"));
	List.Add(FDebugValueFlagStruct(0, "Cunter/Nanachi"));

	List.Add(FDebugValueFlagStruct(0, "Random M30"));
	List.Add(FDebugValueFlagStruct(0, "Random M42"));
	List.Add(FDebugValueFlagStruct(0, "Random M43"));
 
	List.Add(FDebugValueFlagStruct(0, "NPCShiggy conversation"));
	List.Add(FDebugValueFlagStruct(0, "NPCKiyui conversation"));

	List.Add(FDebugValueFlagStruct(3, "Glass Crimson Splitjaw"));
}

/**
 * Add a supporter during an event(sync)
 *
 * @param ID1  supporter1
 * @param ID2  supporter2
 * @param ID3  supporter3
 */
void AddEventSupporter(const int ID1, const int ID2 = 0, const int ID3 = 0)
{
	SetEvVal(EEventValue::EVENT_SUPPORTER_1, ID1);
	SetEvVal(EEventValue::EVENT_SUPPORTER_2, ID2);
	SetEvVal(EEventValue::EVENT_SUPPORTER_3, ID3);

	auto GI = GameInst();
	for(int i = 0 ; i < 3 ; ++ i)
	{
		GI.SetSpecificIndexSupporter(
			i, i == 0 ? ID1 : i == 1 ? ID2 : ID3
		);
	}
}

/**
 * Player position settings
 *
 * @param Tag  Target point name
 */
void WarpEventStart(const FName& Tag, const float Length = 200.f)
{
	auto Player = GetPlayer();
	auto Target = FindTargetPoint(Tag);

	if(Player == nullptr || Target == nullptr) return;

	FVector  PlayerPos = Target.GetActorLocation() + Target.GetActorForwardVector() * Length;
	FRotator PlayerRot = Length == 0.f ? Target.GetActorRotation()
		: FMath::FindLookAtRotation(PlayerPos, Target.GetActorLocation());

	if(Cast<APlayerStart>(Target) == nullptr)
	{
		auto Comp = Cast<UCapsuleComponent>(Player.RootComponent);
		PlayerPos.Z += Comp.GetScaledCapsuleHalfHeight();
	}

	WarpEventStart(PlayerPos, PlayerRot.Yaw);
}

/**
 * Player position settings
 *
 * @param Pos  Player position
 * @param Rot  Player facing
 */
void WarpEventStart(const FVector Pos, const float Yaw)
{
	auto Player = GetPlayer();

	FHitResult HitResult;
	Player.SetActorLocationAndRotation(
		Pos,
		FRotator(0.f, Yaw, 0.f),
		false,
		HitResult,
		ETeleportType::TeleportPhysics
	);
	Player.ASResetLocationInfo(Pos);

	// Camera direction correction
	auto Camera = Player.GetController();
	Camera.SetControlRotation(Player.GetActorRotation() + FRotator(0.f, 30.f, 0.f));
}

/**
 * Main quest settings
 *
 * @param QuestID	Quest number
 * @param Opened	Event number that starts the quest
 * @param Closeed	Event number that settles the quest
 * @param SubValue  Value to subtract from collection and defeat counts
 */
void SetMainQuest(
	const int QuestID,
	const int Opened = 0,
	const int Closeed = 999999,
	const int SubValue = 1
) {
	auto GI = UMIAGameInstance::GetGameInstance();
	int EventNo = GI.PlayEventNo;

	// Before start
	if(EventNo < Opened) return;

	// After end
	if(EventNo > Closeed)
	{
		GI.GetFlagManager().ClearQuestFlagOn(QuestID);
		return;
	}

	// Add quest
	GI.AddQuest(QuestID);
	// Quest progress is just before achievement
	SetQuestProgress(QuestID, EventNo == Closeed ? 0 : SubValue);
}

/**
 * Main quest settings
 *
 * @param QuestID	Quest number
 * @param bCleared  Set to cleared state
 */
void SetMainQuest(const int QuestID, const bool bCleared = false)
{
	auto GI = UMIAGameInstance::GetGameInstance();

	if(bCleared)
	{
		GI.GetFlagManager().ClearQuestFlagOn(QuestID);
	}
	else
	{
		// Add quest
		GI.AddQuest(QuestID);
	}
}

/**
 * Quest progress settings
 *
 * @param QuestID	Quest number
 * @param SubValue  Value to subtract from collection and defeat counts
 */
void SetQuestProgress(const int QuestID, const int SubValue = 0)
{
	auto GI = UMIAGameInstance::GetGameInstance();
	const auto Info = MIADatabase::GetMIAQuestInfo(QuestID);

	// Collection
	if(Info.Category == EQuestCategory::QC_Collection)
	{
		for(auto& Item : Info.TargetItems)
		{
			if(Item.Id > 0 && Item.Num > 0 && (Item.Num - SubValue) > 0)
			{
				MIAStatus::PlayerAddItem(Item.Id, Item.Num - SubValue, false);
			}
		}
	}
	// subjugation
	else if(false
		|| Info.Category == EQuestCategory::QC_Subjugation
		|| Info.Category == EQuestCategory::QC_Combat
	) {
		for(int i = 0 ; i < Info.TargetEnemies.Num() ; ++i)
		{
			GI.SetOrderQuestWork(QuestID, i, Info.TargetEnemies[i].Num - SubValue);
		}
	}

	if(SubValue == 0) GI.SetOrderQuestAchieve(QuestID, true);
}

/**
 * Quest settings
 *
 * @param QuestID		Quest number
 * @param OpenEventNo	Quest start event number
 * @param CloseEventNo	Quest end event number
 * @param bJustBefore	set to just before clear
 */
void SetupQuest(
	const int QuestID,
	const int OpenEventNo,
	const int CloseEventNo,
	const bool bJustBefore = false
) {
	auto GI = UMIAGameInstance::GetGameInstance();
	int EventNo = GI.PlayEventNo;

	// not opened
	if(EventNo < OpenEventNo) return;

	// Before cleared
	if(EventNo < CloseEventNo)
	{
		// Add quest
		GI.AddQuest(QuestID);
		if(!bJustBefore) return;
	}

	// Quest progress settings
	SetQuestProgress(QuestID, 0);
}

/**
 * Quest settings
 *
 * @param QuestID	Quest number
 * @param bCleared  Set to cleared state
 */
void SetupQuest(const int QuestID, const bool bCleared = false)
{
	auto GI = UMIAGameInstance::GetGameInstance();

	// Add quest
	GI.AddQuest(QuestID);

	if(!bCleared) return;

	// Quest progress settings
	SetQuestProgress(QuestID, 0);
}
