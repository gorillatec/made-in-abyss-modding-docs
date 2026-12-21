//*****************************************************************************
//	Event bit flag
//*****************************************************************************
enum EEventFlag
{
	//-------------------------------------------------------------------------
	//	Flags carried over between playthroughs
	//-------------------------------------------------------------------------
	// Carryover data
	CLEAR_GAME,
	// MIA_4_001Cleared "Riko"
	CLEAR_CHR_RIKO,
	// MIA_4_011Cleared "Reg"
	CLEAR_CHR_REG,
	//-------------------------------------------------------------------------
	//	Generic flag
	//-------------------------------------------------------------------------
	// Whether the enemy sublevel may be loaded
	LOAD_ENEMY_LEVEL,
	// Whether a destination is being selected at the orphanage or Seeker Camp
	IS_SELECT_DESTINATION,
	// Has been to the Caravan Fleet
	LOOK_FLEET_CARAVAN,
	//-------------------------------------------------------------------------
	//	Subjugation flag
	//-------------------------------------------------------------------------
	// Defeated Interference Device 2(MIA_3_019)
	DEFEAT_ENEMY_1610,
	// Defeated Interference Device 3(MIA_3_019)
	DEFEAT_ENEMY_1620,
	// Defeated Interference Device 4(MIA_3_019)
	DEFEAT_ENEMY_1630,
	// Defeated Interference Device 5(MIA_3_019)
	DEFEAT_ENEMY_1640,
	//-------------------------------------------------------------------------
	//	DeepArc flag
	//-------------------------------------------------------------------------
	// Whether the meal served to Nanachi was highly rated
	CHR_401610_DELICIOUS,
	// Get Tiare's eyeball
	DEEP_GET_TIARES_EYES,
	// Nearly missed Riko and Reg
	DEEP_NEARLY_MISSED,

