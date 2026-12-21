//*****************************************************************************
//	SE
//*****************************************************************************
//-----------------------------------------------------------------------------
//	SEDefinition
//-----------------------------------------------------------------------------
enum EEventSE
{
	Monster_Vox01		=  1,	// Frightening cry of a primeval creature
	Standup_Slow		=  2,	// rustle(Stand up)
	BlackWhistle_Long	=  3,	// Whistle sound
	Attack1140			=  4,	// Attack sound
	HitDamage			=  5,	// thud/Attack hit
	BodyFall_Water1		=  6,	// Blown-away splash
	Foot_Water			=  7,	// Splashing footsteps
	BodyFall_Water2		=  8,	// Fall splash
	Rumble_Loop			=  9,	// Rumble(in the cave)
	Rava_Loop			= 10,	// Rumble(in the lava cave)
	Foot_Dirt			= 11,	// Jiruo's footsteps
	Cooking_Knife		= 12,	// Knife sound (tap tap)
	Cooking_Stirfry		= 13,	// Stir-fry sound (sizzle)
	Diarrhea			= 14,	// Gurgle!
	GrowlingStomach		= 15,	// Growl!
	Foot_Water_Run_Away	= 16,	// Running away at a dash, Goblets of Giants/Water/Light body weight
	Collide				= 17,	// Thud!
	BodyFall_Light		= 18,	// Fall down(Light)
	Drag_Body			= 19,	// Dragging a corpse, zazazaa... zazaaSE
	Dekopin				= 20,	// An extremely intense, abnormal impact sound
	Foot_Wood			= 21,	// Wood footstep/Medium body weight(Ozen)
								// unused number
	Foot_Metal			= 23,	// Metal footsteps/Light body weight
	Store_Visit			= 24,	// Visit the shop
								// unused number
	Down_Luggage		= 26,	// Put down luggageSE
								// unused number
	Knock				= 28,	// Orphanage door knock sound/Wooden
	Foot_Wood_Light		= 29,	// FootstepSE Orphanage/Wood/Light body weight
								// unused number
	GrassPush			= 31,	// Like pushing through grassSE
	Habolg_Landing		= 32,	// Hablog landingSE
	Reg_Touch			= 33,	// The original's soft expression of touching RegSE
	Run_WoodenFloor		= 34,	// Run on a wooden floorSE
	PutAway				= 35,	// Put awaySE
	Meals				= 36,	// EatSE
	ColdWind_1			= 37,	// blizzard1
	ColdWind_2			= 38,	// blizzard2
	ColdWind_Loop		= 39,	// Blizzard loop
	Monster_Vox02		= 40,	// Primeval creature cry 2
	Nakikabane_Vox_Forest_1		= 41,	// Corpse-Weeper cry 1
	Nakikabane_Vox_Forest_2		= 42,	// Corpse-Weeper cry 2
								// Curse
								// Curse
								// Curse
	Bondrewd_HandClap1	= 46,	// Bondrewd's clap1
	Bondrewd_HandClap2	= 47,	// Bondrewd's clap2
	Bondrewd_HandClap3	= 48,	// Bondrewd's clap3
	Reg_Run_Water		= 49,	//Reg's run on the Flat-Creeper
	Reg_Collision		= 50,	// Collision between Reg and the protagonist
	Rock_Drop3			= 51,	// 51:Extreme cold confinement collapse3
	Rock_Drop4			= 52,	// 52:Extreme cold confinement collapse4
	Rock_Drop5			= 53,	// 53:Extreme cold confinement collapse5
	Needle_3			= 54,	// 53:Extreme cold confinement collapse5
}; // enum EEventSE
//-----------------------------------------------------------------------------
//	BGMControl
//-----------------------------------------------------------------------------
enum ESoundMode
{
	KEEP,						// Keep
	STOP,						// stop
	MUTE,						// Mute(Volume 0.3)

}; // enum ESoundMode
