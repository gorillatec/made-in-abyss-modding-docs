//*****************************************************************************
//	Event utility
//*****************************************************************************
import Core.Fiber;
import Core.ASEventFlags;
import Core.ASEventOverlapBase;
//*****************************************************************************
//	Play info
//*****************************************************************************
	/**
	 * UMIAGameInstanceget
	 *
	 * @return  UMIAGameInstance
	 */
	UMIAGameInstance GameInst()
	{
		return UMIAGameInstance::GetGameInstance();
	}

	/**
	 * AMIAGameModeBaseget
	 *
	 * @return  AMIAGameModeBase
	 */
	AMIAGameModeBase GetGameMode()
	{
		return Cast<AMIAGameModeBase>(Gameplay::GetGameMode());
	}

	/**
	 * HelloWhether mode
	 *
	 * @return  truethenHelloMode
	*/
	bool IsHelloMode()
	{
		auto GI = GameInst();
		if(GI == nullptr) return true;

		return GI.bIsHelloMode;
	}

	/**
	 * Inside the Abyss?
	 *
	 * @param MapNo  Map number
	 *
	 * @return  trueIf so, inside the Abyss
	 */
	bool IsMapOfAbyss(const int MapNo)
	{
		return MapNo >= 1 && MapNo <= 50;
	}

	/**
	 * Get Abyss time
	 *
	 * @return  hour*100+minute(15hour20If minutes 1520)
	 */
	int GetAbyssTime()
	{
		int Hour = 0, Minute = 0;

		GameInst().GetAbyssTime(Hour, Minute);

		return Hour * 100 + Minute;
	}

	/**
	 * Enable or disable enemies that attack the player
	 *
	 * @param bEnable  trueIf so, enable
	 */
	bool SetRaidEnable(const bool bEnable)
	{
		return GameInst().SpawnManager.SetRaidEnable(bEnable);
	}

	//-------------------------------------------------------------------------
	//	event
	//-------------------------------------------------------------------------
	/**
	 * Get event number
	 *
	 * @return  Event number
	 */
	int GetEventNo() { return GameInst().PlayEventNo; }

	/**
	 * Set event number
	 *
	 * @param EventNo  Event number
	 */
	void SetEventNo(const int EventNo) { GameInst().PlayEventNo = EventNo; }

	/**
	 * Orth town destination unlock check
	 *
	 * @param Place  Move destination
	 *
	 * @return  trueIf so, unlocked
	 */
	UFUNCTION(BlueprintCallable, Category = "AS|Event")
	bool IsOpenOrthPlace(const EOrthSelectPlace Place)
	{
		// "Belchero Orphanage" is always unlocked
		if(Place == EOrthSelectPlace::OSP_BercelloOrphanage) return true;

		const int EvNo = GetEventNo();
		if(IsHelloMode())
		{
			// "Abyss Gate" is always unlocked
			if(Place == EOrthSelectPlace::OSP_AbyssGate) return true;

			// "Laffi's shop" is MIA_1_003_32"Settle 2 quests" onward
			if(Place == EOrthSelectPlace::OSP_LaffyShop && EvNo >= 100332) return true;

			// "Cave Raider Guild Headquarters" is not unlocked
			// "Tool Shop" is not unlocked
			// "Relic appraisal shop" is not unlocked
			// "Caravan Fleet" is not unlocked
			return false;
		}
		else
		{
			// "Abyss Gate"
			if(Place == EOrthSelectPlace::OSP_AbyssGate)
			{
				return !(false
					// MIA_2_003_10Not unlocked if Report the fall accident to Jiruo
					|| EvNo == 200310
				);
			}
			// "Caravan Fleet"
			if(Place == EOrthSelectPlace::OSP_FleetCaravan)
			{
				// MIA_2_003_10Unlocked after Report the fall accident to Jiruo
				return GetEventNo() >= 200320;
			}

			// "Cave Raider Guild Headquarters" is always unlocked
			// "Tool Shop" is always unlocked
			// "Relic Appraisal Office" is always unlocked
			// "Laffi's shop" is always unlocked
			return true;
		}
	}

