//*****************************************************************************
//	 Action
//*****************************************************************************
import DebugMenu.AdDebugMenuClass;
import DebugMenu.AdDebugMenu;

class DebugMenuPageAction : UDebugMenuPage
{
	/** is Abyss */
	bool bIsAbyss;

	/** Hierarchy list */
	TArray<FString> HierarchyList;

	/** Abnormal state list */
	TArray<FString> AbnormalList;

	/** Bullet list */
	TArray<FString> BulletList;

	/** Arrow list */
	TArray<FString> ArrowList;

	/** Voice playback component */
	private AMIAVoicePlayActor VoicePlayActor;

	/** Bgm No */
	private int BgmNo;

	/** Jingle No */
	private int JingleNo = 100;

	/** Bgm Volume */
	private int BgmVolume;

	/** Abyss Time(hour) */
	private int TimeHour;

	/** Abyss Time(minute) */
	private int TimeMinute;

	/** Constructor */
	DebugMenuPageAction()
	{
		auto GI = GameInst();
		if(GI == nullptr) return;

		HierarchyList.Empty();
		HierarchyList.Add("Red Whistle stage 1");
		HierarchyList.Add("Red Whistle stage 2");
		HierarchyList.Add("Red Whistle stage 3");
		HierarchyList.Add("Blue Whistle stage 1");
		HierarchyList.Add("Blue Whistle stage 2");
		HierarchyList.Add("Blue Whistle stage 3");
		HierarchyList.Add("Moon Whistle stage 1");
		HierarchyList.Add("Moon Whistle stage 2");
		HierarchyList.Add("Moon Whistle stage 3");
		HierarchyList.Add("Black Whistle stage 1");
		HierarchyList.Add("Black Whistle stage 2");
		HierarchyList.Add("Black Whistle stage 3");
		HierarchyList.Add("White Whistle stage 1");
		HierarchyList.Add("White Whistle stage 2");
		HierarchyList.Add("White Whistle stage 3");

		AbnormalList.Empty();
		AbnormalList.Add("Arm injury");
		AbnormalList.Add("Leg injury");
		AbnormalList.Add("blue poison");
		AbnormalList.Add("red poison");
		AbnormalList.Add("Tama poison");
		AbnormalList.Add("paralyze");

		BulletList.Empty();
		BulletList.Add("---");
		BulletList.Add("3101 Regular Bullet");
		BulletList.Add("3102 Incendiary Bullet");
		BulletList.Add("3103 Explosive Bullet");
		BulletList.Add("3104 Electric Bullet");
		BulletList.Add("3105 Flash Bullet");
		BulletList.Add("3106 Bone Bullet");

		ArrowList.Empty();
		ArrowList.Add("---");
		ArrowList.Add("3201 Normal arrow");
		ArrowList.Add("3202 Red Poison Arrow");
		ArrowList.Add("3203 Blue Poison Arrow");
		ArrowList.Add("3204 Paralysis Arrow");
		ArrowList.Add("3205 Powerful Arrow");
		ArrowList.Add("3206 Explosive Arrow");

		auto& Attribute = GI.PlayerAttribute;
		auto  Player = GetPlayer();
		bIsAbyss = IsMapOfAbyss(GI.PlayMapNo);

		// page(tab)Name
		PageName = "Action";

		auto& DebugFlag = UMIASingletonObject::GetInstance().DebugFlag;

		// --- Build date and time
		{
			TArray<FString> Tmp;
			Tmp.Add(UMIASingletonObject::GetInstance().GetGameBuildDate());

			AddItemLabel("ROM");
			AddItemString(
				"Build Date", 0, Tmp, true
			).Selectable(false);
		}
		AddItemSpacer();

		// --- Player
		AddItemLabel("Player");

		AddItemButton("Cheat Move");
		AddItemString("Expected level", 0, HierarchyList);
		if(!bIsAbyss || Player == nullptr)
		{
			AddItemInt("HP"		 , 0).Selectable(false).SetColor(EDebugMenuColor::GRAY);
			AddItemInt("hunger"	 , 0).Selectable(false).SetColor(EDebugMenuColor::GRAY);
			AddItemInt("stamina", 0).Selectable(false).SetColor(EDebugMenuColor::GRAY);
		}
		else
		{
			AddItemInt("HP"		 , ULibDebug::GetPlayerHp(), 1, Player.StatusManager.GetMaxLife());
			AddItemInt("hunger"	 , ULibDebug::GetPlayerSubGauge(ECharaStatusKind::CSK_Satiety), 0, 100);
			AddItemInt("stamina", ULibDebug::GetPlayerSubGauge(ECharaStatusKind::CSK_Stamina), 0, 100);
		}
		AddItemBool  ("Ignore status calculation", DebugFlag.bSkipCalculate );
		AddItemInt   ("Cave Raider level"	  , ULibDebug::GetPlayerExplorerLevel(bIsAbyss), 1, 99);
		AddItemInt   ("Money"			  , GI.Money , 0, 9999999);
		AddItemBool  ("Received damage 1"	  , DebugFlag.bRecvDamage1);
		AddItemBool  ("Dealt damage 1"	  , DebugFlag.bSendDamage1);
		AddItemBool  ("One-hit kill"    	  , DebugFlag.bSendDamageFull);
		AddItemString("Abnormal state"		  , 0, AbnormalList);
		AddItemSpacer();

		AddItemLabel("Obtain and unlock");
		AddItemButton("Obtain all items");
		AddItemButton("Obtain event items");
		AddItemButton("Open all cave raiding notes");
		AddItemSpacer();

		// --- Enemy
		AddItemLabel("Enemy");
		AddItemInt ("Stay time(Sec)", GI.SpawnManager.MapStayTime, 0, 999);
		AddItemBool("Spawn prohibited" , DebugFlag.bDontSpawn);
		AddItemBool("AIstop"	   , DebugFlag.bPauseEnemyAI);
		AddItemSpacer();

		// --- pickax
		AddItemLabel("pickax");
		AddItemButton("4397 pickax(lightweight)")	  .UID = 4397;
		AddItemButton("4399 Blue Whistle pickaxe(lightweight)").UID = 4399;
		AddItemButton("4400 Moon Whistle pickaxe")	  .UID = 4400;
		AddItemButton("4401 Black Whistle Pickax")	  .UID = 4401;
		AddItemButton("4402 White Whistle pickaxe")	  .UID = 4402;
		AddItemSpacer();

		// --- Machete
		AddItemLabel("Machete");
		AddItemButton("4403 Machete")		.UID = 4403;
		AddItemButton("4404 Machete(Small)")	.UID = 4404;
		AddItemButton("4405 Machete(Long)")	.UID = 4405;
		AddItemButton("4406 Machete(lightweight)").UID = 4406;
		AddItemButton("4407 Machete(Wide)").UID = 4407;
		AddItemButton("4408 Machete(Saw blade)").UID = 4408;
		AddItemButton("4409 Machete(XL)").UID = 4409;
		AddItemSpacer();

		// --- Gun
		AddItemLabel("Gun");
		AddItemButton("4382 Blazing Sun")	.UID = 4382;
		AddItemButton("4383 Blazing Sun EX").UID = 4383;
		AddItemButton("4384 Raging Heavens")	.UID = 4384;
		AddItemString("Bullet", DebugFlag.BulletItemId == 0 ? 0 : DebugFlag.BulletItemId - 3100, BulletList);
		AddItemSpacer();

		// --- Bow
		AddItemLabel("Bow");
		AddItemButton("4389 Blue Sky")  .UID = 4389;
		AddItemButton("4390 Blue Sky EX").UID = 4390;
		AddItemButton("4391 Scream")  .UID = 4391;
		AddItemString("arrow", DebugFlag.ArrowItemId == 0 ? 0 : DebugFlag.ArrowItemId - 3200, ArrowList);

		// --- time
		AddItemLabel("Abyss Time");
		AddItemAbyssTime();
		AddItemSpacer();

		// --- sound
		AddItemLabel("sound");
		BgmNo	  = GI.PlayBgmNo;
		BgmVolume = 100 * GI.PlayBgmVolume;
		VoicePlayActor = GetVoicePlayActor();
		AddItemInt("Bgm No", BgmNo, -1,  43);
		AddItemInt("Bgm Volume", BgmVolume,  1, 100);
		AddItemButton("Bgm Stop");
		AddItemInt("Jingle No", JingleNo, 100, 111);
		AddItemInt("Play Voice", 1, 1, 30000);
		AddItemSpacer();

		// --- Quest
		AddItemLabel("Quest");
		AddItemButton("Unlock all quests");
		AddItemInt("Guild subjugation quests remaining", 1, 1, 10);
		AddItemSpacer();

		// -- Tutorial
		AddItemLabel("Tutorial");
		AddItemButton("All tutorials unread");
		AddItemButton("All tutorials read");
		AddItemSpacer();

		// --- Item
		AddItemLabel("Item");
		AddItemButton("4371 Mail Balloon")  .UID = 4371;
	}

