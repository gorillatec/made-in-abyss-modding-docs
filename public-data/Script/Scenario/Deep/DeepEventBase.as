//*****************************************************************************
//	DeepEvent base
//*****************************************************************************
import Scenario.EventBase;

class DeepEventBase : EventBase
{
	//*************************************************************************
	//	variable
	//*************************************************************************
	private int LastCheckNo = 0;
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		if(Chr4001_IsActive(2)) return RikoSupportCheck();
/*
		// MIA_4_040_10Asked by Nat for help
		if(Chr4040_IsActive(1))
		{
			OnExecEvent(n"Chr404010_Adv");
			return true;
		}
*/
		return false;
	}
	//*************************************************************************
	//	Character quest Riko arc
	//
	//	Scenario control: process of leaving the 4th Layer
	//	Scenario control: process of returning to the 4th Layer
	//*************************************************************************
	private bool RikoSupportCheck()
	{
// ToDo
		// When trying to leave the 4th Layer, display the following line, and
		// Hide Riko as a supporter.
		if(false)
		{
			Msg(4002037); // [Riko] Reg must be looking for me. He's definitely on the 4th Layer.
			Msg(4002038); // [Riko] So I'll stay here. When you come back, we'll join up again!
		}
		// When you return to the 4th Layer, Riko as a supporter
		// becomes displayed. No line is needed at this time.
		else
		{
		}

		return false;
	}
	//*************************************************************************
	//	Character quest Reg arc
	//
	//	Scenario control: process of leaving the 4th Layer
	//	Scenario control: process of returning to the 4th Layer
	//*************************************************************************
	private bool RegSupportChek()
	{
// ToDo
		// When trying to leave the 4th Layer, display the following line, and
		// Hide Reg as a supporter.
		if(false)
		{
			Msg(4011026); // [Reg] Riko should be on the 4th Layer. I'll stay here and search for Riko!
			Msg(4011027); // [Reg] When you come back here, let's meet up again!
		}
		// When you return to the 4th Layer, Reg as a supporter
		// becomes displayed. No line is needed at this time.
		else
		{
		}

		return false;
	}
	//*************************************************************************
	//	Receive event reward item
	//*************************************************************************
	void GetRewardItem(UASEventController Ctrl, TArray<int>& Items, const int MsgID = 9001034)
	{

		// reward
		int RewardItem = Items[FMath::RandRange(0, Items.Num() - 1)];

		int PopupID = 2014;
		switch(RewardItem)
		{
			case 3003: PopupID = 2003; break; // Blaze Reap
			case 3004: PopupID = 2021; break; // Star Compass
			case 3039: PopupID = 2025; break; // Thousand-Men Wedge
			case 3328: PopupID = 2049; break; // Unmovable Sovereign's cave raiding umbrella
			case 4302: PopupID = 2115; break; // Rope
			case 4303: PopupID = 2116; break; // Orb Piercer Antidote
			case 4306: PopupID = 2117; break; // bandage
			case 4367: PopupID = 2118; break; // Red Antidote
			case 4368: PopupID = 2119; break; // Blue Antidote
			case 4369: PopupID = 2120; break; // Paralysis medicine
			case 4371: PopupID = 2121; break; // Mail Balloon
			case 4374: PopupID = 2122; break; // Lugworm
			case 4375: PopupID = 2123; break; // Shrimp
			case 4376: PopupID = 2124; break; // Small Fry
			case 4377: PopupID = 2125; break; // Supple scales
			case 4378: PopupID = 2126; break; // Crustacean shell
			case 4379: PopupID = 2127; break; // Strong scales
			case 4607: PopupID = 2128; break; // Tokajishi Charm
			case 4608: PopupID = 2129; break; // Tokajishi Charm (High)
			case 4609: PopupID = 2130; break; // Tokajishi Charm (Special)
			case 4622: PopupID = 2006; break; // Sovereign of Annihilation Lyza's White Whistle
			case 4623: PopupID = 2051; break; // Unmovable Sovereign Ozen's White Whistle
			case 4716: PopupID = 2131; break; // Horizontal Layer Board
			case 4717: PopupID = 2132; break; // Vertical Layer Board
			case 4718: PopupID = 2133; break; // Fox Bone
			case 4719: PopupID = 2134; break; // Offering
			case 4720: PopupID = 2135; break; // Mushroom Ball
			case 4721: PopupID = 2136; break; // Stress Ball
			case 4722: PopupID = 2137; break; // Ugly spinner
			case 4723: PopupID = 2138; break; // Ferrous Sphere
			case 4724: PopupID = 2139; break; // Maze Twine
			case 4725: PopupID = 2140; break; // Ivy Badge
			case 4726: PopupID = 2141; break; // Pulled Teeth
			case 4727: PopupID = 2142; break; // Double-Bell Ball
			case 4729: PopupID = 2143; break; // Shatter Pot
			case 4728: PopupID = 2144; break; // Spiraling Heat Stone
			case 4730: PopupID = 2145; break; // Tangled Fluid
			case 4732: PopupID = 2146; break; // Insect exoskeleton
			case 6190: PopupID = 2076; break; // Overseas portable food
			case 6210: PopupID = 2078; break; // Overseas baked sweets
			case 6220: PopupID = 2079; break; // Various bottled goods
		}

		auto Popup = Ctrl.SpawnPicture(PopupID, true);
		PlaySystemSe(49);
		Popup.In(true);

		MIAStatus::PlayerAddItem(RewardItem, 1, IsMapOfAbyss(Adv.PlayMapNo));
		auto MsgInfo = MIADatabase::GetEventMessage(MsgID);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, RewardItem);
		Adv.Msg(MsgID, MsgInfo, LogParam: RewardItem);

		Popup.Out();

	}
