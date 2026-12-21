//*****************************************************************************
//	Map38 4th Layer / Deep Tree Remains
//
//	MIA_3_019 Subquest arc: Legendary robot (interference device)
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;

class DeepEvent38 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_3_019_70First encounter with Interference Device 4
	private		UASPreloadActor	EnemyInterferer4;	// Interference Device 4
	private		bool			bIsBattle = false;	// Battle
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// MIA_2_008_11Accept the Black Whistle promotion quest (move)
		if(Sub3019_IsActive(4))
		{
			// Interference Device 4 for event
			EnemyInterferer4 = Adv.PreloadEnemyActor(
				"1630Interferer4", n"EvPos_S301970", false
			);
		}

		// Map39Open entrance to
		bool bIsMove = EnemyInterferer4 == nullptr;
		// Inter-map movement disabled only during promotion quests
		EnableCollisionFromFindTag(n"Travel3900", bIsMove, bSetHidden:true);
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// MIA_4_039To Ozen in progress
		if(Chr4039_IsActive(1, 40) && GetEvVal(EEventValue::EVENT_SUPPORTER_1) != 3)
		{
			// Make Jiruo a supporter
			Adv.AddEventSupporter(3);
		}

		// Update event state
		UpdateEvent();

		return false;
	}
	//*************************************************************************
	//	Update event state
	//*************************************************************************
	void UpdateEvent() override
	{
		//---------------------------------------------------------------------
		//	Setup character for conversation
		//---------------------------------------------------------------------
		// MIA_3_019_70First encounter with Interference Device 4
		if(EnemyInterferer4 != nullptr) EnemyInterferer4.Show();

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// MIA_3_019_70First encounter with Interference Device 4
		if(EnemyInterferer4 != nullptr && !bIsBattle) EnableCollisionFromFindTag(n"EvOverlap_S301970");
		else Adv.RemoveCaution(301970);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_3_019_70First encounter with Interference Device 4
		if(EnemyInterferer4 != nullptr && CallEvNo == 301970) OnExecEvent(n"Sub301970_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_3_019_70First encounter with Interference Device 4
		if(SeqNo == 301970)
		{
			OnExecEvent(n"Sub301970_BattleStart");
		}
		// MIA_3_019_71Battle with Interference Device 4 ended
		else if(SeqNo == 301971)
		{
			OnExecEvent(n"Sub301971_BattleEnd");
		}
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_3_019_71Battle with Interference Device 4 ended
		if(Tag == n"Sub3019") OnExecEvent(n"Sub301971_Seq");
	}
//*****************************************************************************
//	MIA_3_019 Subquest arc: Legendary robot (interference device)
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_019_70First encounter with Interference Device 4
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play appearance sequence
	//-------------------------------------------------------------------------
	void Sub301970_Seq()
	{
		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_3_019_70", 301970);

		// After sequence play Sub301970_BattleStart to
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Sub301970_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.ReplayGameBgm(10); // for mid-boss battle

		// Delete event interference device 4
		Adv.DestroyPreloadActor(EnemyInterferer4);
		EnemyInterferer4 = nullptr;

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_S3019");
		Adv.bIsPlayEvent = false;
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		ShowBossWall(n"BossField_S3019");
		bIsBattle = true;

		// Update event state
		UpdateEvent();

		Adv.ShowParty(true);
		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_3_019_71Battle with Interference Device 4 ended
	//*************************************************************************
	void Sub301971_Seq()
	{
		if(!IsAliveAndIdle()) return;

		GameInst().GetFlagManager().CollectMonsterInfo(1630);
		Adv.SequenceSetup(FadeOutSpeed: 0.25f);

		UnloadEnemiesLevel("_S3019");
		bIsBattle = false;

		// Play sequence
		Adv.DirectPlaySequence("SEQ_MIA_3_019_71", 301971);

		// After sequence play Sub301971_BattleEnd to
	}
	//-------------------------------------------------------------------------
	//	Battle end
	//-------------------------------------------------------------------------
	void Sub301971_BattleEnd()
	{
		auto Ctrl = Adv.OnBeginEvent(false);

		// Sublevel loading(Scattering fragments)
		SubLevelList.Empty();
		SubLevelList.Add("/Game/MadeInAbyss/Maps/38/M38_1630_Defeated");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		// Inter-map movement disabled only during promotion quests
		EnableCollisionFromFindTag(n"Travel3900", true, bSetHidden:true);

		// Defeated Interference Device 4
		SetEvFlag(EEventFlag::DEFEAT_ENEMY_1630);

		// Quest achieved: Black Whistle Trial
		Adv.QuestAchieved(50);

		Adv.FadeIn();
		Msg(9001019); // [Information] The survey of Deep Tree Remains should be enough. Let's head back to report.

		// MIA_2_008_10 to
		SetEventNo(200820);

		// Update event state
		UpdateEvent();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();
	}

}; // class DeepEvent38