	/** Close debug menu */
	void MenuClose() override
	{
		GameInst().SetAbyssTime(TimeHour, TimeMinute);
		GameInst().bResetWeather = true;
	}

	/** boolValue update callback */
	void OnUpdateBoolValue(const FString ItemName, const bool Value) override
	{
		auto& DebugFlag = UMIASingletonObject::GetInstance().DebugFlag;
		auto  Player = GetPlayer();

		// --- Player
			 if(ItemName == "Ignore status calculation") DebugFlag.bSkipCalculate  = Value;
		else if(ItemName == "Received damage 1"      ) DebugFlag.bRecvDamage1    = Value;
		else if(ItemName == "Dealt damage 1"      ) DebugFlag.bSendDamage1    = Value;
		else if(ItemName == "One-hit kill"          ) DebugFlag.bSendDamageFull = Value;
		// --- Enemy
		else if(ItemName == "Spawn prohibited"		  ) DebugFlag.bDontSpawn	= Value;
		else if(ItemName == "AIstop"			  ) DebugFlag.bPauseEnemyAI	= Value;
	}

	/** intValue update callback */
	void OnUpdateIntValue(const FString ItemName, const int Value) override
	{
		auto GI = GameInst();
		auto& DebugFlag = UMIASingletonObject::GetInstance().DebugFlag;

		// --- Player
			 if(ItemName == "HP"		  ) ULibDebug::SetPlayerHp(Value);
		else if(ItemName == "hunger"		  ) ULibDebug::SetPlayerSubGauge(ECharaStatusKind::CSK_Satiety  , Value);
		else if(ItemName == "stamina"	  ) ULibDebug::SetPlayerSubGauge(ECharaStatusKind::CSK_Stamina  , Value);
		else if(ItemName == "Cave Raider level")
		{
			ULibDebug::SetPlayerExplorerLevel(Value, bIsAbyss);
			if(bIsAbyss) SetItemValue("HP", ULibDebug::GetPlayerHp());
			Redraw();
		}
		else if(ItemName == "Money"	  ) GI.Money = Value;

		// --- Enemy
		else if(ItemName == "Stay time(Sec)") GI.SpawnManager.MapStayTime = Value;

		// --- Bullet
		else if(ItemName == "Bullet") 
		{
			DebugFlag.BulletItemId = Value == 0 ? 0 : Value + 3100;
		}
		// --- arrow
		else if(ItemName == "arrow") 
		{
			DebugFlag.ArrowItemId = Value == 0 ? 0 : Value + 3200;
		}
		// --- sound
		else if(ItemName == "Bgm No"    ) BgmNo		= Value;
		else if(ItemName == "Bgm Volume") BgmVolume	= Value;
		else if(ItemName == "Jingle No" ) JingleNo	= Value;
	}