//*****************************************************************************
//	Event flag
//*****************************************************************************
	/**
	 * Get event flag
	 *
	 * @param Flag  flag name
	 *
	 * @return  Flag state
	 */
	bool GetEvFlag(const EEventFlag Flag)
	{
		return GameInst().IsEventFlag(int(Flag));
	}

	/**
	 * Set event flag
	 *
	 * @param Flag   flag name
	 * @param Value  Flag value
	 */
	void SetEvFlag(const EEventFlag Flag, const bool Value = true)
	{
		auto GI = GameInst();

		if(Value) GI.EventFlagOn(int(Flag));
		else	  GI.EventFlagOff(int(Flag));
	}

	/**
	 * Get event value flag
	 *
	 * @param Flag  flag name
	 *
	 * @return  Flag value
	 */
	int GetEvVal(const EEventValue Flag)
	{
		return GameInst().EventValues[int(Flag)];
	}

	/**
	 * Set event value flag
	 *
	 * @param Flag   flag name
	 * @param Value  Flag value
	 */
	void SetEvVal(const EEventValue Flag, const int Value)
	{
		GameInst().EventValues[int(Flag)] = Value;
	}

	/**
	 * Get event value flag by bit
	 *
	 * @param Flag  flag name
	 * @param Bit   Bit position
	 *
	 * @return  Flag value
	 */
	bool BitGetEvVal(const EEventValue Flag, const int Bit)
	{
		return (GameInst().EventValues[int(Flag)] & (1 << Bit)) != 0;
	}

	/**
	 * Set event value flag by bit
	 *
	 * @param Flag   flag name
	 * @param Bit    Bit position
	 * @param Value  Flag value
	 */
	void BitSetEvVal(const EEventValue Flag, const int Bit, const bool Value = true)
	{
		int OldValue = GameInst().EventValues[int(Flag)];

		if(Value) OldValue |= 1 << Bit;
		else	  OldValue &= 0x7fffffffffffffff ^ (1 << Bit);

		GameInst().EventValues[int(Flag)] = OldValue;
	}

	/**
	 * Increment event value flag
	 *
	 * @param Flag  flag name
	 *
	 * @return  Flag value after increment
	 */
	int IncEvVal(const EEventValue Flag)
	{
		return ++ GameInst().EventValues[int(Flag)];
	}

	/**
	 * Whether the event is cleared
	 *
	 * @param Flag  flag name
	 *
	 * @return  The event is already cleared
	 */
	bool IsEvCleared(const EEventValue Flag)
	{
		return GetEvVal(Flag) == -1;
	}

	/**
	 * Clear the event
	 *
	 * @param Flag  flag name
	 */
	void EvCleared(const EEventValue Flag)
	{
		SetEvVal(Flag, -1);
	}

	/**
	 * Check event occurrence conditions
	 *
	 * @param Flag     flag name
	 * @param Phase    Progress
	 * @param Cleared  Cleared event(Optional)
	 */
	bool IsEvActive(
		const EEventValue Flag,
		const int Phase,
		const EEventValue Cleared = EEventValue::ENUM_MAX
	) {
		const auto GI = GameInst();

		// When a check of cleared events is required
		if(Cleared != EEventValue::ENUM_MAX)
		{
			if(GI.EventValues[int(Cleared)] != -1) return false;
		}

		int Value = GI.EventValues[int(Flag)];

		return (true
			// event not cleared
			&& Value != -1
			// Progress check
			&& Value == Phase
		);
	}