//*****************************************************************************
//	Check event progress
//
//	* Cannot accept a quest from the same client
//	* MainReport events take priority
//	* Quests occur when EventNo >= 200320 from
//*****************************************************************************
	//*************************************************************************
	//	Whether the map travel point is valid
	//*************************************************************************
	bool IsMapPointActive( const int MapNo = 0, const int MapPoint = 0 ) override
	{
		return true;
	}
	//*************************************************************************
	//	Update event state
	//*************************************************************************
	void UpdateEventState() override
	{
		Log("UpdateEventState Start(" + GetEventNo() + ") ----------------");

		// Initialize event occurrence state
		EventStatus.Initialize();
		// Event progress check during block
		EventProgressCheck();
		// Delete all map cautions
		Adv.RemoveAllCaution();

		const bool IsAbyss = IsMapOfAbyss(Adv.PlayMapNo);
		const int EvNo = GetEventNo();
		int ActiveEventNo = 0;
		//---------------------------------------------------------------------
		//	Abyss
		//---------------------------------------------------------------------
		// --- Main
		// MIA_2_002_10Spot a dangerous primeval creature
		// To the event location!
		if(EvNo == 200210)
		{
			// To the event location!
			AddAbyssEvent(1, 0, EvNo, EMIACautionEnum::Main, FVector(-823.f, 2862.f, 4613.f), 31);
		}
		// MIA_2_003_10Report the fall accident to Jiruo
		else if(EvNo == 200310)
		{
			// Map01's Orth move point!
			if(IsAbyss) AddAbyssEvent(1, 0, EvNo, EMIACautionEnum::Main, FVector(-5598.f - 400.f, 3973.f, 4690.f), 33);
		}
		// MIA_2_003_20"Encounter with a dangerous primeval creature"
		else if(EvNo == 200320)
		{
			// To the event location!
			AddAbyssEvent(8, 0, EvNo, EMIACautionEnum::Main, FVector(-7591.f, -2095.f, 4016.f), 34);
		}
		// MIA_2_004_20"Get materials together with Tiare"
		else if(EvNo == 200420)
		{
			// To the event location!
			AddAbyssEvent(3, 0, EvNo, EMIACautionEnum::Main, FVector(-10.f, 0.f, 0.f), 39);
		}
		// MIA_2_005_20"Discover Tiare's Red Whistle"
		else if(EvNo == 200520)
		{
			// To the event location!
			AddAbyssEvent(4, 0, EvNo, EMIACautionEnum::Main, FVector(2747.f, 2845.f, 1874.f), 41);
		}
		// MIA_2_006_11First encounter with the 1st Layer interference device (move)
		else if(EvNo == 200611)
		{
			// To Interference Device 1!
			AddAbyssEvent(9, 0, 301920, EMIACautionEnum::Main, FVector(-15.f, -2990.f, 73.f), 42);
		}
		// MIA_2_007_11Decide to search for Tiare
		else if(EvNo == 200711)
		{
			// Map10to!
			EventStatus.AddEvent(10, 0, EMIACautionEnum::Main, EvNo);
		}
		// MIA_2_007_20"Discover a dangerous primeval creature"
		else if(EvNo == 200720)
		{
			if(Adv.PlayMapNo == 10)
			{
				// Map11's move point!
				AddAbyssEvent(10, 0, EvNo, EMIACautionEnum::Main, FVector(-30.f, -7614.f, -33.f), 8);
			}
			else
			{
				// To the primeval creature discovery location!
				AddAbyssEvent(11, 0, EvNo, EMIACautionEnum::Main, FVector(231.f, 601.f, -57.f), 44);
			}
		}
		// MIA_2_007_51Accept the Moon Whistle promotion quest (move)
		else if(EvNo == 200751)
		{
			// To Interference Device 2!
			AddAbyssEvent(19, 0, 301950, EMIACautionEnum::Main, FVector(3065.f, 8055.f, 2100.f), 47);
		}
		// MIA_2_007_80Nanachi's first appearance
		else if(EvNo == 200780)
		{
			AddAbyssEvent(30, 0, 200780, EMIACautionEnum::Main, FVector(-4485.f, 3047.f, 5655.f));
		}
		// MIA_2_008_11Accept the Black Whistle promotion quest (move)
		else if(EvNo == 200811)
		{
			// To Interference Device 4!
			AddAbyssEvent(38, 0, 301970, EMIACautionEnum::Main, FVector(-130.f, -16180.f, 1470.f), 50);
		}
		// MIA_2_008_30Reunion with best friend Tiare
		else if(EvNo == 200830)
		{
			// To Tiare!
			AddAbyssEvent(39, 380, 200830, EMIACautionEnum::Main, FVector(-2081.f, 1814.f, 37.f), 51);
		}
		else if(false
			// MIA_2_009_10Final battle with Tiare
			|| (EvNo == 200910 && Chr4025_IsActive(6))
			// MIA_2_009_23It was an eyeball
			|| Deep2009_IsActive()
		) {
			// To Tiare!
			AddAbyssEvent(50, 380, 200910, EMIACautionEnum::Main, FVector(122.f, 10006.f, -345.f));
		}
		// MIA_2_010_10Epilogue
		else if(EvNo == 201010 && Adv.GI.PlayCount == 1)
		{
			// To the altar!
			AddAbyssEvent(50, 50, 402500, EMIACautionEnum::Main, FVector(-25.f, 5160.f, -339.f));
		}

		// MIA_2_007_70Near miss with Riko and Reg
		if(Deep2007_IsActive())
		{
			// To the event location!
			AddAbyssEvent(22, 0, 200770, EMIACautionEnum::Sub, FVector(1060.f, -1215.f, 3085.f));
		}

		// --- Subquest
		// MIA_3_001_10Find a collapsed person
		if(Sub3001_IsActive(0))
		{
			// To the collapsed Detchuanga!
			AddAbyssEvent(6, 370, 300110, EMIACautionEnum::Main, FVector(831.f, 1962.f, 1243.f), 38);
		}
		// MIA_3_001_20Find the hired Cave Raider
		else if(Sub3001_IsActive(1))
		{
			// To the Hired Cave Raider!
			AddAbyssEvent(6, 420, 300120, EMIACautionEnum::Main, FVector(4593.f, 3736.f, 886.f), 54);
		}
		// MIA_3_004_10Encounter with Detchuanga in the Abyss
		else if(Sub3004_IsActive(0))
		{
			// To Detchuanga!
			AddAbyssEvent(25, 370, 300410, EMIACautionEnum::Main, FVector(-1641.f, -929.f, -447.f), 48);
		}
		// MIA_3_004_20Find Detchuanga's escort
		else if(Sub3004_IsActive(1))
		{
			// To Detchuanga's escort!
			AddAbyssEvent(33, 420, 300420, EMIACautionEnum::Main, FVector(1180.f, -2547.f, 2931.f), 49);
		}
		// MIA_3_004_50Showdown with Detchuanga
		else if(Sub3004_ExActive(0))
		{
			// To Detchuanga!
			AddAbyssEvent(46, 370, 300450, EMIACautionEnum::Main, FVector(-2195.f, -7110.f, 800.f));
		}

		// MIA_3_006_10Find the requested recovery Relic
		if(Sub3005_IsActive(1))
		{
			// To a retrieval Relic!
			AddAbyssEvent(11, 0, 300610, EMIACautionEnum::Sub, FVector(-2508.f, -1994.f, 143.f), 59);
		}

		if(false
			// MIA_3_010_10Find the stranded Moon Whistle Cave Raider
			|| Sub3009_IsActive(1)
			// MIA_3_010_20Hand the splint to the Cave Raider
			|| Sub3009_IsActive(2)
		) {
			if(LastCheckNo == 301010 || Adv.CanClearQuest(61))
			{
				// To the Moon Whistle Cave Raider!
				AddAbyssEvent(
					28, 480, 301010, EMIACautionEnum::Sub,
					FVector(-1219.f, 1398.f , 2613.f),
					LastCheckNo == 301010 ? 60 : 61
				);
			}
			else
			{
				// To the splint!
				AddAbyssEvent(28, 0, 301020, EMIACautionEnum::Sub, FVector(-222.f, -141.f, 627.f), 61);
			}
		}

		// MIA_3_012_10Find the attacked Black Whistle
		if(Sub3012_IsActive(0))
		{
			// To the event location!
			AddAbyssEvent(30, 0, 301210, EMIACautionEnum::Sub, FVector(-3970.f, 3005.f, 5673.f));
		}
		// MIA_3_012_20Battle with the Orb Piercer
		else if(Sub3012_IsActive(1))
		{
			// To the Experienced Cave Raider!
			AddAbyssEvent(30, 470, 301220, EMIACautionEnum::Sub, FVector(-1943.f, 4672.f, 5451.f));
		}

		// MIA_3_014_20After lost item recovery
		if(Sub3014_IsActive(2))
		{
			// To the lost item!
			AddAbyssEvent(5, 0, 301420, EMIACautionEnum::Sub, FVector(1373.f, -2019.f, -2454.f), 63);
		}
		// MIA_3_015_20Crimson splitjaw encounter
		else if(Sub3014_IsActive(4))
		{
			// To the lost item!
			AddAbyssEvent(26, 0, 301520, EMIACautionEnum::Sub, FVector(605.f, -3160.f, 1742.f), 64);
		}

		// MIA_3_017_20Offer a Relic to the deceased
		if(Sub3017_IsActive(1))
		{
			// To the offering place!
			AddAbyssEvent(6, 0, 301720, EMIACautionEnum::Sub, FVector(7747.f, 1797.f, 735.f), 53);
		}

		// MIA_3_019_60First encounter with Interference Device 3
		if(Sub3019_IsActive(3))
		{
			// To Interference Device 3!
			AddAbyssEvent(29, 0, 301960, EMIACautionEnum::Main, FVector(-4005.f, 2300.f, -3411.f), 48);
		}

		// MIA_3_020_10Eerie earth rumble (extreme cold version)
		if(Sub3020_IsActive(0) && Adv.PlayMapNo == 24)
		{
			AddAbyssEvent(24, 0, LastCheckNo, EMIACautionEnum::Sub, FVector(4205.f, 100.f, -2590.f));
		}
		// MIA_3_020_20Trapped in the frigid area
		if(Sub3020_IsActive(1) && Adv.PlayMapNo == 24)
		{
			// Guides to the trapped position, so "EvPos_S302020" to!
			AddAbyssEvent(24, 0, LastCheckNo, EMIACautionEnum::Sub, FVector(2646.f, 1189.f, -2640.f));
		}

		// MIA_3_021_20Ominous earth rumble (scorching version)
		if(Sub3021_IsActive(1))
		{
			AddAbyssEvent(29, 0, 302120, EMIACautionEnum::Sub, FVector(  204.f, -1200.f,  3538.f), 65, 0);
			AddAbyssEvent(29, 0, 302120, EMIACautionEnum::Sub, FVector(  -34.f,  2582.f, -1088.f), 65, 1);
			AddAbyssEvent(29, 0, 302120, EMIACautionEnum::Sub, FVector( 1431.f,   107.f,  2617.f), 65, 2);
		}
		// MIA_3_021_30Trapped in the scorching area
		if(Sub3021_IsActive(2))
		{
			AddAbyssEvent(29, 0, 302130, EMIACautionEnum::Sub, FVector(-2426.f,  -692.f,   -16.f), 65, 0);
			AddAbyssEvent(29, 0, 302130, EMIACautionEnum::Sub, FVector( -809.f,  1916.f, -3209.f), 65, 2);
		}

		// MIA_3_022_10Discover a fallen Mail Balloon
		if(Sub3022_IsActive(0))
		{
			// To the Mail Balloon!
			AddAbyssEvent(7, 0, 302210, EMIACautionEnum::Sub, FVector(3420.f, 10.f, 4111.f));
		}

		// MIA_3_023_20Deliver repair parts to the Big Gondola
		if(Sub3023_IsActive(1))
		{
			// To the Craftsman-like Cave Raider!
			AddAbyssEvent(4, 520, 302320, EMIACautionEnum::Sub, FVector(4589.f, -1291.f, 402.f), 56);
		}

		// MIA_3_024_20Ecological survey of the unexplored region ended
		if(Sub3024_IsActive(1))
		{
			// To the ecology survey site!
			AddAbyssEvent(14, 0, 302420, EMIACautionEnum::Sub, FVector(980.f, 5110.f, -4067.f));
		}

		// MIA_3_028_20Cave Raider attacked by a Head-tail
		if(Sub3028_IsActive(1))
		{
			// To the solitary Cave Raider!
			AddAbyssEvent(3, 530, 302810, EMIACautionEnum::Sub, FVector(-6.f, -314.f, 0.f), 68);
		}

		if(false
			// MIA_4_001_10Encounter with the girl who got a stomachache
			|| Chr4001_IsActive(0)
			// MIA_4_002_10Hand medicinal grass to the girl
			|| Chr4001_IsActive(1)
		) {
			if(LastCheckNo == 400110 || Adv.CanClearQuest(81))
			{
				// To Riko!
				AddAbyssEvent(
					30, 10, LastCheckNo, EMIACautionEnum::Sub,
					FVector(-1821.f, 2629.f, 5659.f),
					Adv.CanClearQuest(81) ? 81 : 0
				);
			}
			else
			{
				// To the medicinal herbs!
				AddAbyssEvent(30, 0, 400111, EMIACautionEnum::Sub, FVector(7806.f, 1322.f, 1890.f), 81);
			}
		}
		// MIA_4_003_10Riko talks passionately about whistles
		else if(Chr4001_IsActive(2))
		{
			AddAbyssEvent(30, 0, LastCheckNo, EMIACautionEnum::Sub, FVector( 3055.f, -1675.f,    9.f), 82);
		}
		// MIA_4_005_10Riko talks passionately about primeval creatures
		else if(Chr4001_IsActive(3))
		{
			if(Adv.PlayMapNo == 30)
			{
				// Map33's move point!
				AddAbyssEvent(30, 0, LastCheckNo, EMIACautionEnum::Sub, FVector(16732.f, 2839.f, 1582.f), 82);
			}
			else
			{
				// To the event location!
				AddAbyssEvent(33, 0, LastCheckNo, EMIACautionEnum::Sub, FVector(-624.f, 4653.f, 5658.f), 82);
			}
		}
		// MIA_4_004_10Riko speaks passionately about Relics
		else if(Chr4001_IsActive(4))
		{
			AddAbyssEvent(33, 0, LastCheckNo, EMIACautionEnum::Sub, FVector(-65.f, -11987.f, 2755.f), 82);
		}
		// MIA_4_006_10Riko speaks passionately about the Abyss
		else if(Chr4001_IsActive(5))
		{
			if(Adv.PlayMapNo == 33)
			{
				AddAbyssEvent(33, 0, LastCheckNo, EMIACautionEnum::Sub, FVector(-864.f, -21783.f, 2441.f), 82);
			}
		}
		// MIA_4_006_20Find Reg in the Unyielding Flower Garden
		else if(Chr4001_IsActive(6))
		{
			AddAbyssEvent(37, 20, 400620, EMIACautionEnum::Sub, FVector(63.f, 195.f, 155.f), 82);
		}
		// MIA_4_007_20Riko's home cooking, part 1
		else if(Chr4001_IsActive(8) &&  Adv.CanClearQuest(86))
		{
			AddAbyssEvent(37, 10, 400720, EMIACautionEnum::Sub, FVector(123.f, 517.f, 181.f), 86);
		}
		// MIA_4_008_10Riko's home cooking 2
		else if(Chr4001_IsActive(9))
		{
			if(Adv.PlayMapNo == 37)
			{
				// Map33's move point!
				AddAbyssEvent(37, 0, LastCheckNo, EMIACautionEnum::Sub, FVector(881.f, 1840.f, 22.f), 87);
			}
			else
			{
				// To the event location!
				AddAbyssEvent(33, 0, LastCheckNo, EMIACautionEnum::Sub, FVector(-810.f,  -6950.f, 2861.f), 87);
			}
		}
		// MIA_4_009_10Riko's home cooking, part 3
		else if(Chr4001_IsActive(10))
		{
			if(Adv.PlayMapNo == 33)
			{
				// Map30's move point!
				AddAbyssEvent(33, 0, LastCheckNo, EMIACautionEnum::Sub, FVector(-721.f, 8480.f, 8030.f), 87);
			}
			else
			{
				// To the event location!
				AddAbyssEvent(30, 0, LastCheckNo, EMIACautionEnum::Sub, FVector(14843.f,  2399.f, 1533.f), 87);
			}
		}
		// MIA_4_010_10Reencounter a deadly primeval creature
		else if(Chr4001_IsActive(11))
		{
			AddAbyssEvent(30, 0, LastCheckNo, EMIACautionEnum::Sub, FVector( 9925.f,  1242.f, 1870.f), 87);
		}
		// MIA_4_010_30Find Reg collapsed
		else if(Chr4001_IsActive(13))
		{
			AddAbyssEvent(30, 20, 400130, EMIACautionEnum::Sub, FVector(2340.f, 2650.f, 5485.f), 87);
		}

		// MIA_4_011_10Encounter with the cloaked boy
		if(Chr4011_IsActive(0))
		{
			AddAbyssEvent(30, 20, 401110, EMIACautionEnum::Sub, FVector(-3485.f, 2830.f, 5745.f));
		}
		// MIA_4_012_10Reg gets lost
		else if(Chr4011_IsActive(1))
		{
			AddAbyssEvent(30, 0, LastCheckNo, EMIACautionEnum::Sub, FVector(3152.f, -1649.f, 9.f), 92);
		}
		// MIA_4_013_10Meal break with Reg
		else if(Chr4011_IsActive(2))
		{
			AddAbyssEvent(30, 0, LastCheckNo, EMIACautionEnum::Sub, FVector(13008.f,  2014.f, 1539.f), 92);
		}
		// MIA_4_014_10"Attacked by a dangerous primeval creature"
		else if(Chr4011_IsActive(3))
		{
			if(Adv.PlayMapNo == 30)
			{
				// Map33's move point!
				AddAbyssEvent(30, 0, LastCheckNo, EMIACautionEnum::Sub, FVector(16732.f, 2839.f, 1582.f), 94);
			}
			else
			{
				// To the event location!
				AddAbyssEvent(33, 0, LastCheckNo, EMIACautionEnum::Sub, FVector(20.f, -2960.f, 2870.f), 94);
			}
		}
		// MIA_4_015_10"Rescue Riko from a primeval creature"
		else if(Chr4011_IsActive(5))
		{
			if(Adv.PlayMapNo == 33)
			{
				// Map30's move point!
				AddAbyssEvent(33, 0, LastCheckNo, EMIACautionEnum::Sub, FVector(-721.f, 8480.f, 8030.f), 95);
			}
			else
			{
				// To the event location!
				AddAbyssEvent(30, 0, LastCheckNo, EMIACautionEnum::Sub, FVector( 2123.f,  2961.f, 5352.f), 95);
			}
		}
		// MIA_4_015_30Join up with Riko at Reg's request
		else if(Chr4011_IsActive(7))
		{
			AddAbyssEvent(30, 10, 401530, EMIACautionEnum::Sub, FVector(9925.f, 1242.f, 2010.f), 96);
		}
		// MIA_4_015_40Guide to the collapsed Reg
		else if(Chr4011_IsActive(8))
		{
			AddAbyssEvent(30, 20, 401540, EMIACautionEnum::Sub, FVector(2340.f, 2650.f, 5485.f), 97);
		}

		if(false
			// MIA_4_018_10Have Nanachi eat the meal
			|| Chr4018_IsActive(0)
			// MIA_4_017_10Asked by Nanachi for cooking ingredients
			|| Chr4017_IsActive(0)
			// MIA_4_017_20Give cooking ingredients to Nanachi
			|| Chr4017_IsActive(1)
			// MIA_4_017_30Randomly occurring Nanachi errand
			|| Chr4017_IsActive(2)
			// MIA_4_017_40Clear the randomly occurring Nanachi errand
			|| Chr4017_IsActive(3)
		) {
			// To Nanachi!
			AddAbyssEvent(
				31, 80, LastCheckNo, EMIACautionEnum::Sub,
				FVector(390.f, -6537.f, 553.f),
				LastCheckNo == 401720 ? 98 : LastCheckNo == 401740 ? Chr4017_GetQuestNo() : 0
			);
		}

		if(false
			// MIA_4_019_10Encounter a stronger primeval creature
			|| Chr4019_IsActive(0)
			// MIA_4_019_20Battle with a stronger primeval creature ends
			|| Chr4019_IsActive(1)
		) {
			AddAbyssEvent(15, 0, LastCheckNo, EMIACautionEnum::Main, FVector(4690.f,-7615.f, -4318.f), 45);
		}
		else if(false
			// MIA_4_020_10Encounter with a stronger primeval creature (part 2)
			|| Chr4020_IsActive(0)
			// MIA_4_020_20Second battle with a stronger primeval creature ends
			|| Chr4020_IsActive(1)
		) {
			AddAbyssEvent(15, 0, LastCheckNo, EMIACautionEnum::Main, FVector(4257.f, -4917.f, -4356.f), 45);
		}
		// MIA_4_021_10Face-to-face with Ozen
		else if(Chr4021_IsActive(0) && Adv.PlayMapNo != 16)
		{
			// To Seeker Camp!
			AddAbyssEvent(15, 0, LastCheckNo, EMIACautionEnum::Main, FVector(-803.f, 3903.f, -3494.f), 133);
		}
		else if(false
			// MIA_4_022_20"On the way to the flower field with Marulk"
			|| Chr4022_IsActive(1)
			// MIA_4_023_10Find the flower field
			|| Chr4022_IsActive(2)
		) {
			AddAbyssEvent(
				18, 0, LastCheckNo, EMIACautionEnum::Sub,
				LastCheckNo == 402220 ? FVector(3638.f, 10036.f, 1157.f) :
										FVector(5938.f,  7160.f, 1157.f),
				100
			);
			if(Adv.PlayMapNo == 15 || Adv.PlayMapNo == 16)
			{
				// Map18's move point!
				AddAbyssEvent(15, 0, EvNo, EMIACautionEnum::Main, FVector(-2976.f, 10361.f, -3701.f), 100);
			}
		}

		if(false
			// MIA_4_025_10Meeting with Bondrewd
			|| Chr4025_IsActive(1)
			// MIA_4_026_10Hand over Bondrewd's requested item
			|| (Chr4025_IsActive(4) && Adv.CanClearQuest(104))
		) {
			// To Bondrewd!
			AddAbyssEvent(
				49, 50,
				LastCheckNo, EMIACautionEnum::Main,
				FVector(-6765.f, 3570.f, 60.f),
				LastCheckNo == 402510 ? 52 : 104
			);
		}

		if(false
			// MIA_4_025_20Talk to Prushka
			|| Chr4025_IsActive(3)
		) {
			// To Prushka!
			AddAbyssEvent(49, 230, 402520, EMIACautionEnum::Main, FVector(-7411.f, 683.f, 53.f));
		}

		// MIA_4_029_10Entrusted with a letter by Hablog
		if(Chr4029_IsActive(0))
		{
			// To Habo!
			AddAbyssEvent(14, 100, 402910, EMIACautionEnum::Sub, FVector(1084., 4573.f, -144.f));
		}

		if(false
			// MIA_4_031_20Letter contents
			|| Chr4031_IsActive(1)
			// MIA_4_032_20Delivery complete
			|| Chr4032_IsActive(1)
		) {
			// Map16to!
			EventStatus.AddEvent(16, 0, EMIACautionEnum::Sub, LastCheckNo);
			// To Seeker Camp!
			AddAbyssEvent(
				15, 0, LastCheckNo, EMIACautionEnum::Sub,
				FVector(-803.f, 3903.f, -3494.f),
				Chr4031_IsActive(1) ? 78 : 101
			);
		}

		// MIA_4_036_20Jiruo evaluates the cave raid
		if(Chr4036_IsActive(1))
		{
			// To the event location!
			AddAbyssEvent(5, 0, 403620, EMIACautionEnum::Sub, FVector(2440.f, 1990.f, -1888.f), 74);
		}

		// MIA_4_040_20Arrive at the 1st checkpoint
		if(Chr4040_IsActive(1))
		{
			// To the 1st checkpoint!
			AddAbyssEvent(4, 0, 404020, EMIACautionEnum::Main, FVector(5225.f, -1606.f, 398.f), 75);
		}
		// MIA_4_041_10Arrive at the 2nd checkpoint
		else if(Chr4040_IsActive(2))
		{
			// To the 2nd checkpoint!
			AddAbyssEvent(7, 0, 404110, EMIACautionEnum::Main, FVector(2469.f, 1143.f, 4109.f), 76);
		}
		// MIA_4_042_10Arrive at the 3rd checkpoint
		else if(Chr4040_IsActive(3))
		{
			// To the 3rd checkpoint!
			AddAbyssEvent(6, 0, 404210, EMIACautionEnum::Main, FVector(5263.f, 1774.f, 832.f), 77);
		}
		//---------------------------------------------------------------------
		//	Orphanage
		//---------------------------------------------------------------------
		// --- Jiruo(Report)
		if(false
			// MIA_3_007_10Deliver the recovered Relic
			|| Sub3005_IsActive(3)
			// MIA_3_028_40Report defeating the Head-tail
			|| Sub3028_IsActive(3)
		) {
			EventStatus.AddEvent(80, 140, EMIACautionEnum::Sub, LastCheckNo, 1);
		}
		// --- Jiruo(Main)
		else if(false
			// MIA_2_001_20Meeting the companions
			|| EvNo == 200120
			// MIA_2_003_10Report the fall accident to Jiruo
			|| EvNo == 200310
			// MIA_2_003_80Return to the orphanage
			|| EvNo == 200380
			// MIA_2_004_10Search for materials together with Tiare
			|| EvNo == 200410
			// MIA_2_004_30"Clear the request together with Tiare"
			|| EvNo == 200430
			// MIA_4_035_10Birth Festival preparations
			|| Chr4035_IsActive(0)
			// MIA_4_035_20Birth Festival held
			|| (Chr4035_IsActive(1) && Adv.CanClearQuest(73))
			// MIA_2_005_10Tiare is missing
			|| EvNo == 200510
			// MIA_2_005_30Return to the orphanage and talk to Jiruo
			|| EvNo == 200530
			// MIA_2_006_10Accept the promotion quest to Blue Whistle
			|| EvNo == 200610
			// MIA_2_006_20Complete the promotion quest to Blue Whistle
			|| EvNo == 200620
			// MIA_2_007_10Dangerous primeval creature investigation request
			|| EvNo == 200710
			// MIA_2_007_40Report on the primeval creatures and Tiare
			|| EvNo == 200740
			// MIA_2_007_50Accept the promotion quest to Moon Whistle
			|| EvNo == 200750
			// MIA_2_007_60Promote to Moon Whistle
			|| EvNo == 200760
		) {
			EventStatus.AddEvent(80, 140, EMIACautionEnum::Main, EvNo, 1);
		}
		// --- Jiruo(Accept)
		else if(false
			// MIA_3_005_10Accept a high-grade Relic recovery request
			|| Sub3005_IsActive(0)
			// MIA_3_021_10Accept the high-temperature region ecology survey
			|| Sub3021_IsActive(0)
			// MIA_3_028_10Accept request to defeat a Head-tail
			|| Sub3028_IsActive(0)
			// MIA_4_036_10Jiruo accompanies the cave raid
			|| Chr4036_IsActive(0)
			// MIA_4_037_10Hear about Lyza from Jiruo
			|| Chr4037_IsActive(0)
			// MIA_4_038_10Hear about Riko from Jiruo
			|| Chr4038_IsActive(0)
			// MIA_4_039_10Accompany Jiruo to Seeker Camp
			|| Chr4039_IsActive(0, 140)
		) {
			EventStatus.AddEvent(80, 140, EMIACautionEnum::Sub, LastCheckNo, 1);
		}

		// --- Nat(Main)
		if(false
			// MIA_2_001_30Listen to the explanation of the town facilities (system)
			|| EvNo == 200130
		) {
			EventStatus.AddEvent(80, 160, EMIACautionEnum::Main, 200130, 5);
		}
		// --- Nat(Accept)
		else if(false
			// MIA_4_040_10Asked by Nat for help
			|| Chr4040_IsActive(0)
		) {
			EventStatus.AddEvent(80, 160, EMIACautionEnum::Main, 404010, 3);
		}

		// --- Shiggy(Main)
		if(false
			// MIA_2_001_30Listen to the explanation of the town facilities (system)
			|| EvNo == 200130
		) {
			EventStatus.AddEvent(80, 150, EMIACautionEnum::Main, 200130, 5);
		}
		// --- Shiggy
		else if(false
			// --- Report
			// MIA_4_043_20Report the primeval creature to Shiggy
			|| Chr4043_IsActive(1)
			// MIA_4_044_20Report the primeval creature to Shiggy
			|| Chr4044_IsActive(1)
			// --- Accept
			// MIA_4_043_10Primeval creature survey request from Shiggy
			|| Chr4043_IsActive(0)
			// MIA_4_044_10Relic survey request from Shiggy
			|| Chr4044_IsActive(0)
			// -- small talk
			// MIA_4_045_10Obtain primeval creature info from Shiggy
//			|| Chr4045_IsActive(0)
		) {
			EventStatus.AddEvent(80, 150, EMIACautionEnum::Sub, LastCheckNo, 5);
		}

		// --- Kiyui
		if(false
			// MIA_4_046_10Talk to Kiyui
			|| Chr4046_IsActive(0)
			// MIA_4_048_10Give an item to Kiyui
			|| Chr4048_IsActive(0)
		) {
			EventStatus.AddEvent(80, 170, EMIACautionEnum::Sub, LastCheckNo, 5);
		}

		// --- Belchero(Main)
		if(false
			// MIA_2_006_30Promote to Blue Whistle
			|| EvNo == 200630
		) {
			EventStatus.AddEvent(80, 130, EMIACautionEnum::Main, 200630, 4);
		}

		// --- Kanoa(Report and accept)
		if(false
			// MIA_3_014_10Forgotten-item retrieval request
			|| Sub3014_IsActive(0)
			|| Sub3014_IsActive(1)
			// MIA_3_015_10Additional forgotten-item retrieval request
			|| Sub3014_IsActive(3)
			// MIA_3_016_10Forgotten-item retrieval report
			|| Sub3014_IsActive(5)
		) {
			EventStatus.AddEvent(80, 490, EMIACautionEnum::Sub, LastCheckNo, 1);
		}

		// --- Bulletin board
		if(false
			// MIA_3_017_10If Accept a request to offer a Relic, bulletin board enabled
			|| Sub3017_IsActive(0)
			// MIA_3_017_30If Report request completion, bulletin board enabled
			|| Sub3017_IsActive(2)
		) {
			EventStatus.AddEvent(80, 900, EMIACautionEnum::Sub, LastCheckNo, 1);
		}
		//---------------------------------------------------------------------
		//	Orth
		//---------------------------------------------------------------------
		// Cave Raider Guild Headquarters
		if(false
			// MIA_3_003_20Reunion with Detchuanga
			|| Sub3003_IsActive(1)
		) {
			EventStatus.AddEvent(60, 0, EMIACautionEnum::Main, 300320, 1);
		}
		else if(false
			// --- Report
			// MIA_2_008_20Promote to Black Whistle
			|| EvNo == 200820
			// MIA_3_013_20Deliver the entrusted Relic
			|| Sub3012_IsActive(3)
			// MIA_3_018_20Deliver a large quantity of samples
			|| Sub3018_IsActive(1)
			// MIA_3_022_20Deliver the Mail Balloon letter to the Cave Raider Guild
			|| Sub3022_IsActive(1)
			// MIA_3_024_30Report on the ecological survey of the unexplored region
			|| Sub3024_IsActive(2)
			// MIA_3_026_20Legendary recipe tasting
			|| Sub3026_IsActive(2)
			// --- Accept
			// MIA_2_008_10Accept the Black Whistle promotion quest
			|| EvNo == 200810
			// MIA_3_018_10Accept request to collect a large amount of samples
			|| Sub3018_IsActive(0)
			// MIA_3_023_10Accept request to deliver Big Gondola parts
			|| Sub3023_IsActive(0)
			// MIA_3_024_10Requested to survey the unexplored area
			|| Sub3024_IsActive(0)
			// MIA_3_026_10Legendary recipe
			|| Sub3026_IsActive(1)
		) {
			if(EvNo == 200810 || EvNo == 200820)
			{
				EventStatus.AddEvent(60, 0, EMIACautionEnum::Main, EvNo, 1);
			}
			else
			{
				EventStatus.AddEvent(60, 0, EMIACautionEnum::Sub, LastCheckNo, 1);
			}
		}

		// Laffi's shop
		if(false
			// --- Report
			// MIA_4_029_20Deliver Habo's letter to Laffi
			|| Chr4029_IsActive(1)
			// MIA_4_030_20Opening10Anniversary celebration
			|| Chr4030_IsActive(1)
			// MIA_4_033_20Trouble resolved
			|| Chr4033_IsActive(1)
			// MIA_4_034_20Mio visits the shop
			|| Chr4034_IsActive(1)
			// --- Accept
			// MIA_4_030_10Opening10Anniversary celebration preparations
			|| Chr4030_IsActive(0)
			// MIA_4_031_10Letter to Uncle Habo
			|| Chr4031_IsActive(0)
			// MIA_4_032_10Spice delivery
			|| Chr4032_IsActive(0)
			// MIA_4_033_10Trouble occurs
			|| Chr4033_IsActive(0)
			// MIA_4_034_10Spirit of hospitality
			|| Chr4034_IsActive(0)
			// --- small talk
			// MIA_4_027_10Hear about White Whistles from Habo
			|| Chr4027_IsActive(0)
			// MIA_4_028_10 Hear about White Whistles from Habo again
			|| Chr4028_IsActive(0)

		) {
			EventStatus.AddEvent(60, 0, EMIACautionEnum::Sub, LastCheckNo, 4);
		}

		// Caravan Fleet
		if(false
			// MIA_3_002_10Accept Mio's request to obtain medicinal herbs
			|| Sub3002_IsActive(0)
			// MIA_3_002_20Turn in the medicinal herbs Mio requested
			|| Sub3002_IsActive(1)
			// MIA_3_003_10Ask Mio about Detchuanga's situation
			|| Sub3003_IsActive(0)
		) {
			EventStatus.AddEvent(60, 0, EMIACautionEnum::Main, LastCheckNo, 5);
		}
		else if(false
			// --- small talk
			// MIA_4_049_10Tell heroic tales to Mio
			|| Chr4049_IsActive(0)
			// MIA_4_050_10Teach Mio Abyss cooking
			|| Chr4050_IsActive(0)
		) {
			EventStatus.AddEvent(60, 0, EMIACautionEnum::Sub, LastCheckNo, 5);
		}
		//---------------------------------------------------------------------
		//	Seeker Camp
		//---------------------------------------------------------------------
		// --- Ozen
		if(false
			// --- Report
			// MIA_4_024_20Lost the battle against serious Ozen
			|| Chr4024_IsActive(2)
			// MIA_4_039_20Face-to-face with Ozen together with Jiruo
			|| Chr4039_IsActive(1, 40)
			// --- Accept
			// MIA_4_024_10"All-out battle with Ozen"(M16)
			|| Chr4024_IsActive(0)
		) {
			EventStatus.AddEvent(16, 40, EMIACautionEnum::Sub, LastCheckNo, 3);
			// To Seeker Camp!
			AddAbyssEvent(
				15, 0, LastCheckNo, EMIACautionEnum::Sub,
				FVector(-803.f, 3903.f, -3494.f),
				Chr4039_IsActive(1, 40) ? 80 : 0
			);
		}
		else if(false
			// --- small talk
			// MIA_4_021_10Face-to-face with Ozen
			|| (Chr4021_IsActive(0) && Adv.PlayMapNo == 16)
		) {
			EventStatus.AddEvent(16, 40, EMIACautionEnum::Main, LastCheckNo, 1);
		}

		// --- Marulk
		if(false
			// --- Report
			// MIA_3_011_10Give the letter to Marulk
			|| Sub3009_IsActive(3)
			// --- Accept
			// MIA_3_009_10Accept a search request for a Moon Whistle Cave Raider
			|| Sub3009_IsActive(0)
			// MIA_4_022_10Go look for antidote herbs with Marulk
			|| Chr4022_IsActive(0)
		) {
			EventStatus.AddEvent(16, 180, EMIACautionEnum::Sub, LastCheckNo, 1);
			// To Seeker Camp!
			AddAbyssEvent(
				15, 0, LastCheckNo, EMIACautionEnum::Sub,
				FVector(-803.f, 3903.f, -3494.f),
				Sub3009_IsActive(3) ? 62 : 0
			);
		}
		//---------------------------------------------------------------------
		//	Fast travel control
		//---------------------------------------------------------------------
		Adv.bNotFastTravel = (false
			// MIA_3_020_30Rescue team arrives at the extreme cold area
			|| Sub3020_IsActive(2)
			// MIA_3_021_40Rescue team arrives at the scorching area
			|| Sub3021_IsActive(3)
			// MIA_4_021_10Face-to-face with Ozen
			|| Chr4021_IsActive(0)
			// MIA_4_022_20"On the way to the flower field with Marulk"
			|| Chr4022_IsActive(1)
			// MIA_4_023_10Find the flower field
			|| Chr4022_IsActive(2)
			// MIA_4_031_21After the letter contents
			|| Chr4031_IsActive(2)
			// MIA_4_032_21After delivery complete
			|| Chr4032_IsActive(2)
			// MIA_4_039_20Face-to-face with Ozen together with Jiruo
			|| Chr4039_IsActive(1, 40)
		 	// MIA_4_036_20Jiruo evaluates the cave raid
		 	|| Chr4036_IsActive(1)
			// Riko in progress
			|| GetEvVal(EEventValue::CHR_RIKO) >= 2
			// Reg in progress
			|| GetEvVal(EEventValue::CHR_REG) >= 1
		);

		// Dump event state
		EventStatus.DebugDump("Update");

		Log("UpdateEventState End(" + EvNo + ") ----------------");
	}
	//*************************************************************************
	//	Whether the quest is open
	//*************************************************************************
	bool IsQuestOpened(const int CharaID = 0) const
	{
		// Check the quest counter
		if(CharaID != 0 && (false
			|| !EventStatus.CanEventOrders(CharaID)
			|| Adv.HasClientQuest(CharaID)
		)) return false;

		const int EvNo = GetEventNo();

		// Shiggy
		if(CharaID == 150 && EvNo >= GetEvVal(EEventValue::NEXT_TALK_SHIGGY)) return false;
		// Kiyui
		if(CharaID == 170 && EvNo >= GetEvVal(EEventValue::NEXT_TALK_KIYUI)) return false;

		// Main scenario number check
		return (true
			// After reporting the fall accident
			&& EvNo >= 200320
			// Not during the Tiare search
			&& !(EvNo >= 200520 && EvNo <= 200530)
			// MIA_4_040Nat's Feelings is not in progress
			// MIA_4_041"Fight" is not in progress
			// MIA_4_042"Friends" is not in progress
			&& GetEvVal(EEventValue::CHR_NAT) <= 0
		);
	}
	//*************************************************************************
	//	Event progress check during block
	//*************************************************************************
	void EventProgressCheck()
	{
		const int EvNo    = GetEventNo();
		const int Cleared = GetEvVal(EEventValue::CLEARED_QUEST_COUNT);

		// MIA_2_003_81"Return to the orphanage" (Move)
		if(EvNo == 200381)
		{
			if(true
				// MIA_4_040Nat cleared
				&& IsEvCleared(EEventValue::CHR_NAT)
			) {
				// MIA_2_004_10To "Search for materials together with Tiare"
				SetEventNo(200410);
			}
		}
		// MIA_2_004_31"Clear the request together with Tiare" (Move)
		else if(EvNo == 200431)
		{
			if(true
				// MIA_4_035Orphanage Anniversary cleared
				&& IsEvCleared(EEventValue::CHR_ANNIVERSARY)
				// Town Request 1 cleared
				&& Adv.IsClearedQuest(40)
			) {
				// MIA_2_005_10To "Tiare is missing"
				SetEventNo(200510);
			}
		}
		// MIA_2_005_31Return to the orphanage and talk to Jiruo (move)
		else if(EvNo == 200531)
		{
			if(true
				// MIA_3_003Relic Collector: Part 3 cleared
				&& IsEvCleared(EEventValue::SUB_RELIC_COLLECTOR_3)
				// Clear 3 quests
//				&& Cleared >= 3
			) {
				// MIA_2_006_10To "Accept the promotion quest to Blue Whistle"
				SetEventNo(200610);
			}
		}
		// MIA_2_007_41Report on the primeval creatures and Tiare (move)
		else if(EvNo == 200741)
		{
			if(true
				// MIA_4_021Seeker Camp 3 cleared
				&& IsEvCleared(EEventValue::CHR_MONITORING_BASE_3)
				// Clear 3 quests
//				&& Cleared >= 3
			) {
				// MIA_2_007_50Accept the promotion quest to Moon Whistle
				SetEventNo(200750);
			}
		}
		//	MIA_2_007_81Nanachi's first appearance (move)
		else if(EvNo == 200781)
		{
			if(true
				// MIA_3_004Relic Collector: Part 4 cleared
				&& IsEvCleared(EEventValue::SUB_RELIC_COLLECTOR_4)
				// Clear 3 quests
//				&& Cleared >= 3
			) {
				// MIA_2_008_10Accept the Black Whistle promotion quest
				SetEventNo(200810);
			}
		}
/*
		// MIA_2_003_81"Return to the orphanage" (Move)
		// Tiare is missing after clearing 1 quest
		if(GetEventNo() == 200381 && GetEvVal(EEventValue::QUEST_CLEAR_COUNT) >= 1)
		{
			TalkTiare.Hide();
		}
*/
	}
	//*************************************************************************
	//	PhaseAccording ton0~n5Return
	//*************************************************************************
	private int Select(
		int Phase, int n0, int n1, int n2, int n3 = 0, int n4 = 0, int n5 = 0
	) {
		switch(Phase)
		{
			case 0: return n0;
			case 1: return n1;
			case 2: return n2;
			case 3: return n3;
			case 4: return n4;
			case 5: return n5;
		}
		return 0;
	}