	/** Item was pressed */
	void OnPressItem(UAsDebugMenuBase Parent) override
	{
		auto GI = GameInst();
		auto& Item = GetCurrentItem();

		if(Item.ItemName == "Cheat Move")
		{
			if(GetPlayer() != nullptr && IsMapOfAbyss(GI.PlayMapNo))
			{
				Parent.BeginCheat();
			}
		}
		else if(Item.ItemName == "Expected level")
		{
			// Reset debug values
			int ExplorerLevel = 1;
			// All skills not acquired
			for(int i = 1 ; i <= 100 ; ++ i) RemoveSkill(i);

			// Assumes 1st Layer play
			{
				ExplorerLevel = 6;
				ReleaseSkill(11); // Craft, Item, 1-Star Items
				ReleaseSkill(29); // Craft, Box, Storage up 1
				ReleaseSkill(38); // cave raiding    , Wall climbing  , Lunge
				ReleaseSkill(42); // cave raiding    , Rope  , Rope jump
				ReleaseSkill(46); // cave raiding    , Carry    , Backpack Up C
				ReleaseSkill(58); // cave raiding    , Resist    , Hunger resistance
				ReleaseSkill(69); // Battle    , pickax, attack count+1
				ReleaseSkill(76); // Battle    , Machete    , attack count+2
				ReleaseSkill(93); // Battle    , dodge    , Emergency dodge
			}
			// Assumes 2nd Layer play
			if(Item.NowVal >= 3)
			{
				ExplorerLevel = 13;
				ReleaseSkill( 1); // Craft, cooking    , Stewed dishes
				ReleaseSkill( 2); // Craft, cooking    , Steamed cooking
				ReleaseSkill(12); // Craft, Item, 2-Star Items
				ReleaseSkill(19); // Craft, arrow      , Red poison arrow craft
				ReleaseSkill(20); // Craft, arrow      , Blue poison arrow craft
				ReleaseSkill(24); // Craft, Bullet      , Craft flash bullet
				ReleaseSkill(25); // Craft, Bullet      , Craft bone bullet
				ReleaseSkill(30); // Craft, Box, Storage up 2
				ReleaseSkill(31); // Craft, Box, Storage up 3
				ReleaseSkill(39); // cave raiding    , Wall climbing  , Can eat and drink while wall climbing
				ReleaseSkill(43); // cave raiding    , Rope  , Can eat and drink while moving on rope
				ReleaseSkill(47); // cave raiding    , Carry    , Carry capacity up C+
				ReleaseSkill(48); // cave raiding    , Carry    , Backpack Up B
				ReleaseSkill(55); // cave raiding    , Move    , Dash speed up
				ReleaseSkill(59); // cave raiding    , Resist    , Red poison resistance
				ReleaseSkill(60); // cave raiding    , Resist    , Blue poison resistance
				ReleaseSkill(65); // cave raiding    , gathering    , Additional obtain (gathering)
				ReleaseSkill(66); // cave raiding    , gathering    , Additional obtain (mining)
				ReleaseSkill(67); // cave raiding    , gathering    , Additional obtain (dismantling)
				ReleaseSkill(68); // cave raiding    , gathering    , Fishing skill up
				ReleaseSkill(70); // Battle    , pickax, attack count+1
				ReleaseSkill(71); // Battle    , pickax, attack count+1
				ReleaseSkill(77); // Battle    , Machete    , attack count+2
				ReleaseSkill(78); // Battle    , Machete    , attack count+2
				ReleaseSkill(83); // Battle    , Bow      , Stance movement +
				ReleaseSkill(88); // Battle    , Gun      , Stance movement +
				ReleaseSkill(94); // Battle    , dodge    , Distance up
			}
			// Assumes 3rd-4th Layer play
			if(Item.NowVal >= 6)
			{
				ExplorerLevel = 27;
				ReleaseSkill( 3); // Craft, cooking    , Fried dishes
				ReleaseSkill( 4); // Craft, cooking    , Pot dishes
				ReleaseSkill( 5); // Craft, cooking    , Smoked dishes
				ReleaseSkill( 6); // Craft, cooking    , Roasted dishes +
				ReleaseSkill(13); // Craft, Item, 3-Star Items
				ReleaseSkill(14); // Craft, Item, Beginner Relic synthesis
				ReleaseSkill(21); // Craft, arrow      , Craft paralysis arrow
				ReleaseSkill(22); // Craft, arrow      , Craft Power Arrow
				ReleaseSkill(26); // Craft, Bullet      , Craft electric bullet
				ReleaseSkill(27); // Craft, Bullet      , Craft incendiary bullet
				ReleaseSkill(32); // Craft, Box, Storage up 4
				ReleaseSkill(33); // Craft, Box, Storage up 5
				ReleaseSkill(40); // cave raiding    , Wall climbing  , Speed up
				ReleaseSkill(41); // cave raiding    , Wall climbing  , Reduce stamina decrease
				ReleaseSkill(44); // cave raiding    , Rope  , Speed up
				ReleaseSkill(45); // cave raiding    , Rope  , Reduce stamina decrease
				ReleaseSkill(49); // cave raiding    , Carry    , Carry capacity up B+
				ReleaseSkill(50); // cave raiding    , Carry    , Backpack Up A
				ReleaseSkill(51); // cave raiding    , Carry    , Carry capacity up A+
				ReleaseSkill(56); // cave raiding    , Move    , Reduce dash stamina decrease
				ReleaseSkill(57); // cave raiding    , Move    , Crouch Move Up
				ReleaseSkill(61); // cave raiding    , Resist    , Tama poison resistance
				ReleaseSkill(64); // cave raiding    , Resist    , Heal speed up
				ReleaseSkill(72); // Battle    , pickax, Charged attack
				ReleaseSkill(73); // Battle    , pickax, Reduce stamina decrease
				ReleaseSkill(79); // Battle    , Machete    , Charged attack
				ReleaseSkill(80); // Battle    , Machete    , Reduce stamina decrease
				ReleaseSkill(84); // Battle    , Bow      , Range up
				ReleaseSkill(85); // Battle    , Bow      , Reload speed up
				ReleaseSkill(89); // Battle    , Gun      , Aim speed up
				ReleaseSkill(95); // Battle    , dodge    , Reduce stamina decrease
			}
			// Assumes 5th Layer play
			if(Item.NowVal >= 9)
			{
				ExplorerLevel = 27;
				ReleaseSkill(28); // Craft, Bullet      , Craft explosive bullet
				ReleaseSkill(34); // Craft, Box, Storage up 6
				ReleaseSkill(35); // Craft, Box, Storage Up 7
				ReleaseSkill(36); // Craft, Box, Storage Up 8
				ReleaseSkill(37); // Craft, Box, Storage Up 9
				ReleaseSkill(52); // cave raiding    , Carry    , Backpack Up S
				ReleaseSkill(53); // cave raiding    , Carry    , Carry capacity up S+
				ReleaseSkill(54); // cave raiding    , Carry    , Irredeemably able to carry
				ReleaseSkill(62); // cave raiding    , Resist    , Injury resistance (hand)
				ReleaseSkill(63); // cave raiding    , Resist    , Injury resistance (foot)
				ReleaseSkill(74); // Battle    , pickax, Reduced durability consumption
				ReleaseSkill(75); // Battle    , pickax, Critical damage up
				ReleaseSkill(81); // Battle    , Machete    , Reduced durability consumption
				ReleaseSkill(82); // Battle    , Machete    , Critical damage up
				ReleaseSkill(86); // Battle    , Bow      , Reduced durability consumption
				ReleaseSkill(87); // Battle    , Bow      , Critical damage up
				ReleaseSkill(91); // Battle    , Gun      , Reduced durability consumption
				ReleaseSkill(92); // Battle    , Gun      , Critical damage up
				ReleaseSkill(96); // Battle    , dodge    , Dodge cancel (pickaxe)
				ReleaseSkill(97); // Battle    , dodge    , Dodge cancel (machete)
				ReleaseSkill(98); // Battle    , dodge    , Dodge cancel(bow)
				ReleaseSkill(99); // Battle    , dodge    , Dodge cancel (gun)
			}

			ULibDebug::SetExplorationPreset(Item.NowVal, bIsAbyss);

			// Cave Raider level
			SetItemValue("Cave Raider level", ULibDebug::GetPlayerExplorerLevel(bIsAbyss));
			// HP
			if(bIsAbyss) SetItemValue("HP", ULibDebug::GetPlayerHp());

			Redraw();

			// Update skill page
			auto SkillPage = Cast<UAsDebugMenu>(Parent).Pages[1];
			for(auto& it : SkillPage.Items)
			{
				if(it.UID >= 1 && it.UID <= 100 && it.UID != 90)
				{
					it.NowVal = ULibDebug::IsReleasedPlayerSkill(it.UID, bIsAbyss) ? 1 : 0;
				}
			}
			SkillPage.Redraw();
		}
		else if(Item.ItemName == "Abnormal state")
		{
			auto  Player = GetPlayer();
			Player.DetrimentalEffectManager.SetAbnormalState(
				Item.NowVal == 0 ? EAbnormalState::AS_ArmInjury  : // Arm injury
				Item.NowVal == 1 ? EAbnormalState::AS_LegInjury  : // Leg injury
				Item.NowVal == 2 ? EAbnormalState::AS_BluePoison : // blue poison
				Item.NowVal == 3 ? EAbnormalState::AS_RedPoison  : // red poison
				Item.NowVal == 4 ? EAbnormalState::AS_TamaPoison : // Tama poison
								   EAbnormalState::AS_Numbness     // paralyze
			);
		}
		else if(Item.ItemName == "Obtain all items")
		{
			ULibDebug::AddAllItemsToBox();
		}
		else if(Item.ItemName == "Obtain event items")
		{
			for(int i = 4900 ; i <= 4916 ; ++ i)
			{
				MIAStatus::PlayerAddItem(i, 1, bIsAbyss);
			}
		}
		else if(Item.ItemName == "Open all cave raiding notes")
		{
			GI.GetFlagManager().ReleasedAllPictureBook();
		}
		// Held weapon
		else if(bIsAbyss && Item.UID >= 4300 && Item.UID <= 4499)
		{
			System::ExecuteConsoleCommand(FString::Printf(
				"DebugChangeHoldingItem %d", Item.UID
			));
		}
		// sound
		else if(Item.ItemName == "Bgm No" || Item.ItemName == "Bgm Volume")
		{
			ULibSound::PlayBgm(BgmNo, BgmVolume / 100.f);
		}
		else if(Item.ItemName == "Bgm Stop")
		{
			ULibSound::StopBgm();

			BgmNo	  = GI.PlayBgmNo;
			BgmVolume = 100 * GI.PlayBgmVolume;
			SetItemValue("Bgm No"	 , BgmNo);
			SetItemValue("Bgm Volume", BgmVolume);
		}
		else if(Item.ItemName == "Jingle No")
		{
			ULibSound::PlayBgm(JingleNo, BgmVolume / 100.f);
		}
		else if(Item.ItemName == "Play Voice" && VoicePlayActor != nullptr)
		{
			VoicePlayActor.Play(Item.NowVal);
		}
		// Quest
		else if(Item.ItemName == "Unlock all quests")
		{
			auto List = MIADatabase::GetQuestList();
			for(auto id : List) { GI.AddQuest(id); }
		}
		else if(Item.ItemName == "Guild subjugation quests remaining")
		{
			for(int i = 150 ; i <= 410 ; ++ i)
			{
				const auto Info = MIADatabase::GetMIAQuestInfo(i);
				if(Info.Id == 0 || !GI.HasOrderQuest(i)) continue;

				// Survey
				if(Info.Category == EQuestCategory::QC_Survey)
				{
					GI.SetOrderQuestWork(i, 0, FMath::Max(0, Info.SurveyCount - Item.NowVal));
				}
				else if(false
					// subjugation
					|| Info.Category == EQuestCategory::QC_Subjugation
					// Pickax subjugation
					|| Info.Category == EQuestCategory::QC_SubjugationPickel
					// Machete subjugation
					|| Info.Category == EQuestCategory::QC_SubjugationMachete
					// Gun subjugation
					|| Info.Category == EQuestCategory::QC_SubjugationGun
					// Bow subjugation
					|| Info.Category == EQuestCategory::QC_SubjugationBow
				) {
					for(int j = 0 ; j < Info.TargetEnemies.Num() ; ++ j)
					{
						GI.SetOrderQuestWork(i, j, FMath::Max(0, Info.TargetEnemies[j].Num - Item.NowVal));
					}
				}
			}
		}
		// Tutorial
		else if(Item.ItemName == "All tutorials unread")
		{
			for(int i = 0 ; i < GI.MergedTutorialFlags.Num() ; ++i)
			{
				GI.MergedTutorialFlags[i] = 0;
			}
		}
		else if(Item.ItemName == "All tutorials read")
		{
			auto List = MIADatabase::GetTutorialList();
			for( const int ID : List) { GI.SetTutorialFlag(ID); }
		}
	}

	/** AbyssTimeAdd to list */
	private void AddItemAbyssTime()
	{
		TArray<FString> Tmp;

		int Time = GetAbyssTime();
		TimeHour   = Time / 100;
		TimeMinute = Time % 100;

		Tmp.Add(FString::Printf("%02d:%02d", TimeHour, TimeMinute));
		AddItemString("Current time", 0, Tmp, true).Selectable(false);
	}

	/**
	 * Voice playbackActorget
	 *
	 * @return  Voice playbackActor
	 */
	private AMIAVoicePlayActor GetVoicePlayActor()
	{
		TArray<AActor> Actors;
		Gameplay::GetAllActorsOfClass(
			AMIAVoicePlayActor::StaticClass(), Actors
		);
		return (Actors.Num() > 0
			? Cast<AMIAVoicePlayActor>(Actors[0])
			: nullptr
		);
	}

	/** Get skill */
	private void ReleaseSkill(int Id)
	{
		ULibDebug::SetPlayerSkillFlag(Id, true, bIsAbyss);
	}

	/** Delete skill */
	private void RemoveSkill(int Id)
	{
		ULibDebug::SetPlayerSkillFlag(Id, false, bIsAbyss);
	}

}; // class DebugMenuPageAction : UDebugMenuPage
