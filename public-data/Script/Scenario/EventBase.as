//*****************************************************************************
//	Event base
//*****************************************************************************
import Core.ASEventLevelActor;

class EventBase : AASEventBase
{
	//*************************************************************************
	//	variable
	//*************************************************************************
	// Some kind of ID passed to the special eventID
	private int ExtraEventID = 0;
	// State of attacking enemies before encountering a dangerous creature
	private bool bOldRaidEnable = true;
	// Reference counter for dangerous creature territory
	private int RefInsideCount = 0;
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// Update event state
		UpdateEvent();

		return false;
	}
	//*************************************************************************
	//	Update event state
	//*************************************************************************
	void UpdateEvent() override
	{
		// Update event state
		UpdateEventState();
		// Exclamation mark and collision settings
		UpdateCautionAndCollision();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision() {}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		ExtraEventID = 0;

		if(CallEvNo == 201 || CallEvNo == 421)
		{
			ExtraEventID = CallEvNo;
			// Piton platform
			if(CallEvNo == 421) DestroyActorFromFindTag(n"EvTutorial_421");
		}

		// Show tutorial
		if(ExtraEventID != 0 && Adv.IsShowedTutorial(ExtraEventID))
		{
			if(!Adv.bPlayedTutorial) OnExecEvent(n"OnDrawTutorialEvent");
		}

		return false;
	}
	//*************************************************************************
	//	Special event
	//*************************************************************************
	bool OnExtraEvent(const int EvNo, const EExEventType EventType, const int ID) override
	{
		if(!Adv.bIsLevelInitialized) return false;
		ExtraEventID = ID;

		// Quest update
		if(EventType == EExEventType::QUEST_UPDATE)
		{
			// Update event state
			OnExecEvent(n"UpdateEvent");
			return false;
		}
		// Tutorial
		else if(true
			&& EventType == EExEventType::TUTORIAL
			// Not during an event
			&& !Adv.bIsPlayEvent
			// Unseen tutorial
			&& Adv.IsShowedTutorial(ID, ID != 371)
			// Not in Reg mode
			&& EvNo != 100851
		) {
			// The map tutorial is inside the Abyss
			if(ID == 241 && !IsMapOfAbyss(Adv.PlayMapNo) && Adv.PlayMapNo != 16) return false;

			// Mark as read so it is not called repeatedly
			Adv.GI.SetTutorialFlag(ID);

			OnExecEvent(n"OnDrawTutorialEvent");
			return true;
		}

		return false;
	}
	//*************************************************************************
	//	Add events and cautions(Inside the Abyss)
	//*************************************************************************
	protected void AddAbyssEvent(
		const int MapNo,
		const int CharaID,
		const int EventNo,
		const EMIACautionEnum Type,
		const FVector Location = FVector::ZeroVector,
		const int QuestID = 0,
		const int SubIndex = 0
	) {
		EventStatus.AddEvent(MapNo, CharaID, Type, EventNo);
		Adv.AddCaution(Type, EventNo, MapNo, Location, QuestID, SubIndex);
	}
	//*************************************************************************
	//	Add map caution
	//*************************************************************************
	protected void AddMapCaution(const int MapNo, const EMIACautionEnum Type)
	{
		int EventNo = 700000 + MapNo;
		Adv.AddCaution(Type, EventNo, EventNo);
	}
	//*************************************************************************
	//	Show tutorial(With only one OnBeginEvent do)
	//
	//	@param ID  TutorialID
	//*************************************************************************
	void OnDrawTutorialEvent(const int ID)
	{
		ExtraEventID = ID;
		OnExecEvent(n"OnDrawTutorialEvent");
	}
	//*************************************************************************
	//	Show tutorial(With only one OnBeginEvent do)
	//*************************************************************************
	private void OnDrawTutorialEvent()
	{
		// Viewed the tutorial
		int DrawID = FMath::Abs(ExtraEventID);
		Adv.GI.SetTutorialFlag(DrawID);

		bool bOldIsPlayEvent = Adv.bIsPlayEvent;

		Adv.bPlayedTutorial = true;
		Adv.SetTickableWhenPaused(true);
		GetPlayer().OnStartTutorial( ExtraEventID );

		// Forbid menu
		bool bSystemMneu = Adv.PC.bCanOpenSystemMenu;
		bool bPauseMneu  = Adv.PC.bCanOpenMenu;
		Adv.PC.bCanOpenSystemMenu = false;
		Adv.PC.bCanOpenMenu = false;

		if(ExtraEventID < 241 || ExtraEventID > 272)
		{
			while(Adv.PC.bOpenedSystemMenu || Adv.PC.bShowedMenu) pause();
			pause();
		}

		// Stop the game
	    bool bIsGamePaused = Gameplay::IsGamePaused();
		if(!bIsGamePaused) Gameplay::SetGamePaused(true);

		auto Ctrl = Adv.OnBeginEventTutorial();

		// Camera to the sequence's last position
		if(ExtraEventID < 0)
		{
			auto Camera = FindCamera(FName(FString::Printf("Tuto%02d_Cam", FMath::Abs(ExtraEventID) / 10)));
			if(Camera != nullptr) Adv.PC.SetViewTargetWithBlend(Camera, 0.f);

			// Hide the player and supporter
			Adv.ShowParty(false);
		}

		// The gimmick is shown
		Adv.PC.HideInSequence(false);
		Adv.PC.HideHUD(false);
		Adv.FadeIn(ExtraEventID < 0 ? 0.f : 0.5f);

		UASEventPicture RefPic = nullptr;
		while(true)
		{
			// Get tutorial info
			auto Info = MIADatabase::GetTutorialInfo(DrawID);
			if(Info.ID == 0)
			{
				// Continuous play
				if(DrawID == 13)
				{
					DrawID = 151;
					Adv.GI.SetTutorialFlag(DrawID);
					continue;
				}
				else if(DrawID == 53)
				{
					DrawID = 451;
					Adv.GI.SetTutorialFlag(DrawID);
					continue;
				}
				break;
			}

			// Has image
			if(Info.GId > 0 && (RefPic == nullptr || RefPic.ID != Info.GId))
			{
				RefPic = Ctrl.SpawnPicture(Info.GId, true);
				PlaySystemSe(50);
				RefPic.In().WaitAnime();
			}
			else if(Info.GId <= 0 && RefPic != nullptr)
			{
				RefPic.Out().WaitAnime();
				Ctrl.DestroyPicture(RefPic);
				RefPic = nullptr;
			}

			Adv.GI.AddBackLog(-9001030, DrawID);
			Adv.ShopMsg(740, Info.Text, 0, true);
			Adv.Widget.ClearMessage(true);

			++ DrawID;
		}
		Adv.MsgClose();

		// Image fade out
		if(RefPic != nullptr)
		{
			RefPic.Out().WaitAnime();
			Ctrl.DestroyPicture(RefPic);
		}

		// Other than the Quest tutorial
		if(!bOldIsPlayEvent && ExtraEventID != 371)
		{
			// Update event state
			UpdateEvent();

			Adv.OnEndEvent(false, bSkipShowParty: ExtraEventID > 0);

		}
		Adv.bIsPlayEvent = bOldIsPlayEvent;

		// Unpause
		Gameplay::SetGamePaused(bIsGamePaused);

		GetPlayer().OnEndTutorial();
		Adv.SetTickableWhenPaused(false);
		Adv.bPlayedTutorial = false;

		// Allow menu
		Adv.PC.bCanOpenSystemMenu = bSystemMneu;
		Adv.PC.bCanOpenMenu		  = bPauseMneu;
	}
	//*************************************************************************
	//	Enter territory
	//*************************************************************************
	void OnEnterTerritoryEvent(const int EvNo, const int32 EnemyID) override
	{
		int BgmNo = 0;
		if(false
			// crayfish
			|| EnemyID == 1020
			// crayfish(azure)
			|| EnemyID == 1021
			// crayfish(ancestor)
			|| EnemyID == 1022
			// Silkfang
			|| EnemyID == 1070
			// Ottobas
			|| EnemyID == 1090
			// Corpse-weeper
			|| EnemyID == 1100
			// Crimson Splitjaw
			|| EnemyID == 1110
			// Madokajack
			|| EnemyID == 1120
			// Stingerhead
			|| EnemyID == 1150
			// Japanese spider crab
			|| EnemyID == 1300
		) {
			BgmNo = 36;
		}
		else if(false
			// Amaranthine-deceptor
			|| EnemyID == 1130
			// Orb Piercer
			|| EnemyID == 1140
		) {
			BgmNo = 33;
		}
		else if(false
			// Light-eater
			|| EnemyID == 1290
			// Tidal-freezer
			|| EnemyID == 1310
		) {
			BgmNo =  33;
		}
		// Ink Flower
		else if(EnemyID == 1320)
		{
			BgmNo = 33;
		}

		if(BgmNo != 0)
		{
			++ RefInsideCount;
			if(RefInsideCount == 1)
			{
				Adv.StopGameBgm(2.f);
				Adv.PlayGameBgm(BgmNo);
				// Mail Balloon save prohibited
				Adv.bNotSaveInEvent = true;
				// Player-attacking enemies disabled
				bOldRaidEnable = SetRaidEnable(false);
			}
		}
	}
	//*************************************************************************
	//	Leave territory
	//*************************************************************************
	void OnLeaveTerritoryEvent(const int EvNo, const int32 EnemyID) override
	{
		// If the player is deadBGMContinue
		if(GetPlayer().GetIsDead()) return;

		if(false
			// crayfish
			|| EnemyID == 1020
			// crayfish(azure)
			|| EnemyID == 1021
			// crayfish(ancestor)
			|| EnemyID == 1022
			// Silkfang
			|| EnemyID == 1070
			// Ottobas
			|| EnemyID == 1090
			// Corpse-weeper
			|| EnemyID == 1100
			// Crimson Splitjaw
			|| EnemyID == 1110
			// Madokajack
			|| EnemyID == 1120
			// Amaranthine-deceptor
			|| EnemyID == 1130
			// Orb Piercer
			|| EnemyID == 1140
			// Stingerhead
			|| EnemyID == 1150
			// Light-eater
			|| EnemyID == 1290
			// Japanese spider crab
			|| EnemyID == 1300
			// Tidal-freezer
			|| EnemyID == 1310
			// Ink Flower
			|| EnemyID == 1320
		) {
			-- RefInsideCount;
			if(RefInsideCount == 0)
			{
				Adv.StopGameBgm(2.f);
				Adv.PlayGameBgm(GetMapBgm());
				// Mail Balloon save allowed
				Adv.bNotSaveInEvent = false;
				// Restore player-attacking enemy state
				SetRaidEnable(bOldRaidEnable);
			}
		}
	}

} // class EventBase
