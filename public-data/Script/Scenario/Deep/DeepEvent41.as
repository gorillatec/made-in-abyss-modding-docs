//*****************************************************************************
//	Map41 5th Layer / Hail Jail
//
//	MIA_3_019 Subquest arc: Legendary robot (interference device)
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;
import Core.ASSpawnExplorer;

class DeepEvent41 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_3_019_80First encounter with Interference Device 5
		if(CallEvNo == 301980) OnExecEvent(n"Sub301980_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_3_019_80First encounter with Interference Device 5
			 if(SeqNo == 301980) OnExecEvent(n"Sub301980_BattleStart");
		// MIA_3_019_81Battle with Interference Device 5 ended
		else if(SeqNo == 301981) OnExecEvent(n"Sub301981_BattleEnd");
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_3_019_81Battle with Interference Device 5 ended
		if(Tag == n"Sub3019") OnExecEvent(n"Sub301981_Seq");
	}
//*****************************************************************************
//	MIA_3_019 Subquest arc: Legendary robot (interference device)
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_019_80First encounter with Interference Device 5
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play appearance sequence
	//-------------------------------------------------------------------------
	void Sub301980_Seq()
	{
		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_3_019_80", 301980);

		// After sequence play Sub301980_BattleStart to
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Sub301980_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.ReplayGameBgm(10);	// for mid-boss battle

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_S3019");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		Adv.WarpPlayer(n"EvPlayer_S301980");

		ShowBossWall(n"BossField_S3019");

		// Update event state
		UpdateEvent();

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_3_019_81Battle with Interference Device 5 ended
	//*************************************************************************
	void Sub301981_Seq()
	{
		if(!IsAliveAndIdle()) return;

		GameInst().GetFlagManager().CollectMonsterInfo(1640);
		Adv.SequenceSetup(FadeOutSpeed: 0.25f);

		UnloadEnemiesLevel("_S3019");

		// Play sequence
		Adv.DirectPlaySequence("SEQ_MIA_3_019_81", 301981);

		// After sequence play Sub301981_BattleEnd to
	}
	//-------------------------------------------------------------------------
	//	Battle end
	//-------------------------------------------------------------------------
	void Sub301981_BattleEnd()
	{
		auto Ctrl = Adv.OnBeginEvent(false);

		auto Spawner  = FindTargetPoint(FName("Encount301980"));
		auto Explorer = Cast<AASSpawnExplorer>(Spawner);
		Explorer.DropBackpack();
		Explorer.DestroyActor();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();
	}

}; // class DeepEvent41