//*****************************************************************************
//	Subquest
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_007_70Near miss with Riko and Reg
	//*************************************************************************
	bool Deep2007_IsActive()
	{
		return (true
			// [Moon Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Moon)
			// MIA_2_007_80Before "Nanachi's first appearance"
			&& GetEventNo() < 200781
			// MIA_2_007_70Near miss with Riko and Reg
			&& !GetEvFlag(EEventFlag::DEEP_NEARLY_MISSED)
		);
	}
	//*************************************************************************
	//	MIA_2_009_23It was an eyeball
	//*************************************************************************
	bool Deep2009_IsActive()
	{
		return (true
			// 2nd playthrough onward
			&& Adv.GI.PlayCount >= 2
			// MIA_2_009_23It was an eyeball
			&& !GetEvFlag(EEventFlag::DEEP_GET_TIARES_EYES)
			// MIA_3_004Relic Collector: Hidden Event, not cleared
			&& !IsEvCleared(EEventValue::SUB_RELIC_COLLECTOR_S)
		);
	}
	//*************************************************************************
	//	MIA_3_001 Side Quest arc Relic Collector: Part 1
	//*************************************************************************
	bool Sub3001_IsActive(const int Phase)
	{
		bool Result = (true
			// MIA_2_003_81"Return to the orphanage" (Move)
			&& GetEventNo() == 200381
			&& IsEvActive(
				// MIA_3_001"Relic Collector: Part 1" not cleared
				EEventValue::SUB_RELIC_COLLECTOR_1,
				// MIA_3_001_10Find a collapsed person
				// MIA_3_001_20Find the hired Cave Raider
				Phase
			   )
		);

		if(Result) LastCheckNo = 300110 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_3_002 Side Quest arc Relic Collector: Part 2
	//*************************************************************************
	bool Sub3002_IsActive(const int Phase)
	{
		// Have not gathered the collectibles
		if(Phase == 1 && !Adv.CanClearQuest(55)) return false;

		bool Result = (true
			// MIA_2_005_31Return to the orphanage and talk to Jiruo (move)
			&& GetEventNo() == 200531
			&& IsEvActive(
				 // MIA_3_002"Relic Collector: Part 2" not cleared
				 EEventValue::SUB_RELIC_COLLECTOR_2,
				 // MIA_3_002_10Accept Mio's request to obtain medicinal herbs
				 // MIA_3_002_20Turn in the medicinal herbs Mio requested
				 Phase
			   )
		);

		if(Result) LastCheckNo = 300210 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_3_003 Side Quest arc Relic Collector: Part 3
	//*************************************************************************
	bool Sub3003_IsActive(const int Phase)
	{
		bool Result = (true
			&& IsEvActive(
				 // MIA_3_003"Relic Collector: Part 3" not cleared
				 EEventValue::SUB_RELIC_COLLECTOR_3,
				 // MIA_3_003_10Ask Mio about Detchuanga's situation
				 // MIA_3_003_20Reunion with Detchuanga
				 Phase,
				 // MIA_3_002Relic Collector: Part 2 cleared
				 EEventValue::SUB_RELIC_COLLECTOR_2
			   )
		);

		if(Result) LastCheckNo = 300310 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_3_004 Side Quest arc Relic Collector: Part 4
	//*************************************************************************
	bool Sub3004_IsActive(const int Phase)
	{
		bool Result = (true
			// MIA_2_007_60"Promote to Moon Whistle" already cleared
			&& GetEventNo() >= 200780
			&& IsEvActive(
				 // MIA_3_004"Relic Collector: Part 4" not cleared
				 EEventValue::SUB_RELIC_COLLECTOR_4,
				 // MIA_3_004_10Encounter with Detchuanga in the Abyss
				 // MIA_3_004_20Find Detchuanga's escort
				 Phase
			   )
		);

		if(Result) LastCheckNo = 300410;
		return Result;
	}
	//*************************************************************************
	//	MIA_3_004 Side Quest arc Relic Collector: Hidden Event
	//*************************************************************************
	bool Sub3004_ExActive(const int Phase)
	{
		bool Result = (true
			// 2nd playthrough onward
			&& Adv.GI.PlayCount >= 2
			&& IsEvActive(
				 // MIA_3_004Relic Collector: Hidden Event, not cleared
				 EEventValue::SUB_RELIC_COLLECTOR_S,
				 // MIA_3_004_50Showdown with Detchuanga
				 // MIA_3_004_60Battle with Detchuanga ended
				 Phase,
				 // MIA_3_004Relic Collector: Part 4 cleared
				 EEventValue::SUB_RELIC_COLLECTOR_4
			   )
		);

		if(Result) LastCheckNo = 300450 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_3_005 Subquest arc: Mysterious Cave Raiding Party 1
	//*************************************************************************
	bool Sub3005_IsActive(const int Phase, const int CharaID = 140)
	{
		// Have not gathered the collectibles
		if(Phase == 2 && !Adv.CanClearQuest(59)) return false;

		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(140))
			// Jiruo
			&& CharaID == 140
			// [Blue Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Blue)
			&& IsEvActive(
				 // MIA_3_005"Mysterious Cave Raiding Party 1" not cleared
				 EEventValue::SUB_CAVE_RAIDER,
				 // MIA_3_005_10"Mysterious Cave Raiding Party"
				 // MIA_3_006_10Find the requested recovery Relic
				 // MIA_3_006_20Battle with the cave raiding party ended
				 // MIA_3_007_10Deliver the recovered Relic
				 Phase
			   )
		);

		if(Result) LastCheckNo = Select(Phase, 300510, 300610, 300620, 300710);
		return Result;
	}
	//*************************************************************************
	//	MIA_3_009 Subquest arc: Trap of the Abyss 1
	//	MIA_3_010 Subquest arc: Trap of the Abyss 2
	//	MIA_3_011 Subquest arc: Trap of the Abyss 3
	//*************************************************************************
	bool Sub3009_IsActive(const int Phase, const int CharaID = 180)
	{
		bool Result = (true
			// Marulk
			&& CharaID == 180
			// [Moon Whistle] or higher(MIA_4_023is Moon Whistle or above, so no check needed)
			// MIA_4_031Laffi 2 is not in progress
			&& GetEvVal(EEventValue::CHR_LAFFY_2) <= 0
			// MIA_4_032Laffi 3 is not in progress
			&& GetEvVal(EEventValue::CHR_LAFFY_3) <= 0
			&& IsEvActive(
				 // MIA_3_009"Trap of the Abyss" not cleared
				 EEventValue::SUB_ABYSSAL_TRAP,
				 // MIA_3_009_10Accept a search request for a Moon Whistle Cave Raider
				 // MIA_3_010_10Find the stranded Moon Whistle Cave Raider
				 // MIA_3_010_20Hand the splint to the Cave Raider
				 // MIA_3_011_10Give the letter to Marulk
				 Phase,
				 // MIA_4_023Seeker Camp 5 cleared
				 EEventValue::CHR_MONITORING_BASE_4
			   )
		);

		if(Result) LastCheckNo = Select(Phase, 300910, 301010, 301020, 301110);
		return Result;
	}
	//*************************************************************************
	//	MIA_3_012 Subquest arc: Cave Raider's Pride 1
	//	MIA_3_013 Subquest arc: Cave Raider's Pride 2
	//*************************************************************************
	bool Sub3012_IsActive(const int Phase)
	{
		bool Result = (true
			// [Black Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Black)
			&& IsEvActive(
				 // MIA_3_012"Cave Raider's Pride" not cleared
				 EEventValue::SUB_EXPLORERS_PRIDE,
				 // MIA_3_012_10Find the attacked Black Whistle
				 // MIA_3_012_20Battle with the Orb Piercer
				 // MIA_3_013_10After the battle with the Orb Piercer
				 // MIA_3_013_20Deliver the entrusted Relic
				 Phase
			   )
		);

		if(Result) LastCheckNo = Select(Phase, 301210, 301220, 301310, 301320);
		return Result;
	}
	//*************************************************************************
	//	MIA_3_014 Subquest arc: Forgotten Item 1
	//	MIA_3_015 Subquest arc: Forgotten Item 2
	//	MIA_3_016 Subquest arc: Forgotten Item 3
	//*************************************************************************
	bool Sub3014_IsActive(const int Phase)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& (Phase >= 2 || IsQuestOpened())
			// [Moon Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Moon)
			&& IsEvActive(
				 // MIA_3_014"Forgotten Item" not cleared
				 EEventValue::SUB_LOST_AND_FOUND,
				 // Before accepting the quest
				 // MIA_3_014_10Forgotten-item retrieval request
				 // MIA_3_014_20After lost item recovery
				 // MIA_3_015_10Additional forgotten-item retrieval request
				 // MIA_3_015_20Crimson splitjaw encounter
				 // MIA_3_016_10Forgotten-item retrieval report
				 // MIA_3_016_11Hold in the classroom for a while
				 Phase
			   )
		);

		if(Result) LastCheckNo = Select(Phase, 301400, 301410, 301420, 301510, 301520, 301610);
		return Result;
	}
	//*************************************************************************
	//	MIA_3_017 Subquest arc: A Certain Wish
	//*************************************************************************
	bool Sub3017_IsActive(const int Phase)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened())
			// MIA_2_004_30Clear the request together with Tiare already cleared
			&& GetEventNo() > 200430
			&& IsEvActive(
				 // MIA_3_017"A Certain Wish" not cleared
				 EEventValue::SUB_WISH,
				 // MIA_3_017_10Accept a request to offer a Relic
				 // MIA_3_017_20Offer a Relic to the deceased
				 // MIA_3_017_30Report request completion
				 Phase
			   )
		);

		if(Result) LastCheckNo = 301710 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_3_018 Subquest arc: Poison Research
	//*************************************************************************
	bool Sub3018_IsActive(const int Phase)
	{
		// Have not gathered the collectibles
		if(Phase == 1 && !Adv.CanClearQuest(69)) return false;

		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(300))
			// [Black Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Black)
			&& IsEvActive(
				 // MIA_3_018"Poison Research" not cleared
				 EEventValue::SUB_POISON_RESEARCH,
				 // MIA_3_018_10Accept request to collect a large amount of samples
				 // MIA_3_018_20Deliver a large quantity of samples
				 Phase
			   )
		);

		if(Result) LastCheckNo = 301810 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_3_019 Subquest arc: Legendary robot (interference device)
	//*************************************************************************
	bool Sub3019_IsActive(const int RobotNo)
	{
		switch(RobotNo)
		{
			// Interference device 1
			case 1:
			{
				// MIA_2_006_11First encounter with the 1st Layer interference device (move)
				if(GetEventNo() == 200611)
				{
					LastCheckNo = 200611;
					return true;
				}
				break;
			}
			// Interference Device 2
			case 2:
			{
				// MIA_2_007_51Accept the Moon Whistle promotion quest (move)
				if(GetEventNo() == 200751)
				{
					LastCheckNo = 200751;
					return true;
				}
				break;
			}
			// Interference device 3
			case 3:
			{
				if(true
					// MIA_3_004_20Find Detchuanga's escort is in progress
					&& Sub3004_IsActive(1)
					// MIA_3_019_60First encounter with Interference Device 3
					&& !GetEvFlag(EEventFlag::DEFEAT_ENEMY_1620)
				) {
					LastCheckNo = 301960;
					return true;
				}
				break;
			}
			// Interference Device 4
			case 4:
			{
				// MIA_2_008_11Accept the Black Whistle promotion quest (move)
				if(GetEventNo() == 200811)
				{
					LastCheckNo = 200811;
					return true;
				}
				break;
			}
		}
		return false;
	}
	//*************************************************************************
	//	MIA_3_020 Subquest arc: Extreme Cold Survival
	//*************************************************************************
	bool Sub3020_IsActive(const int Phase)
	{
		bool Result = (true
			// [Moon Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Moon)
			&& IsEvActive(
				 // MIA_3_020"Extreme Cold Survival" not cleared
				 EEventValue::SUB_FRIGID_SURVIVAL,
				 // MIA_3_020_10Eerie earth rumble (extreme cold version)
				 // MIA_3_020_20Trapped in the frigid area
				 // MIA_3_020_30Rescue team arrives at the extreme cold area
				 Phase
			   )
		);

		if(Result) LastCheckNo = 302010 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_3_021 Subquest arc: Scorching Survival
	//*************************************************************************
	bool Sub3021_IsActive(const int Phase, const int CharaID = 140)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(140))
			// Jiruo
			&& CharaID == 140
			// [Moon Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Moon)
			&& IsEvActive(
				 // MIA_3_021"Scorching Survival" not cleared
				 EEventValue::SUB_BURNING_SURVIVAL,
				 // MIA_3_021_10Accept the high-temperature region ecology survey
				 // MIA_3_021_20Ominous earth rumble (scorching version)
				 // MIA_3_021_30Trapped in the scorching area
				 // MIA_3_021_40Rescue team arrives at the scorching area
				 Phase
			   )
		);

		if(Result) LastCheckNo = 302110 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_3_022 Subquest arc: Mail Balloon
	//*************************************************************************
	bool Sub3022_IsActive(const int Phase)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& IsQuestOpened()
			&& IsEvActive(
				 // MIA_3_022"Mail Balloon" not cleared
				 EEventValue::SUB_TELEGRAM_SHIP,
				 // MIA_3_022_10Discover a fallen Mail Balloon
				 // MIA_3_022_20Deliver the Mail Balloon letter to the Cave Raider Guild
				 Phase
			   )
		);

		if(Result) LastCheckNo = 302210 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_3_023 Subquest arc: Move! Gondola
	//*************************************************************************
	bool Sub3023_IsActive(const int Phase)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(300))
			// After accepting Town Quest 1
			&& Adv.HasOrderQuest(40, true)
			&& IsEvActive(
				 // MIA_3_023"Move! Gondola" not cleared
				 EEventValue::SUB_MOVE_GONDOLA,
				 // MIA_3_023_10Accept request to deliver Big Gondola parts
				 // MIA_3_023_20Deliver repair parts to the Big Gondola
				 Phase
			   )
		);

		if(Result) LastCheckNo = 302310 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_3_024 Subquest arc: Ecology Survey
	//*************************************************************************
	bool Sub3024_IsActive(const int Phase)
	{
		if(Phase == 2 && !Adv.CanClearQuest(58)) return false;

		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(300))
			// [Blue Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Blue)
			&& IsEvActive(
				 // MIA_3_024"Ecology Survey" not cleared
				 EEventValue::SUB_BIOLOGICAL_RESEARCH,
				 // MIA_3_024_10Requested to survey the unexplored area
				 // MIA_3_024_20Ecological survey of the unexplored region ended
				 // MIA_3_024_30Report on the ecological survey of the unexplored region
				 Phase
			   )
		);

		if(Result) LastCheckNo = 302410 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_3_026 Subquest arc: Legendary Recipe
	//*************************************************************************
	bool Sub3026_IsActive(const int Phase)
	{
		if(GetEvVal(EEventValue::SUB_LEGENDARY_RECIPE) == 0)
		{
			SetEvVal(EEventValue::SUB_LEGENDARY_RECIPE, 1);
		}

		// Have not gathered the collectibles
		if(Phase == 2 && !Adv.CanClearQuest(70)) return false;

		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 1 || IsQuestOpened(300))
			// [Black Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Black)
			&& IsEvActive(
				 // MIA_3_026"Legendary Recipe" not cleared
				 EEventValue::SUB_LEGENDARY_RECIPE,
				 // Before accepting the quest
				 // MIA_3_026_10Legendary recipe
				 // MIA_3_026_20Legendary recipe tasting
				 Phase
			   )
		);

		if(Result) LastCheckNo = 302600 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_3_028 Subquest arc: Companions
	//*************************************************************************
	bool Sub3028_IsActive(const int Phase, const int CharaID = 140)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(140))
			// Jiruo
			&& CharaID == 140
			// [Moon Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Moon)
			&& IsEvActive(
				 // MIA_3_028"Companions" not cleared
				 EEventValue::SUB_FRIEND,
				 // MIA_3_028_10Accept request to defeat a Head-tail
				 // MIA_3_028_20Cave Raider attacked by a Head-tail
				 // MIA_3_028_30Battle with the Head-tail ended
				 // MIA_3_028_40Report defeating the Head-tail
				 Phase
			   )
		);

		if(Result) LastCheckNo = 302810 + Phase * 10;
		return Result;
	}