//*****************************************************************************
//	Player info
//*****************************************************************************
	/** Get player */
	AMIAPlayerBase GetPlayer()
	{
		return Cast<AMIAPlayerBase>(Gameplay::GetPlayerCharacter(0));
	}

	/**
	 * Set whistle rank
	 *
	 * @param Rank  Whistle rank
	 * 		  WR_Bell   with bell
	 *		  WR_Red    Red Whistle
	 *		  WR_Blue   Blue Whistle
	 *		  WR_Moon   Moon Whistle
	 *		  WR_Black  Black Whistle
	 *		  WR_White  White Whistle
	 */
	void SetWhistle(const EWhistleRank Rank)
	{
		auto Player = GetPlayer();
		if(Player != nullptr) Player.StatusManager.Attribute.Whistle = Rank;
		GameInst().PlayerAttribute.Whistle = Rank;
	}

	/**
	 * Get whistle rank
	 *
	 * @return  Whistle rank
	 * 			WR_Bell   with bell
	 *			WR_Red    Red Whistle
	 *			WR_Blue   Blue Whistle
	 *			WR_Moon   Moon Whistle
	 *			WR_Black  Black Whistle
	 *			WR_White  White Whistle
	 */
	EWhistleRank GetWhistle()
	{
		return GameInst().PlayerAttribute.Whistle;
	}

	/**
	 * Check whistle rank
	 *
	 * @param Rank  Whistle rank
	 * 		   WR_Bell   with bell
	 *		   WR_Red    Red Whistle
	 *		   WR_Blue   Blue Whistle
	 *		   WR_Moon   Moon Whistle
	 *		   WR_Black  Black Whistle
	 *		   WR_White  White Whistle
	 *
	 * @return trueIf so, whistle rank isRankOr higher
	 */
	bool CheckWhistle(const EWhistleRank Rank)
	{
		return GameInst().PlayerAttribute.Whistle >= Rank;
	}

	/**
	 * Tiare's whistle(second whistle)get
	 */
	void SetSecondWhistle(const bool bSecond = true)
	{
		GameInst().PlayerAttribute.bSecondWhistle = bSecond;
	}

	/**
	 * Whether the specified item is held
	 *
	 * @param ItemID    ItemID
	 * @param bIsAbyss  trueif so, Abyss,falseif so, Orth
	 *
	 * @return  trueIf so, has it
	 */
	bool HasItem(const int ItemID, const bool bIsAbyss = false)
	{
		return MIAStatus::PlayerHasItem(
			ItemID,
			bIsAbyss,
			false,
			true
		);
	}

	/**
	 * Whether the specified item type is held
	 *
	 * @param Kind       Item type
	 * @param bIsAbyss   trueif so, Abyss,falseif so, Orth
	 * @param CharaKind  When cooking(1:Nanachi,2:Mio)
	 */
	bool HasItem(const EItemKind Kind, const bool bIsAbyss = false, int CharaKind = 0)
	{
		// Cooking, materials
		if(Kind == EItemKind::IK_Cuisine || Kind == EItemKind::IK_Material)
		{
			return MIAStatus::ExpandPlayerHasItemKind(
				Kind,
				Kind == EItemKind::IK_Cuisine ? CharaKind : 0,
				bIsAbyss,
				false,
				true
			);
		}
		// Other than cooking and materials
		else
		{
			return MIAStatus::PlayerHasItemKind(
				Kind,
				bIsAbyss,
				false,
				true
			);
		}
	}

	/**
	 * Get the owned count of the specified item
	 *
	 * @param ItemID    ItemID
	 * @param bIsAbyss  trueif so, Abyss,falseif so, Orth
	 *
	 * @return  Owned count
	 */
	int HasItemNum(const int ItemID, const bool bIsAbyss = false)
	{
		return MIAStatus::PlayerHasItemNum(
			ItemID,
			bIsAbyss,
			bIsAbyss ? false : true,
			true
		);
	}

	/**
	 * Whether the player is indoors
	 *
	 * @return  trueIf so, indoors
	 */
	bool PlayerIsSafeHouse()
	{
		return GetPlayer().IsInSafeHouse();
	}

	/** Wait for Mail Balloon to end(sync) */
	void WaitBulletinShip()
	{
		auto Tag = ULibUtilities::StringToGameplayTag("Action.Use.BulletinShip");
		while(GetPlayer().HasGameplayTag(Tag)) pause();
	}

	/** Whether the player is alive and idle(sync) */
	bool IsAliveAndIdle()
	{
		auto Player = GetPlayer();
		while(Player.ASIsBusy())
		{
			if(Player.GetIsDead()) return false;
			pause();
		}
		return true;
	}

