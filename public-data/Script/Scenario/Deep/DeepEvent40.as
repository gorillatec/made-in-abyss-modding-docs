//*****************************************************************************
//	Map40 5th Layer / Sea of Corpses2
//
//	MIA_9_090 Additional Quest arc: Encounter with a foreign Cave Raider
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;
import Core.ASSpawnExplorer;

class DeepEvent40 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_9_080_10Encounter 1
	// MIA_9_080_20Encounter 2
	private		int				EncountID;		// Encounter number(1~)
	private		int				KillCount;		// Number of enemies defeated
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_9_080_10Encounter 1
		// MIA_9_080_10Encounter 2
		if(true
			&& (CallEvNo == 908010 || CallEvNo == 908020)
			&& IsEvCleared(EEventValue::SUB_CAVE_RAIDER)
		) {
			EncountID = (CallEvNo - 908000) / 10;
			OnExecEvent(n"Extra9080x0_BattleStart");
		}

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_9_080_10Encounter 1
		// MIA_9_080_10Encounter 2
		if(Tag == n"Extra908010" || Tag == n"Extra908020")
		{
			++ KillCount;
			if(KillCount >= 3) OnExecEvent(n"Extra9080x0_BattleEnd");
		}
	}
//*****************************************************************************
//	MIA_9_090 Additional Quest arc: Encounter with a foreign Cave Raider
//*****************************************************************************
	//*************************************************************************
	//	MIA_9_080_10Encounter 1
	//	MIA_9_080_20Encounter 2
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Extra9080x0_BattleStart()
	{
		auto Spawner  = FindTargetPoint(FName(FString::Printf("Encount9080%d0", EncountID)));
		auto Explorer = Cast<AASSpawnExplorer>(Spawner);

		// Voice playback on encounter
		Adv.StopGameBgm();
		Explorer.PlayEncountVoice();

		auto Ctrl = Adv.OnBeginEvent(bSkipMute:true);

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_EEX0" + EncountID);
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		ShowBossWall  (FName(FString::Printf("BossField_E9080%d0", EncountID)));
		Adv.WarpPlayer(FName(FString::Printf("EvPlayer_E9080%d0" , EncountID)));
		KillCount = 0;

		Adv.PlayGameBgm(9); // generic battle

		Adv.OnEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Battle end
	//-------------------------------------------------------------------------
	void Extra9080x0_BattleEnd()
	{
		if(!IsAliveAndIdle()) return;

		auto Spawner  = FindTargetPoint(FName(FString::Printf("Encount9080%d0", EncountID)));
		auto Explorer = Cast<AASSpawnExplorer>(Spawner);

		// Play subjugation voice
		Adv.StopGameBgm();
		Explorer.PlaySubjugationVoice();

		auto Ctrl  = Adv.OnBeginEvent(false, bSkipMute:true);

		Adv.StopGameBgm();
		Adv.BlackFadeOut(1.f);
		Explorer.DropBackpack();
		UnloadEnemiesLevel("_EEX0" + EncountID);

		wait(60.f);
		Explorer.DestroyActor();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();
	}

}; // class DeepEvent40