	ENUM_MAX

}; // enum EEventFlag
//*****************************************************************************
//	Event value flag
//*****************************************************************************
enum EEventValue
{
	//-------------------------------------------------------------------------
	//	Hello, Deepcommon
	//-------------------------------------------------------------------------
	// BGMnumber
	BGM_NO,
	// BGMVolume
	BGM_VOL,
	// Supporter attached by event
	EVENT_SUPPORTER_1,
	EVENT_SUPPORTER_2,
	EVENT_SUPPORTER_3,
	// Fast travel cost from Orth
	FAST_TRAVEL_SATIETY,
	//-------------------------------------------------------------------------
	//	Helloevent
	//-------------------------------------------------------------------------
	// Sun Stone mined flag
	HELLO_MINING,
	//-------------------------------------------------------------------------
	//	Deepevent
	//-------------------------------------------------------------------------
	// MIA_2_003_50Survival in an unexplored area, part 1
	// MIA_2_003_60Survival in an unexplored area, part 2
	//	b0: EvResearch_D200350already surveyed
	//	b1: EvResearch_D200360already surveyed
	DEEP_RESEARCH_EXIT,
	//-------------------------------------------------------------------------
	//	Sub-event
	//-------------------------------------------------------------------------
	// MIA_3_001progress of "Relic Collector 1"
	//   0: MIA_3_001_10Find a collapsed person
	//   1: MIA_3_001_20Find the hired Cave Raider
	//   2: MIA_3_001_21Return to the orphanage
	SUB_RELIC_COLLECTOR_1,
	// MIA_3_002progress of "Relic Collector 2"
	//   0: MIA_3_002_10Accept Mio's request to obtain medicinal herbs
	//   1: MIA_3_002_20Turn in the medicinal herbs Mio requested
	SUB_RELIC_COLLECTOR_2,
	// MIA_3_003progress of "Relic Collector 3"
	//   0: MIA_3_003_10Ask Mio about Detchuanga's situation
	//   1: MIA_3_003_20Reunion with Detchuanga
	SUB_RELIC_COLLECTOR_3,
	// MIA_3_004progress of "Relic Collector 4"
	//   0: MIA_3_004_10Encounter with Detchuanga in the Abyss
	//   1: MIA_3_004_20Find Detchuanga's escort
	SUB_RELIC_COLLECTOR_4,
	// MIA_3_004progress of "Relic Collector: Hidden Event"
	//   0: MIA_3_004_50Showdown with Detchuanga
	//   1: MIA_3_004_60Battle with Detchuanga ended
	SUB_RELIC_COLLECTOR_S,
	// MIA_3_005progress of "Mysterious Cave Raiding Party"
	//   0: MIA_3_005_10Accept a high-grade Relic recovery request
	//   1: MIA_3_006_10Find the requested recovery Relic
	//   2: MIA_3_006_20Battle with the cave raiding party ended
	//   3: MIA_3_007_10Deliver the recovered Relic
	SUB_CAVE_RAIDER,
	// MIA_3_009progress of "Trap of the Abyss"
	//   0: MIA_3_009_10Accept a search request for a Moon Whistle Cave Raider
	//   1: MIA_3_010_10Find the stranded Moon Whistle Cave Raider
	//   2: MIA_3_010_20Hand the splint to the Cave Raider
	//   3: MIA_3_011_10Give the letter to Marulk
	SUB_ABYSSAL_TRAP,
	// MIA_3_012 progress of "Cave Raider's Pride 1"
	// MIA_3_013 progress of "Cave Raider's Pride 2"
	//   0: MIA_3_012_10Find the attacked Black Whistle
	//   1: MIA_3_012_20Battle with the Orb Piercer
	//   2: MIA_3_013_10After the battle with the Orb Piercer
	//   3: MIA_3_013_20Deliver the entrusted Relic
	SUB_EXPLORERS_PRIDE,
	// MIA_3_014progress of "Forgotten Item"
	//   0: Before accepting the quest
	//   1: MIA_3_014_10Forgotten-item retrieval request
	//   2: MIA_3_014_20After lost item recovery
	//   3: MIA_3_015_10Additional forgotten-item retrieval request
	//   4: MIA_3_015_20Crimson splitjaw encounter
	//   5: MIA_3_016_10Forgotten-item retrieval report
	//   6: MIA_3_016_11Hold in the classroom for a while
	SUB_LOST_AND_FOUND,
	// MIA_3_017progress of "A Certain Wish"
	//   0: MIA_3_017_10Accept a request to offer a Relic
	//   1: MIA_3_017_20Offer a Relic to the deceased
	//   2: MIA_3_017_30Report request completion
	SUB_WISH,
	// MIA_3_018progress of "Poison Research"
	//   0: MIA_3_018_10Accept request to collect a large amount of samples
	//   1: MIA_3_018_20Deliver a large quantity of samples
	SUB_POISON_RESEARCH,
	// MIA_3_019progress of "Legendary robot"
	//   0: MIA_3_019_10Survey request about a mysterious entity
	//   1: MIA_3_019_20First encounter with the 1st Layer interference device
	//   2: MIA_3_019_40Report on the 1st Layer interference device
	SUB_LEGENDARY_ROBOT,
	// MIA_3_020progress of "Extreme Cold Survival"
	//   0: MIA_3_020_10Eerie earth rumble (extreme cold version)
	//   1: MIA_3_020_20Trapped in the frigid area
	//   2: MIA_3_020_30Rescue team arrives at the extreme cold area
	SUB_FRIGID_SURVIVAL,
	// MIA_3_021progress of "Scorching Survival"
	//   0: MIA_3_021_10Accept the high-temperature region ecology survey
	//   1: MIA_3_021_20Ominous earth rumble (scorching version)
	//   2: MIA_3_021_30Trapped in the scorching area
	//   3: MIA_3_021_40Rescue team arrives at the scorching area
	SUB_BURNING_SURVIVAL,
	// MIA_3_022progress of "Mail Balloon"
	//   0: MIA_3_022_10Discover a fallen Mail Balloon
	//   1: MIA_3_022_20Deliver the Mail Balloon letter to the Cave Raider Guild
	SUB_TELEGRAM_SHIP,
	// MIA_3_023progress of "Move! Gondola"
	//   0: MIA_3_023_10Accept request to deliver Big Gondola parts
	//   1: MIA_3_023_20Deliver repair parts to the Big Gondola
	SUB_MOVE_GONDOLA,
	// MIA_3_024progress of "Ecology Survey"
	//   0: MIA_3_024_10Requested to survey the unexplored area
	//   1: MIA_3_024_20Ecological survey of the unexplored region ended
	//   2: MIA_3_024_30Report on the ecological survey of the unexplored region
	SUB_BIOLOGICAL_RESEARCH,
	// MIA_3_026progress of "Legendary Recipe"
	//   0: Before accepting the quest
	//   1: MIA_3_026_10Legendary recipe
	//   2: MIA_3_026_20Legendary recipe tasting
	SUB_LEGENDARY_RECIPE,
	// MIA_3_028progress of "Companions"
	//   0: MIA_3_028_10Accept request to defeat a Head-tail
	//   1: MIA_3_028_20Cave Raider attacked by a Head-tail
	//   2: MIA_3_028_30Battle with the Head-tail ended
	//   3: MIA_3_028_40Report defeating the Head-tail
	SUB_FRIEND,
	//-------------------------------------------------------------------------
	//	Character event
	//-------------------------------------------------------------------------
	// MIA_4_001progress of "Riko"
	//   0: MIA_4_001_10Encounter with the girl who got a stomachache
	//   1: MIA_4_002_10Hand medicinal grass to the girl
	//   2: MIA_4_003_10Riko talks passionately about whistles
	//   3: MIA_4_005_10Riko talks passionately about primeval creatures
	//   4: MIA_4_004_10Riko speaks passionately about Relics
	//   5: MIA_4_006_10Riko speaks passionately about the Abyss
	//   6: MIA_4_006_20Find Reg in the Unyielding Flower Garden
	//   7: MIA_4_007_10Battle with the illusion-showing enemy ended
	//   8: MIA_4_007_20Riko's home cooking, part 1
	//   9: MIA_4_008_10Riko's home cooking 2
	//  10: MIA_4_009_10Riko's home cooking, part 3
	//  11: MIA_4_010_10Reencounter a deadly primeval creature
	//  12: MIA_4_010_20Battle with the primeval creature ended
	//  13: MIA_4_010_30Find Reg collapsed
	//  14: MIA_4_010_40Continue guarding the collapsed Reg
	//  15: MIA_4_010_50Collapsed Reg wakes up
	CHR_RIKO,
	// MIA_4_011progress of "Reg"
	//   0: MIA_4_011_10Encounter with the cloaked boy
	//   1: MIA_4_012_10Reg gets lost
	//   2: MIA_4_013_10Meal break with Reg
	//   3: MIA_4_014_10"Attacked by a dangerous primeval creature"
	//   4: MIA_4_014_20Battle with the primeval creatures ended
	//   5: MIA_4_015_10"Rescue Riko from a primeval creature"
	//   6: MIA_4_015_20Battle with some primeval creature ended
	//   7: MIA_4_015_30Join up with Riko at Reg's request
	//   8: MIA_4_015_40Guide to the collapsed Reg
	CHR_REG,
	// MIA_4_016progress of "Nanachi"
	//   0: Waiting for fall death
	//   1: MIA_4_016_10The protagonist collapses near death, first half
	//   2: MIA_4_016_10The protagonist collapses near death, second half
	CHR_NANACHI,
	// MIA_4_017progress of "Request from Nanachi"
	//   0: MIA_4_017_10Asked by Nanachi for cooking ingredients
	//   1: MIA_4_017_20Give cooking ingredients to Nanachi
	//   2: MIA_4_017_30Randomly occurring Nanachi errand
	//   3: MIA_4_017_40Clear the randomly occurring Nanachi errand
	CHR_NANACHI_REQUEST,
	// MIA_4_018progress of "A meal for Nanachi"
	//   0: MIA_4_018_10Have Nanachi eat the meal
	CHR_NANACHI_COOKING,
	// MIA_4_019progress of "Seeker Camp 1"
	//   0: MIA_4_019_10Encounter a stronger primeval creature
	//   1: MIA_4_019_20Battle with a stronger primeval creature ends
	CHR_MONITORING_BASE_1,
	// MIA_4_020progress of "Seeker Camp 2"
	//   0: MIA_4_020_10Encounter with a stronger primeval creature (part 2)
	//   1: MIA_4_020_20Second battle with a stronger primeval creature ends
	CHR_MONITORING_BASE_2,
	// MIA_4_021progress of "Seeker Camp 3"
	//   0: MIA_4_021_10Face-to-face with Ozen
	CHR_MONITORING_BASE_3,
	// MIA_4_022progress of "Seeker Camp 4"
	// MIA_4_023progress of "Seeker Camp 5"
	//   0: MIA_4_022_10Go look for antidote herbs with Marulk
	//   1: MIA_4_022_20"On the way to the flower field with Marulk"
	//   2: MIA_4_023_10Find the flower field
	//   3: MIA_4_023_20Battle with the primeval creature in the flower field ended
	CHR_MONITORING_BASE_4,
	// MIA_4_024progress of "Seeker Camp 6"
	//   0: MIA_4_024_10"All-out battle with Ozen"(M16)
	//   1: MIA_4_024_10"All-out battle with Ozen"(M19)
	//   2: MIA_4_024_20Lost the battle against serious Ozen
	CHR_MONITORING_BASE_6,
	// MIA_4025progress of "Frontline Base 1"
	// MIA_4026progress of "Frontline Base 2"
	//   0: MIA_4_025_00After obtaining the White Whistle
	//   1: MIA_4_025_10Meeting with Bondrewd
	//   2: Wait to leave Frontline Base(cut)
	//   3: MIA_4_025_20Talk to Prushka
	//   4: MIA_4_026_10Hand over Bondrewd's requested item
	//   5: MIA_4_026_20Battle with Bondrewd ended
	//   6: MIA_4_026_30After the battle with Bondrewd ends
	CHR_FRONT_BASE,
	// MIA_4_027progress of "Black Whistle Habo"
	//   0: MIA_4_027_10Hear about White Whistles from Habo
	CHR_HABOLG_BLACK_WHISTLE,
	// MIA_4_028progress of "White Whistle Enthusiast"
	//   0: MIA_4_028_10 Hear about White Whistles from Habo again
	CHR_HABOLG_WHITE_WHISTLE,
	// MIA_4_029"Letter to Laffi"
	//   0: MIA_4_029_10Entrusted with a letter by Hablog
	//   1: MIA_4_029_20Deliver Habo's letter to Laffi
	CHR_HABOLG_LETTER,
	// MIA_4_030progress of "Laffi 1"
	//   0: MIA_4_030_10Opening10Anniversary celebration preparations
	//   1: MIA_4_030_20Opening10Anniversary celebration
	CHR_LAFFY_1,
	// MIA_4_031"Laffi 2"
	//   0: MIA_4_031_10Letter to Uncle Habo
	//   1: MIA_4_031_20Letter contents
	//   2: MIA_4_031_21After the letter contents
	CHR_LAFFY_2,
	// MIA_4_032"Laffi 3"
	//   0: MIA_4_032_10Spice delivery
	//   1: MIA_4_032_20Delivery complete
	//   2: MIA_4_032_21After delivery complete
	CHR_LAFFY_3,
	// MIA_4_033"Laffi 4"
	//   0: MIA_4_033_10Trouble occurs
	//   1: MIA_4_033_20Trouble resolved
	CHR_LAFFY_4,
	// MIA_4_034"Laffi 5"
	//   0: MIA_4_034_10Spirit of hospitality
	//   1: MIA_4_034_20Mio visits the shop
	CHR_LAFFY_5,
	// MIA_4_035progress of "Orphanage Anniversary"
	//   0: MIA_4_035_10Birth Festival preparations
	//   1: MIA_4_035_20Birth Festival held
	CHR_ANNIVERSARY,
	// MIA_4_036progress of "Master and Disciple"
	//   0: MIA_4_036_10Jiruo accompanies the cave raid
	//   1: MIA_4_036_20Jiruo evaluates the cave raid
	CHR_JIRUO_MASTER,
	// MIA_4_037progress of "My Teacher Lyza"
	//   0: MIA_4_037_10Hear about Lyza from Jiruo
	CHR_LYZA,
	// MIA_4_038progress of "A Certain Girl's Story"
	//   0: MIA_4_038_10Hear about Riko from Jiruo
	CHR_GIRL_STORY,
	// MIA_4_039progress of "To Ozen"
	//   0: MIA_4_039_10Accompany Jiruo to Seeker Camp
	//   1: MIA_4_039_20Face-to-face with Ozen together with Jiruo
	CHR_OZEN,
	// MIA_4_040progress of "Nat's Feelings"
	// MIA_4_041progress of "Fight"
	// MIA_4_042progress of "Friends"
	//   0: MIA_4_040_10Asked by Nat for help
	//   1: MIA_4_040_20Arrive at the 1st checkpoint
	//   2: MIA_4_041_10Arrive at the 2nd checkpoint
	//   3: MIA_4_042_10Arrive at the 3rd checkpoint
	//   4: MIA_4_042_20Return to the orphanage with Nat and Dorothea
	CHR_NAT,
	// MIA_4_043Shiggy 1
	//   0: MIA_4_043_10Primeval creature survey request from Shiggy
	//   1: MIA_4_043_20Report the primeval creature to Shiggy
	CHR_SHIGGY_1,
	// MIA_4_043Quest number for "Shiggy 1"
	CHR_SHIGGY_1_QUEST_NO,
	// MIA_4_044Shiggy 2
	//   0: MIA_4_044_10Relic survey request from Shiggy
	//   1: MIA_4_044_20Report the primeval creature to Shiggy
	CHR_SHIGGY_2,
	// MIA_4_044Quest number for "Shiggy 2"
	CHR_SHIGGY_2_QUEST_NO,
	// MIA_4_017Quest number of "Request from Nanachi"
	CHR_NANACHI_QUEST_NO,
	// MIA_4_049"Caravan Fleet 1"
	CHR_MIO_1,
	//-------------------------------------------------------------------------
	//	Quest
	//-------------------------------------------------------------------------
	// Number of cleared quests
	CLEARED_QUEST_COUNT,
	// Quest occurrence wait counter(Jiruo)
	EVENT_COUNT_JIRUO,
	// Quest occurrence wait counter(Shiggy)
	EVENT_COUNT_SHIGGY,
	// Quest occurrence wait counter(Kiyui)
	EVENT_COUNT_KIYUI,
	// Quest occurrence wait counter(Cave Raider Guild Headquarters)
	EVENT_COUNT_UNION,
	// Quest occurrence wait counter(Laffi's shop)
	EVENT_COUNT_LAFFY,
	// Quest occurrence wait counter(Caravan Fleet)
	EVENT_COUNT_CARAVAN,
	// Quest occurrence wait counter(Nanachi)
	EVENT_COUNT_NANACHI,
	//-------------------------------------------------------------------------
	//	Random map lottery result
	//-------------------------------------------------------------------------
	// Lottery result(Map30)
	RANDOM_MAP_30,
	// Lottery result(Map42)
	RANDOM_MAP_42,
	// Lottery result(Map43)
	RANDOM_MAP_43,
	//-------------------------------------------------------------------------
	//	NPCConversation flag
	//-------------------------------------------------------------------------
	// NPCShiggy conversation
	NEXT_TALK_SHIGGY,
	// NPCKiyui conversation
	NEXT_TALK_KIYUI,
	//-------------------------------------------------------------------------
	//	Situation flag
	//-------------------------------------------------------------------------
	// Whether the Crimson Splitjaw at the glass rock has appeared
	//   0: Not appeared
	//   1: Appeared
	//   2: Death
	//  -1: clear
	ETC_301520_BENI,

	ENUM_MAX

}; // enum EEventValue