//*****************************************************************************
//	Supporter info
//*****************************************************************************
	/**
	 * Get the supporter's asset name
	 *
	 * @param SupporterID  supporterID
	 */
	FString GetSupporterAssetName(const int SupporterID)
	{
		auto Info = MIADatabase::GetMIASupporterInfo(SupporterID);
		if(Info.Id == 0) return "";

		// Original character
		if(Info.CharaId > 0)
		{
			FString AssetName = "0010Riko";

				 if(Info.CharaId ==  10) AssetName = "0010Riko";
			else if(Info.CharaId ==  20) AssetName = "0020Reg";
			else if(Info.CharaId == 140) AssetName = "0140Jiruo";
			else if(Info.CharaId == 160) AssetName = "0160Nat";
			else if(Info.CharaId == 180) AssetName = "0180Marulk";
			else if(Info.CharaId == 190) AssetName = "0190Simred";
			else if(Info.CharaId == 210) AssetName = "0210Yelme";
			else if(Info.CharaId == 380) AssetName = "0380Tiare";
			else if(Info.CharaId == 390) AssetName = "0390Dorothea";
			else if(Info.CharaId == 400) AssetName = "0400Raoul";

			return FString::Printf(
				"/Game/MadeInAbyss/Characters/%s/AI/BP_%sAI.BP_%sAI_C",
				AssetName, AssetName, AssetName
			);
		}

		// Hired supporter
		return "/Game/MadeInAbyss/Characters/Supporter/AI/BP_Supporter.BP_Supporter_C";
	}

	/**
	 * get supporter
	 *
	 * @param PartyIndex  Party index(1~3)
	 */
	AMIAAISupporterBase GetSupporter(const int PartyIndex)
	{
		TArray<AMIACharacterBase> Party;
		GetGameMode().GetParty(false, Party);

		if(PartyIndex < Party.Num())
		{
			return Cast<AMIAAISupporterBase>(Party[PartyIndex]);
		}
		return nullptr;
	}

//*****************************************************************************
//	Database
//*****************************************************************************
	/**
	 * Get recipe info
	 *
	 * @param ItemID	  ItemID
	 * @param RecipeInfo  Recipe info storage destination
	 *
	 * @return  trueIf so, get succeeded
	 */
	bool GetRecipeInfo(const int ItemID, FMIACookingRecipeInfo &RecipeInfo)
	{
		RecipeInfo = MIADatabase::GetMIACookingRecipeInfo(ItemID);

		return RecipeInfo.Id > 0;
	}

	/**
	 * CookingSEof play
	 *
	 * @param ItemID  ItemID
	 */
	void PlayCookingSE(const int ItemID)
	{
		FMIACookingRecipeInfo RecipeInfo;

		if(GetRecipeInfo(ItemID, RecipeInfo)) PlaySystemSe(44 + RecipeInfo.MakeSeNo);
	}

	/**
	 * Get the food popup number
	 *
	 * @param ItemID  ItemID
	 *
	 * @return  Popup number
	 */
	int GetFoodPopup(const int ItemID)
	{
		FMIACookingRecipeInfo RecipeInfo;

		if(GetRecipeInfo(ItemID, RecipeInfo)) return RecipeInfo.PopupID;
		return 0;
	}

	/**
	 * Recover health with cooking
	 *
	 * @param ItemID  ItemID
	 */
	void RecoveryHealth(const int ItemID)
	{
		GetPlayer().StatusManager.RecoveryItem(MIADatabase::MakeMIAItem(ItemID));
	}

