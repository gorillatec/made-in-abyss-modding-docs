//*****************************************************************************
//	Map09 1st Layer / Multilayer Hill
//
//	MIA_3_019 Subquest arc: Legendary robot (interference device)
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;

class DeepEvent09 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_3_019_20First encounter with the 1st Layer interference device
	private		UASPreloadActor		EnemyInterferer1;	// Interference device 1
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Before clearing the quest 2-person material search, forbid random silkfang placement
		if(!Adv.IsClearedQuest(39)) Adv.bStopRandomSpawn = true;

		// MIA_3_019_20First encounter with the 1st Layer interference device
		if(Sub3019_IsActive(1))
		{
			// Interference Device 1 for event
			EnemyInterferer1 = Adv.PreloadEnemyActor(
				"1600Interferer1", n"EvPos_S301920", false
			);
		}

		// Add enemy sublevel loading
		LoadEnemiesLevel("_HD");
		// Sublevel loading
		Adv.LoadSubLevels(SubLevelList);

		// Map10Open the entrance to
		bool bIsMove = EnemyInterferer1 == nullptr;
		Adv.RemoteEvent(n"Enemy1600_After");
		// Inter-map movement disabled only during promotion quests
		EnableCollisionFromFindTag(n"Travel1000", bIsMove);
	}
	//*************************************************************************
	//	Update event state
	//*************************************************************************
	void UpdateEvent() override
	{
		//---------------------------------------------------------------------
		//	Setup character for conversation
		//---------------------------------------------------------------------
		// MIA_3_019_20First encounter with the 1st Layer interference device
		if(EnemyInterferer1 != nullptr) EnemyInterferer1.Show();

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// MIA_3_019_20First encounter with the 1st Layer interference device
		if(EnemyInterferer1 != nullptr) EnableCollisionFromFindTag(n"EvOverlap_S301920");
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_3_019_20First encounter with the 1st Layer interference device
		if(EnemyInterferer1 != nullptr && CallEvNo == 301920) OnExecEvent(n"Sub301920_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		if(MapNo == 1000 && (false
			// MIA_4_040Nat's Feelings is in progress
			// MIA_4_041Fight is in progress
			// MIA_4_042Friends in progress
			|| GetEvVal(EEventValue::CHR_NAT) > 0
		)) {
			InformationEvent(9001015, Overlaped); // [Information] Head to the checkpoint!
			return true;
		}

		return false;
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_3_019_20First encounter with the 1st Layer interference device
		if(SeqNo == 301920)
		{
			OnExecEvent(n"Sub301920_BattleStart");
		}
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_3_019Legendary robot (interference device)
		if(Tag == n"Sub3019") OnExecEvent(n"Sub301920_BattleEnd");
	}
//*****************************************************************************
//	MIA_3_019 Subquest arc: Legendary robot (interference device)
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_019_20First encounter with the 1st Layer interference device
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer - *Undecided*
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When you come near the interference device placed on the 1st Layer,
	//	 This event is expected to occur.
	//
	//	After this, it transitions to the battle with the 1st Layer interference device. In a battle state,
	//	Player control becomes possible.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play appearance sequence
	//-------------------------------------------------------------------------
	void Sub301920_Seq()
	{
		Adv.RemoveCaution(301920);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_3_019_20", 301920);

		// After sequence play Sub301920_BattleStart to
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Sub301920_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.ReplayGameBgm(9); // generic battle (Continue from the sequence; warp to the orphanage after defeating them)

		// Delete event interference device 1
		Adv.DestroyPreloadActor(EnemyInterferer1);
		EnemyInterferer1 = nullptr;

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_S3019");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		ShowBossWall(n"BossField_S3019");

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_3_019_30"Battle with the 1st Layer interference device ended"
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer - *Undecided*
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when the battle with the 1st Layer interference device ends.
	//*************************************************************************
	void Sub301920_BattleEnd()
	{
		if(!IsAliveAndIdle()) return;

		ShowBossWall(n"BossField_S3019", false);
		GameInst().GetFlagManager().CollectMonsterInfo(1600);

		auto Ctrl  = Adv.OnBeginEvent(false);
		Adv.Widget.EventBeltIn();

		Msg(3019006); // [Information] It seems the opponent just fought is undoubtedly the "special being" Jiruo spoke of.
		Msg(3019007); // [Information]{NAME}decided to return to the surface for now and report.

		// "Legendary robot (interference device)" cleared
		EvCleared(EEventValue::SUB_LEGENDARY_ROBOT);

		// Quest achieved: Blue Whistle Trial
		Adv.QuestAchieved(42);

		// MIA_2_006_20To "Complete the promotion quest to Blue Whistle"
		SetEventNo(200620);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		UnloadEnemiesLevel("_S3019");

		// To Belchero Orphanage
		Adv.OnChangeMap(80);
	}

}; // class DeepEvent09