//*****************************************************************************
//	Character quest
//*****************************************************************************
	//*************************************************************************
	//	Whether a Riko event is occurring
	//*************************************************************************
	bool Chr4001_IsActive(const int Phase)
	{
		const int EvValRiko = GetEvVal(EEventValue::CHR_RIKO);
		const int EvValReg  = GetEvVal(EEventValue::CHR_REG);

		bool Result = (true
			// [Moon Whistle] or higher(MIA_2_007_80is Moon Whistle or above, so no check needed)
			// MIA_2_007_80Nanachi's first appearance cleared
			&& GetEventNo() > 200780
			// MIA_2_008_30Reunion with best friend Tiare not cleared(No check needed because it blocks progress)
			// Riko-related events not cleared
			&& EvValRiko >= 0
			// MIA_4_001_10Encounter with the girl who got a stomachache
			// MIA_4_002_10Hand medicinal grass to the girl
			// MIA_4_003_10Riko talks passionately about whistles
			// MIA_4_005_10Riko talks passionately about primeval creatures
			// MIA_4_004_10Riko speaks passionately about Relics
			// MIA_4_006_10Riko speaks passionately about the Abyss
			// MIA_4_006_20Find Reg in the Unyielding Flower Garden
			// MIA_4_007_10Battle with the illusion-showing enemy ended
			// MIA_4_007_20Riko's home cooking, part 1
			// MIA_4_008_10Riko's home cooking 2
			// MIA_4_009_10Riko's home cooking, part 3
			// MIA_4_010_10Reencounter a deadly primeval creature
			// MIA_4_010_20Battle with the primeval creature ended
			// MIA_4_010_30Find Reg collapsed
			// MIA_4_010_40Continue guarding the collapsed Reg
			// MIA_4_010_50Collapsed Reg wakes up
			&& EvValRiko == Phase
		);

		if(Result)
		{
			LastCheckNo = (
				EvValRiko <=  5 ? Select(Phase     , 400110, 400210, 400310, 400510, 400410, 400610) :
				EvValRiko <= 11 ? Select(Phase -  6, 400620, 400710, 400720, 400810, 400910, 401010) :
								  Select(Phase - 12, 401020, 401030, 401040, 401050)
			);
		}
		return Result;
	}
	//*************************************************************************
	//	MIA_4_011 Character quest arc: Reg 1
	//	MIA_4_012 Character quest arc: Reg 2
	//	MIA_4_013 Character quest arc: Reg 3
	//	MIA_4_014 Character quest arc: Reg 4
	//	MIA_4_015 Character quest arc: Reg 5
	//*************************************************************************
	bool Chr4011_IsActive(const int Phase)
	{
		const int EvValRiko = GetEvVal(EEventValue::CHR_RIKO);
		const int EvValReg  = GetEvVal(EEventValue::CHR_REG);

		bool Result = (true
			// [Moon Whistle] or higher(MIA_2_007_80is Moon Whistle or above, so no check needed)
			// MIA_2_007_80Nanachi's first appearance cleared
			&& GetEventNo() > 200780
			// MIA_2_008_30Reunion with best friend Tiare not cleared(No check needed because it blocks progress)
			// Reg-related events not cleared
			&& EvValReg >= 0
			// MIA_4_011_10Encounter with the cloaked boy
			// MIA_4_012_10Reg gets lost
			// MIA_4_013_10Meal break with Reg
			// MIA_4_014_10"Attacked by a dangerous primeval creature"
			// MIA_4_014_20Battle with the primeval creatures ended
			// MIA_4_015_10"Rescue Riko from a primeval creature"
			// MIA_4_015_20Battle with some primeval creature ended
			// MIA_4_015_30Join up with Riko at Reg's request
			// MIA_4_015_40Guide to the collapsed Reg
			&& EvValReg == Phase
		);

		if(Result)
		{
			LastCheckNo = (
				EvValReg <= 3 ? 401110 + Phase * 100 :
				EvValReg == 4 ? 401420 :
								401510 + Phase * 110
			);
		}
		return Result;
	}
	//*************************************************************************
	//	MIA_4_017 Character Quest arc: Request from Nanachi
	//*************************************************************************
	bool Chr4017_IsActive(const int Phase)
	{
		// Have not gathered the collectibles
			 if(Phase == 1 && !Adv.CanClearQuest(98)) return false;
		// Have the randomly occurring Nanachi errand items been gathered?
		else if(Phase == 3 && !Adv.CanClearQuest(Chr4017_GetQuestNo())) return false;

		bool Result = (true
			// Can the quest be accepted?
			&& ((Phase != 0 && Phase != 2) || IsQuestOpened(80))
			// [Moon Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Moon)
			&& IsEvActive(
				 // MIA_4_017"Request from Nanachi" not cleared
				 EEventValue::CHR_NANACHI_REQUEST,
				 // MIA_4_017_10Asked by Nanachi for cooking ingredients
				 // MIA_4_017_20Give cooking ingredients to Nanachi
				 // MIA_4_017_30Randomly occurring Nanachi errand
				 // MIA_4_017_40Clear the randomly occurring Nanachi errand
				 Phase,
				 // MIA_4_016"Nanachi" already cleared
				 EEventValue::CHR_NANACHI
			   )
		);

		if(Result) LastCheckNo = 401710 + Phase * 10;
		return Result;
	}

	//	Get Nanachi's quest number
	int Chr4017_GetQuestNo()
	{
		return 134 + GetEvVal(EEventValue::CHR_NANACHI_QUEST_NO);
	}
	//*************************************************************************
	//	MIA_4_018 Character Quest arc: A Meal for Nanachi
	//*************************************************************************
	bool Chr4018_IsActive(const int Phase)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& IsQuestOpened(80)
			// [Moon Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Moon)
			// Has a meal
			&& HasItem(EItemKind::IK_Cuisine, true, 1)
			// MIA_4_018"A meal for Nanachi" not cleared
			&& !IsEvCleared(EEventValue::CHR_NANACHI_COOKING)
			// MIA_4_017Request from Nanachi cleared
			&& IsEvCleared(EEventValue::CHR_NANACHI_REQUEST)
		);

		if(Result) LastCheckNo = 401810;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_019 Character quest arc: Seeker Camp 1
	//*************************************************************************
	bool Chr4019_IsActive(const int Phase)
	{
		bool Result = (true
			// MIA_2_007_41Report on the primeval creatures and Tiare (move)
			&& GetEventNo() == 200741
			&& IsEvActive(
				 // MIA_4_019"Seeker Camp 1" not cleared
				 EEventValue::CHR_MONITORING_BASE_1,
				 // MIA_4_019_10Encounter a stronger primeval creature
				 // MIA_4_019_20Battle with a stronger primeval creature ends
				 Phase
			   )
		);

		if(Result) LastCheckNo = 401910 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_020 Character quest arc: Seeker Camp 2
	//*************************************************************************
	bool Chr4020_IsActive(const int Phase)
	{
		bool Result = (true
			&& IsEvActive(
				 // MIA_4_020"Seeker Camp 2" not cleared
				 EEventValue::CHR_MONITORING_BASE_2,
				 // MIA_4_020_10Encounter with a stronger primeval creature (part 2)
				 // MIA_4_020_20Second battle with a stronger primeval creature ends
				 Phase,
				 // MIA_4_019"Seeker Camp 1" already cleared
				 EEventValue::CHR_MONITORING_BASE_1
			   )
		);

		if(Result) LastCheckNo = 402010 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_021 Character Quest arc: Seeker Camp 3
	//*************************************************************************
	bool Chr4021_IsActive(const int Phase, const int CharaID = 40)
	{
		bool Result = (true
			// Ozen
			&& CharaID == 40
			&& IsEvActive(
				 // MIA_4_021Seeker Camp 3 not cleared
				 EEventValue::CHR_MONITORING_BASE_3,
				 // MIA_4_021_10Face-to-face with Ozen
				 Phase,
				 // MIA_4_020"Seeker Camp 2" already cleared
				 EEventValue::CHR_MONITORING_BASE_2
			   )
		);

		if(Result) LastCheckNo = 402110;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_022 Character Quest arc: Seeker Camp 4
	//*************************************************************************
	bool Chr4022_IsActive(const int Phase, const int CharaID = 180)
	{
		bool Result = (true
			// Marulk
			&& CharaID == 180
			// [Moon Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Moon)
			&& IsEvActive(
				 // MIA_4_021"Seeker Camp 4" not cleared
				 EEventValue::CHR_MONITORING_BASE_4,
				 // MIA_4_022_10Go look for antidote herbs with Marulk
				 // MIA_4_022_20"On the way to the flower field with Marulk"
				 // MIA_4_023_10Find the flower field
				 // MIA_4_023_20Battle with the primeval creature in the flower field ended
				 Phase,
				 // MIA_4_021Seeker Camp 3 cleared
				 EEventValue::CHR_MONITORING_BASE_3
			   )
		);

		if(Result) LastCheckNo = Select(Phase, 402210, 402220, 402310, 402320);
		return Result;
	}
	//*************************************************************************
	//	MIA_4_024 Character Quest arc: Seeker Camp 6
	//*************************************************************************
	bool Chr4024_IsActive(const int Phase, const int CharaID = 40)
	{
		bool Result = (true
			// Ozen
			&& CharaID == 40
			// [Moon Whistle] or higher("Seeker Camp 5" is Moon Whistle or above, so no check needed)
			// MIA_4_032Laffi 2 is not in progress
			&& GetEvVal(EEventValue::CHR_LAFFY_2) <= 0
			&& IsEvActive(
				 // MIA_4_024"Seeker Camp 6" not cleared
				 EEventValue::CHR_MONITORING_BASE_6,
				 // MIA_4_024_10"All-out battle with Ozen"(M16)
				 // MIA_4_024_11"All-out battle with Ozen"(M19)
				 // MIA_4_024_20Lost the battle against serious Ozen
				 Phase,
				 // MIA_4_023Seeker Camp 5 cleared
				 EEventValue::CHR_MONITORING_BASE_4
			   )
		);

		if(Result) LastCheckNo = Select(Phase, 402410, 402411, 402420);
		return Result;
	}
	//*************************************************************************
	//	MIA_4_025 Character quest arc: Frontline Base 1
	//	MIA_4_026 Character quest arc: Frontline Base 2
	//*************************************************************************
	bool Chr4025_IsActive(const int Phase)
	{
		if(Adv.GI.PlayCount >= 2 && GetEvVal(EEventValue::CHR_FRONT_BASE) == 6)
		{
			SetEvVal(EEventValue::CHR_FRONT_BASE, 0);
		}

		if(Phase == 0)
		{
			// 2nd playthrough onward
			if(Adv.GI.PlayCount >= 2)
			{
				LastCheckNo = 402500;
				return true;
			}
			else return false;
		}

		bool Result = (true
			// MIA_2_009_10Final battle with Tiare
			// MIA_2_010_10Epilogue
			&& GetEventNo() >= 200910
			// 1Playthrough
			&& Adv.GI.PlayCount == 1
			&& IsEvActive(
				 // MIA_4_025"Frontline Base 1 and 2" not cleared
				 EEventValue::CHR_FRONT_BASE,
				 // 0: MIA_4_025_00After obtaining the White Whistle
				 // 1: MIA_4_025_10Meeting with Bondrewd
				 // 2: Wait to leave Frontline Base
				 // 3: MIA_4_025_20Talk to Prushka
				 // 4: MIA_4_026_10Hand over Bondrewd's requested item
				 // 5: MIA_4_026_20Battle with Bondrewd ended
				 // 6: MIA_4_026_30After the battle with Bondrewd ends
				 Phase == 1 ? 0 : Phase
			   )
		);

		if(Result) LastCheckNo = Select(Phase, 402500, 402510, 402520, 402610, 402620, 402630);
		return Result;
	}
	//*************************************************************************
	//	MIA_4_027 Character Quest arc: Black Whistle Habo
	//*************************************************************************
	bool Chr4027_IsActive(const int Phase)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& IsQuestOpened(110)
			// [Blue Whistle] or higher(MIA_2_007_11is Blue Whistle or above, so no check needed)
			// MIA_2_007_11Decide to search for Tiare cleared
			&& GetEventNo() >= 200720
			// MIA_4_027"Black Whistle Habo" not cleared
			&& !IsEvCleared(EEventValue::CHR_HABOLG_BLACK_WHISTLE)
		);

		if(Result) LastCheckNo = 402710;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_028 Character quest arc: White Whistle Enthusiast
	//*************************************************************************
	bool Chr4028_IsActive(const int Phase)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& IsQuestOpened(110)
			// [Blue Whistle] or higher(MIA_4_027is Blue Whistle or above, so no check needed)
			// MIA_4_027"Black Whistle Habo" already cleared
			&& IsEvCleared(EEventValue::CHR_HABOLG_BLACK_WHISTLE)
			// MIA_4_028"White Whistle Enthusiast" not cleared
			&& !IsEvCleared(EEventValue::CHR_HABOLG_WHITE_WHISTLE)
		);

		if(Result) LastCheckNo = 402810;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_029 Character Quest arc Letter to Laffi
	//*************************************************************************
	bool Chr4029_IsActive(const int Phase)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(110))
			// [Blue Whistle] or higher(MIA_4_028is Blue Whistle or above, so no check needed)
			&& IsEvActive(
				 // MIA_4_029"Letter to Laffi" not cleared
				 EEventValue::CHR_HABOLG_LETTER,
				 // MIA_4_029_10Entrusted with a letter by Hablog
				 // MIA_4_029_20Deliver Habo's letter to Laffi
				 Phase,
				 // MIA_4_028White Whistle Enthusiast cleared
				 EEventValue::CHR_HABOLG_WHITE_WHISTLE
			   )
		);

		if(Result) LastCheckNo = 402910 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_030 Character quest arc: Laffi 1
	//*************************************************************************
	bool Chr4030_IsActive(const int Phase)
	{
		// Have not gathered the collectibles
		if(Phase == 1 && !Adv.CanClearQuest(72)) return false;

		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(110))
			// After accepting Town Quest 1
			&& Adv.HasOrderQuest(40, true)
			&& IsEvActive(
				 // MIA_4_030"Laffi 1" not cleared
				 EEventValue::CHR_LAFFY_1,
				 // MIA_4_030_10Opening10Anniversary celebration preparations
				 // MIA_4_030_20Opening10Anniversary celebration
				 Phase
			   )
		);

		if(Result) LastCheckNo = 403010 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_031 Character Quest arc: Laffi 2
	//*************************************************************************
	bool Chr4031_IsActive(const int Phase, const int CharaID = 40)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(110))
			// [Moon Whistle] or higher(MIA_4_023is Moon Whistle or above, so no check needed)
			// Conversation afterward(Ozen, Marulk, Habo)
			&& (Phase != 2 || (CharaID == 40 || CharaID == 180 || CharaID == 100))
			// MIA_4_039To Ozen is not in progress
			&& GetEvVal(EEventValue::CHR_OZEN) <= 0
			// MIA_4_023Seeker Camp 5 cleared
			&& IsEvCleared(EEventValue::CHR_MONITORING_BASE_4)
			&& IsEvActive(
				 // MIA_4_031"Laffi 2" not cleared
				 EEventValue::CHR_LAFFY_2,
				 // MIA_4_031_10Letter to Uncle Habo
				 // MIA_4_031_20Letter contents
				 // MIA_4_031_21After the letter contents
				 Phase,
				 // MIA_4_030Laffi 1 cleared
				 EEventValue::CHR_LAFFY_1
			   )
		);

		if(Result) LastCheckNo = 403110 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_032 Character quest arc: Laffi 3
	//*************************************************************************
	bool Chr4032_IsActive(const int Phase, const int CharaID = 180)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(110))
			// [Blue Whistle] or higher(MIA_4_031is Moon Whistle or above, so no check needed)
			// Conversation afterward(Marulk, Simred, Old Man Zapo, Yelme)
			&& (Phase != 2 || (CharaID == 180 || CharaID == 190 || CharaID == 200 || CharaID == 210))
			// MIA_4_039To Ozen is not in progress
			&& GetEvVal(EEventValue::CHR_OZEN) <= 0
			&& IsEvActive(
				 // MIA_4_032"Laffi 3" not cleared
				 EEventValue::CHR_LAFFY_3,
				 // MIA_4_032_10Spice delivery
				 // MIA_4_032_20Delivery complete
				 // MIA_4_032_21After delivery complete
				 Phase,
				 // MIA_4_031Laffi 2 cleared
				 EEventValue::CHR_LAFFY_2
			   )
		);

		if(Result) LastCheckNo = Select(Phase, 403210, 403220, 403221);
		return Result;
	}
	//*************************************************************************
	//	MIA_4_033 Character quest arc: Laffi 4
	//*************************************************************************
	bool Chr4033_IsActive(const int Phase)
	{
		// Have not gathered the collectibles
		if(Phase == 1 && !Adv.CanClearQuest(102)) return false;

		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(110))
			// [Moon Whistle] or higher(MIA_4_032is Moon Whistle or above, so no check needed)
			&& IsEvActive(
				 // MIA_4_033"Laffi 4" not cleared
				 EEventValue::CHR_LAFFY_4,
				 // MIA_4_033_10Trouble occurs
				 // MIA_4_033_20Trouble resolved
				 Phase,
				 // MIA_4_032Laffi 3 cleared
				 EEventValue::CHR_LAFFY_3
			   )
		);

		if(Result) LastCheckNo = 403310 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_034 Character quest arc: Laffi 5
	//*************************************************************************
	bool Chr4034_IsActive(const int Phase)
	{
		// Have not gathered the collectibles
		if(Phase == 1 && !Adv.CanClearQuest(103)) return false;

		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(110))
			// [Black Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Black)
			&& IsEvActive(
				 // MIA_4_034"Laffi 5" not cleared
				 EEventValue::CHR_LAFFY_5,
				 // MIA_4_034_10Spirit of hospitality
				 // MIA_4_034_20Mio visits the shop
				 Phase,
				 // MIA_4_033Laffi 4 cleared
				 EEventValue::CHR_LAFFY_4
			   )
		);

		if(Result) LastCheckNo = 403410 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_035 Character Quest arc: Orphanage Anniversary
	//*************************************************************************
	bool Chr4035_IsActive(const int Phase, const int CharaID = 140)
	{
		bool Result = (true
			// Jiruo
			&& CharaID == 140
			// MIA_2_004_31"Clear the request together with Tiare" (Move)
			&& GetEventNo() == 200431
			&& IsEvActive(
				 // MIA_4_035"Orphanage Anniversary" not cleared
				 EEventValue::CHR_ANNIVERSARY,
				 // MIA_4_035_10Birth Festival preparations
				 // MIA_4_035_20Birth Festival held
				 Phase
			   )
		);

		if(Result) LastCheckNo = 403510 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_036 Character quest arc: Master and Disciple
	//*************************************************************************
	bool Chr4036_IsActive(const int Phase, const int CharaID = 140)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(140))
			// Jiruo
			&& CharaID == 140
			// After accepting Town Quest 1
			&& Adv.HasOrderQuest(40, true)
			// MIA_2_007_50Accept Moon Whistle promotion quest, not cleared
			&& GetEventNo() < 200750
			&& IsEvActive(
				 // MIA_4_036"Master and Disciple" not cleared
				 EEventValue::CHR_JIRUO_MASTER,
				 // MIA_4_036_10Jiruo accompanies the cave raid
				 // MIA_4_036_20Jiruo evaluates the cave raid
				 Phase
			   )
		);

		if(Result) LastCheckNo = 403610 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_037 Character Quest arc: My Master Lyza
	//*************************************************************************
	bool Chr4037_IsActive(const int Phase, const int CharaID = 140)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& IsQuestOpened(140)
			// Jiruo
			&& CharaID == 140
			// [Blue Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Blue)
			// MIA_4_036"Master and Disciple" already cleared
			&& IsEvCleared(EEventValue::CHR_JIRUO_MASTER)
			// MIA_4_037"My Teacher Lyza" not cleared
			&& !IsEvCleared(EEventValue::CHR_LYZA)
		);

		if(Result) LastCheckNo = 403710;
		return Result;
	}
	//*************************************************************************
	// 	MIA_4_038 Character Quest arc: A Certain Girl's Story
	//*************************************************************************
	bool Chr4038_IsActive(const int Phase, const int CharaID = 140)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& IsQuestOpened(140)
			// Jiruo
			&& CharaID == 140
			// [Blue Whistle] or higher(MIA_4_037is Blue Whistle or above, so no check needed)
			// MIA_4_037_10Hear about Lyza from Jiruo cleared
			&& IsEvCleared(EEventValue::CHR_LYZA)
			// MIA_3_038"A Certain Girl's Story" not cleared
			&& !IsEvCleared(EEventValue::CHR_GIRL_STORY)
			// MIA_4_001Riko is not in progress
			&& GetEvVal(EEventValue::CHR_RIKO) <= 0
			// MIA_4_011Reg is not in progress
			&& GetEvVal(EEventValue::CHR_REG) <= 0
		);

		if(Result) LastCheckNo = 403810;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_039 Character quest arc: To Ozen
	//*************************************************************************
	bool Chr4039_IsActive(const int Phase, const int CharaID = 140)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(140))
			// Jiruo or Ozen
			&& CharaID == (Phase == 0 ? 140 : 40)
			// MIA_4_023Seeker Camp 5 cleared
			&& IsEvCleared(EEventValue::CHR_MONITORING_BASE_4)
			// MIA_4_031Laffi 2 is not in progress
			&& GetEvVal(EEventValue::CHR_LAFFY_2) <= 0
			// MIA_4_032Laffi 3 is not in progress
			&& GetEvVal(EEventValue::CHR_LAFFY_3) <= 0
			&& IsEvActive(
				 // MIA_4_039"To Ozen" not cleared
				 EEventValue::CHR_OZEN,
				 // MIA_4_039_10Accompany Jiruo to Seeker Camp
				 // MIA_4_039_20Face-to-face with Ozen together with Jiruo
				 Phase,
				 // MIA_4_038"A Certain Girl's Story" already cleared
				 EEventValue::CHR_GIRL_STORY
			   )
		);

		if(Result) LastCheckNo = 403910 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_040 Character Quest arc: Nat's Feelings
	//*************************************************************************
	bool Chr4040_IsActive(const int Phase, const int CharaID = 161)
	{
		bool Result = (true
			// Nat
			&& CharaID == 161
			// MIA_3_001Relic Collector: Part 1 cleared
			&& IsEvCleared(EEventValue::SUB_RELIC_COLLECTOR_1)
			&& IsEvActive(
				 // MIA_4_040"Nat" not cleared
				 EEventValue::CHR_NAT,
				 // MIA_4_040_10Asked by Nat for help
				 // MIA_4_040_20Arrive at the 1st checkpoint
				 // MIA_4_041_10Arrive at the 2nd checkpoint
				 // MIA_4_042_10Arrive at the 3rd checkpoint
				 // MIA_4_042_20Return to the orphanage with Nat and Dorothea
				 Phase
			   )
		);

		if(Result) LastCheckNo = Select(Phase, 404010, 404020, 404110, 404210, 404220);
		return Result;
	}
	//*************************************************************************
	//	MIA_4_043 Character quest arc: Shiggy 1
	//*************************************************************************
	bool Chr4043_IsActive(const int Phase, const int CharaID = 151)
	{
		if(GetCurrentShiggyQuest(1) == 0) return false;

		// Subjugation is not finished
		if(Phase == 1 && !Adv.CanClearQuest(GetCurrentShiggyQuest(1))) return false;

		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(150))
			// Shiggy
			&& CharaID == 151
			&& IsEvActive(
				 // MIA_4_043"Shiggy 1" not cleared
				 EEventValue::CHR_SHIGGY_1,
				 // MIA_4_043_10Primeval creature survey request from Shiggy
				 // MIA_4_043_20Report the primeval creature to Shiggy
				 Phase
			   )
		);

		if(Result) LastCheckNo = 404310 + Phase * 10;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_044 Character quest arc: Shiggy 2
	//*************************************************************************
	bool Chr4044_IsActive(const int Phase, const int CharaID = 151)
	{
		if(GetCurrentShiggyQuest(2) == 0) return false;

		// Have not gathered the collectibles
		if(Phase == 1 && !Adv.CanClearQuest(GetCurrentShiggyQuest(2))) return false;

		bool Result = (true
			// Can the quest be accepted?
			&& (Phase != 0 || IsQuestOpened(150))
			// Shiggy
			&& CharaID == 151
			&& IsEvActive(
				 // MIA_4_044"Shiggy 2" not cleared
				 EEventValue::CHR_SHIGGY_2,
				 // MIA_4_044_10Relic survey request from Shiggy
				 // MIA_4_044_20Report the primeval creature to Shiggy
				 Phase
			   )
		);

		if(Result) LastCheckNo = 404410 + Phase * 10;
		return Result;
	}

	// Get the accepted quest number
	int GetCurrentShiggyQuest(const int EnentKind)
	{
		int QuestNo = 0;

		// Shiggy 1
		if(EnentKind == 1)
		{
			QuestNo = 105 + GetEvVal(EEventValue::CHR_SHIGGY_1_QUEST_NO);
			if(QuestNo > 116) return 0;
		}
		// Shiggy 2
		else
		{
			QuestNo = 117 + GetEvVal(EEventValue::CHR_SHIGGY_2_QUEST_NO);
			if(QuestNo > 131) return 0;
		}

		// Whistle rank is insufficient
		const FMIAQuestInfo QuestInfo = MIADatabase::GetMIAQuestInfo(QuestNo);
		if(!CheckWhistle(QuestInfo.Whistle)) return 0;

		return QuestNo;
	}

	// Update Shiggy quest on whistle rank up
	void UpdateShiggyQuest()
	{
		if(true
			&& IsEvCleared(EEventValue::CHR_SHIGGY_1)
			&& IsEvCleared(EEventValue::CHR_SHIGGY_2)
		) {
			if(GetCurrentShiggyQuest(1) != 0)
			{
				// Re-accept "Shiggy 1"
				SetEvVal(EEventValue::CHR_SHIGGY_1, 0);
			}
		}
	}
	//*************************************************************************
	//	MIA_4_045 Character quest arc: Shiggy 3
	//*************************************************************************