//*****************************************************************************
//	Flag management subsystem
//*****************************************************************************
	/**
	 * Unlock recipe
	 */
	void FlagManReleaseRecipe(const int32 ID)
	{
		GameInst().GetFlagManager().ReleaseRecipe(ID);
		PlaySystemSe(15);
	}

	/**
	 * Unlock encyclopedia character
	 *
	 * @param CharaID   characterID
	 * @param Features  Feature index
	 */
	void ReleaseCharacter(const int CharaID, const int Features = 0)
	{
		GameInst().GetFlagManager().ReleaseCharacter(CharaID, Features);
	}

	/**
	 * Unlock encyclopedia primeval creature
	 *
	 * @param EnemyID  EnemyID
	 */
	void ReleaseEnemy(const int EnemyID)
	{
		const auto GI = GameInst();
		auto FlagMan = GameInst().GetFlagManager();

		// Monster encounter
		if(!FlagMan.IsEncountedMonster(EnemyID)) FlagMan.SetEncounteMonster(EnemyID);
		// Habitat layer
		if(!FlagMan.IsReleasedCollectMonsterKind(EnemyID, ECollectInfoKind::CIK_Floor))
		{
			int Floor = MIADatabase::GetMIAMapInfomation(GI.PlayMapNo, 0).Floor;
			FlagMan.ReleaseCollectMonsterInfo(EnemyID, ECollectInfoKind::CIK_Floor, Floor);
		}
		// Habitat
		if( !FlagMan.IsReleasedCollectMonsterKind(EnemyID, ECollectInfoKind::CIK_Habitat))
		{
			FlagMan.ReleaseCollectMonsterInfo(EnemyID, ECollectInfoKind::CIK_Habitat, GI.PlayMapNo);
		}
	}

//*****************************************************************************
//	sound
//*****************************************************************************
	/**
	 * systemSEof play
	 *
	 * @param SeNo  SEnumber
	 */
	void PlaySystemSe(const int SeNo)
	{
		UMIASingletonObject::GetInstance().PlaySystemSe(SeNo);
	}

	/**
	 * mapBGMGet number
	 *
	 * @return  mapBGMnumber
	 */
	int GetMapBgm()
	{
		const auto GI = GameInst();

		if(GI.PlayMapNo >= 1)
		{
				 if(GI.PlayMapNo <=  3) return 13; // 1st Layer 1
			else if(GI.PlayMapNo <=  6) return 14; // 1st Layer 2
			else if(GI.PlayMapNo <=  9) return 15; // 1st Layer 3
			else if(GI.PlayMapNo <= 15) return 16; // 2nd Layer 1
			else if(GI.PlayMapNo == 16) return 24; // Seeker Camp
			else if(GI.PlayMapNo <= 20) return 17; // 2nd Layer 2
			else if(GI.PlayMapNo <= 25) return 18; // 3rd Layer 1
			else if(GI.PlayMapNo <= 30) return 19; // 3rd Layer 2
			else if(GI.PlayMapNo == 31) return 25; // Nanachi House
			else if(GI.PlayMapNo <= 34) return 20; // 4th Layer 1
			else if(GI.PlayMapNo <= 38) return 21; // 4th Layer 2
			else if(GI.PlayMapNo <= 41) return 43; // 5th Layer 1
			else if(GI.PlayMapNo <= 48) return 22; // 5th Layer 1
			else if(GI.PlayMapNo == 49) return 26; // Front Base
			else if(GI.PlayMapNo == 50) return 22; // 5th Layer 1
			else if(GI.PlayMapNo == 60) return  7; // city of Orth
			else if(GI.PlayMapNo == 80) return 27; // Belchero Orphanage
		}
		return -1;
	}

