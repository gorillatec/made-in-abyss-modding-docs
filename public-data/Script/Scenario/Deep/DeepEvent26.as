//*****************************************************************************
//	Map26 3rd Layer / Glass Layer
//
//	MIA_3_015 Subquest arc: Forgotten Item 2
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent26 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Always place the Crimson Splitjaw, and only during Kanoa's quest,
		// Make it appear after taking the music box.

		// After glass rock activation
		if(IsEvCleared(EEventValue::ETC_301520_BENI))
		{
			Adv.RemoteEvent(n"OnEndGlassRockSequence");

			auto Gimmick = FindTargetPoint(n"GrassBlock");
			if(Gimmick != nullptr) Gimmick.DestroyActor();;
		}
		// Before glass rock activation
		// While Crimson Splitjaw is spawned
		else
		{
			Adv.RemoteEvent(n"OnBeginGlassRockSequence");

			if(GetEvVal(EEventValue::ETC_301520_BENI) == 1)
			{
				LoadEnemiesLevel("_S3015");
				Adv.LoadSubLevels(SubLevelList);
			}
		}
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// MIA_3_015_20Crimson splitjaw encounter
		if(Sub3014_IsActive(4)) EnableCollisionFromFindTag(n"EvOverlap_S301520", true, EMIACautionEnum::Sub);
		EnableCollisionFromFindTag(n"EvLostAndFound", Sub3014_IsActive(4), bSetHidden: true);

//		else Adv.RemoveCaution(301520);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_3_015_20Crimson splitjaw encounter
			 if(CallEvNo == 301520) OnExecEvent(n"Sub301520_Seq");
		// MIA_3_015_21Defeat the Crimson Splitjaw at the glass rock
		else if(CallEvNo == 301521) OnExecEvent(n"Sub301521_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_3_015_20Crimson splitjaw encounter
			 if(SeqNo == 301520) OnExecEvent(n"Sub301520_BattleStart");
		// MIA_3_015_21Defeat the Crimson Splitjaw at the glass rock
		else if(SeqNo == 301521) OnExecEvent(n"Sub301521_BattleEnd");
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// Crimson Splitjaw death
		if(Tag == n"Spawn_S3015") SetEvVal(EEventValue::ETC_301520_BENI, 2);
	}
//*****************************************************************************
//	MIA_3_015 Subquest arc: Forgotten Item 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_015_20Crimson splitjaw encounter
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 3rd Layer, Glass Layer
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	At the place in the Glass Layer where a Crimson Splitjaw is placed by default
	//	When you find the item ***Undecided***, the next event occurs.
	//
	//	Note: At this time, initially set the Crimson Splitjaw as not present.
	//	 The Crimson Splitjaw appearance sequence plays, and the Crimson Splitjaw appears.
	//
	//	It is fine whether this Crimson Splitjaw is defeated or not.
	//	To another stagePCWhen the PC moves, delete the Crimson Splitjaw.
	//	From here on, Crimson Splitjaws appear as usual.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Sub301520_Seq()
	{
		Adv.SequenceSetup();

		EnableCollisionFromFindTag(n"EvOverlap_S301520", false);
		EnableCollisionFromFindTag(n"EvLostAndFound", false, bSetHidden: true);

		SetEvVal(EEventValue::SUB_LOST_AND_FOUND, 5);

		// Play sequence
		Adv.DirectPlaySequence("SEQ_MIA_3_015_20", 301520);

		// After sequence play Sub301520_BattleStart to
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Sub301520_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Complete quest: Kanoa's Forgotten Item 2
		// Add item: Father's keepsake
		MIAStatus::PlayerAddItem(4902, 1, true);

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_S3015");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		SetEvVal(EEventValue::ETC_301520_BENI, 1);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_3_015_21Defeat the Crimson Splitjaw at the glass rock
	//*************************************************************************
	void Sub301521_Seq()
	{
		Adv.SequenceSetup(FadeOutSpeed: 0.25f, bSkipBusyCheck: true);

		UnloadEnemiesLevel("_S3015");

		// Play sequence
		Adv.DirectPlaySequence("SEQ_MIA_3_015_21", 301521, true);

		// After sequence play Sub301521_BattleEnd to
	}
	//-------------------------------------------------------------------------
	//	Battle end
	//-------------------------------------------------------------------------
	void Sub301521_BattleEnd()
	{
		auto Ctrl = Adv.OnBeginEvent(true, false, true);

		Adv.RemoteEvent(n"OnEndGlassRockSequence");
		pause();
		pause();

		EvCleared(EEventValue::ETC_301520_BENI);

		Adv.WarpPlayer(n"EvPos_S301521");

		// Update event state
		UpdateEvent();

		if(GetEvVal(EEventValue::SUB_LOST_AND_FOUND) == 5)
		{
			Adv.OnSaveAndEndEvent();
		}
		else Adv.OnEndEvent();
	}

}; // class DeepEvent26