// Cut the event(2021/06/21)
/*
	bool Chr4045_IsActive(const int Phase, const int CharaID = 151)
	{
		 // Occurs many times each time the gameplay conditions are met

		bool Result = (true
			// Can the quest be accepted?
			&& IsQuestOpened(150)
			// Shiggy
			&& CharaID == 151
			// MIA_4_045"Shiggy 3" not cleared
			&& !IsEvCleared(EEventValue::CHR_SHIGGY_3)
		);

		if(Result) LastCheckNo = 404510;
		return Result;
	}
*/
	//*************************************************************************
	//	MIA_4_046 Character quest arc: Kiyui 1
	//*************************************************************************
	bool Chr4046_IsActive(const int Phase, const int CharaID = 170)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& IsQuestOpened(170)
			// Kiyui
			&& CharaID == 170
			// Up to [Red Whistle]
			&& !CheckWhistle(EWhistleRank::WR_Blue)
		);

		if(Result) LastCheckNo = 404610;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_048 Character quest arc: Kiyui 3
	//*************************************************************************
	bool Chr4048_IsActive(const int Phase, const int CharaID = 170)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& IsQuestOpened(170)
			// Kiyui
			&& CharaID == 170
			// Has materials?
			&& HasItem(EItemKind::IK_Material, false)
			// [Blue Whistle] or higher
			&& CheckWhistle(EWhistleRank::WR_Blue)
		);

		if(Result) LastCheckNo = 404810;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_049 Character Quest arc: Caravan Fleet 1
	//*************************************************************************
	bool Chr4049_IsActive(const int Phase)
	{
		bool Result = (true
			// After reporting the fall accident
			&& GetEventNo() >= 200320
			// MIA_4_049_10"Tell heroic tales to Mio" not cleared
			&& !IsEvCleared(EEventValue::CHR_MIO_1)
		);

		if(Result) LastCheckNo = 404910;
		return Result;
	}
	//*************************************************************************
	//	MIA_4_050 Character Quest arc: Caravan Fleet 2
	//*************************************************************************
	bool Chr4050_IsActive(const int Phase)
	{
		bool Result = (true
			// Can the quest be accepted?
			&& IsQuestOpened(220)
			// MIA_4_049_10"Tell heroic tales to Mio" cleared
			&& IsEvCleared(EEventValue::CHR_MIO_1)
		);

		if(Result) LastCheckNo = 405010;
		return Result;
	}