//*****************************************************************************
//	Utility
//*****************************************************************************
	/**
	 * Get the pad press state
	 *
	 * @param Key  Button to check
	 *
	 * @return  trueIf so, was pressed
	 */
	bool IsRegdButtonPressed(const EKeyStateAssign Key)
	{
		AMIAPlayerController PC = Cast<AMIAPlayerController>(Gameplay::GetPlayerController(0));

		// START, SELECT is disabled while the menu is shown
		if(false
			|| Key == EKeyStateAssign::PAD_START
			|| Key == EKeyStateAssign::PAD_SELECT
		) {
			if(PC.bShowedMenu || PC.bOpenedSystemMenu) return false;
		}
		// START, SELECT prohibit simultaneous press with
		else if(false
			|| PC.IsRegdButtonPressed(EKeyStateAssign::PAD_START)
			|| PC.IsRegdButtonPressed(EKeyStateAssign::PAD_SELECT)
		) return false;

		return PC.IsRegdButtonPressed(Key);
	}

	/**
	 * Search for the target point
	 *
	 * @param Tag  Target point name
	 *
	 * @return  Target pointActor
	 */
	AActor FindTargetPoint(const FName& Tag)
	{
		TArray<AActor> Actors;
		Gameplay::GetAllActorsWithTag(Tag, Actors);

		if(Actors.Num() == 0) Log("No Target(" + Tag.ToString() + ")");

		return Actors.Num() >= 1 ? Actors[0] : nullptr;
	}

	/**
	 * Search for camera
	 *
	 * @param Tag  Camera tag name
	 *
	 * @return  camera
	 */
	ACineCameraActor FindCamera(const FName& Tag)
	{
		auto Actor = FindTargetPoint(Tag);
		if( Actor == nullptr) return nullptr;

		return Cast<ACineCameraActor>(Actor);
	}

	/**
	 * Search by tag and enable or disable collision
	 *
	 * @param Tag         Tag name
	 * @param bIsEnable   trueIf so, collision enabled
	 * @param Caution     caution type
	 * @param bMarking    trueIf so, also mark
	 * @param QuestID     Quest number
	 * @param bSetHidden  truethenHiddenInGameAlso set
	 * @param SubIndex    sub-index
	 */
	void EnableCollisionFromFindTag(
		const FName& Tag,
		const bool bIsEnable = true,
		const EMIACautionEnum Caution = EMIACautionEnum::None,
		const bool bMarking = false,
		const int QuestID = 0,
		const bool bSetHidden = false,
		const int SubIndex = 0
	) {
		TArray<AActor> Actors;
		Gameplay::GetAllActorsWithTag(Tag, Actors);

		for(auto Actor : Actors)
		{
			Actor.SetActorEnableCollision(bIsEnable);
			if(bSetHidden) Actor.SetActorHiddenInGame(!bIsEnable);

			auto Overlap = Cast<UASEventOverlapBase>(Actor);
			if(Overlap == nullptr) continue;

			// Show caution
			if(Overlap.bUseCaution)
			{
				Overlap.ShowCaution(
					bIsEnable ? Caution : EMIACautionEnum::None,
					bMarking,
					QuestID,
					SubIndex,
					Overlap.bShowButton,
					Overlap.IconId
				);
			}
		}
	}

	/**
	 * Search by tag andActorof deletion
	 *
	 * @param Tag  Tag name
	 */
	void DestroyActorFromFindTag(const FName& Tag)
	{
		TArray<AActor> Actors;
		Gameplay::GetAllActorsWithTag(Tag, Actors);

		for(auto Actor : Actors) { Actor.DestroyActor(); }
	}

	/**
	 * Enable examinable objects
	 */
	void ShowEventMakeSure(const FName& Tag = n"EvMakeSure", const bool bHide = false)
	{
		HideEventMakeSure(Tag, bHide);
	}

	/**
	 * Disable and enable settings for examinable objects
	 *
	 * @param Tag    ActorTagName
	 * @param bHide  trueif so, hide
	 */
	void HideEventMakeSure(const FName& Tag = n"EvMakeSure", const bool bHide = true)
	{
		TArray<AActor> Actors;
		Gameplay::GetAllActorsWithTag(Tag, Actors);

		for(int i = 0 ; i < Actors.Num() ; ++ i)
		{
			auto Actor = Cast<AMIAEventTalkableActor>(Actors[i]);
			if(Actor != nullptr)
			{
				Actor.SetHide(bHide);
			}
		}
	}

	/**
	 * Get the tag for the tutorial
	 *
	 * @param ID  TutorialID
	 */
	FName GetTutorialTag(const int ID)
	{
		return FName(FString::Printf("EvOverlap_E8000%02d", ID));
	}

	/**
	 * Get the staff roll index
	 *
	 * @return  index(0:Steam, 1:ASIA, 2:US, 3:EU)
	 */
	UFUNCTION(BlueprintPure)
	int GetStaffRollIndex()
	{
		auto Platform = Gameplay::GetPlatformName();
		auto Country  = GameInst().ShippingCountry;

		if(Platform == "PS4" || Platform == "Switch")
		{
				 if(Country == "US") return 2;
			else if(Country == "EU") return 3;
			else return 1;
		}
		return 0;
	}