//*****************************************************************************
//	MIA_4_040 Character Quest arc: Nat's Feelings
//*****************************************************************************
	//*************************************************************************
	//	Scenario control: process of leaving a map a Red Whistle can move to
	//
	//	When trying to leave a "map a Red Whistle can move to", the following lines
	//	display them, and hide Nat and Dorothea as supporters.
	//*************************************************************************
	void Chr404010_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent(true, false, true);

		// Character loading
		auto Player   = Ctrl.SpawnPlayer();
		auto Nat      = Ctrl.SpawnActor(160, "0161Nat",      false,  1.f);
		auto Dorothea = Ctrl.SpawnActor(390, "0390Dorothea", false, -1.f);
		Dorothea.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Activate camera
// ToDo
//		Ctrl.ActivatePresetCamera(10, n"EvPos01");
pause(); pause(); Adv.FadeIn();

		Msg(4040019); // [Nat] This time, we'll go around the shallower parts of the 1st Layer.

		// C002 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Player), SeqIn(Dorothea), SeqIn(Nat));

		Msg(4040020); // [Nat] If you want to go on ahead, we'll stay here.
		Msg(4040021); // [Dorothea] Then see you later! When you come back, let's join up!

		// *** However, keep them in the supporter slot, and
		// a special process to hide on other layers
		// It needs to be performed.

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Scenario control: process of returning to a map a Red Whistle can move to
	//
	//	When you return to a map a Red Whistle can move to, Nat and Dorothea become supporters.
	//	and are displayed as such. At this time, no dialogue is needed.
	//*************************************************************************

}; // class DeepEventBase
