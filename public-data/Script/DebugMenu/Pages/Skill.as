//*****************************************************************************
//	 Skill
//*****************************************************************************
import DebugMenu.AdDebugMenuClass;

class DebugMenuPageSkill : UDebugMenuPage
{
	/** is Abyss */
	bool bIsAbyss;

	/** Constructor */
	DebugMenuPageSkill()
	{
		auto GI = GameInst();
		if(GI == nullptr) return;

		// Skill unlock state
		TArray<FString> SkillOpenTable;
		SkillOpenTable.Add("OFF");
		SkillOpenTable.Add("ON");

		bIsAbyss = IsMapOfAbyss(GI.PlayMapNo);

		// page(tab)Name
		PageName = "Skill";

		AddItemLabel("Skill");
		AddItemButton("Learn all");
		AddItemButton("All unlearned");
		AddItemSpacer();

		for(int i = 1 ; i <= 100 ; ++ i)
		{
			if(i ==  90) continue;

			auto Info = MIADatabase::GetMIASkillInfo(i);
				 if(i ==  1) AddItemLabel("Craft");
			else if(i == 38) { AddItemSpacer(); AddItemLabel("cave raiding"); }
			else if(i == 69) { AddItemSpacer(); AddItemLabel("Battle"); }

			AddItemBool(
				FString::Printf("%02d: %s", i, Info.Name.ToString()),
				IsReleaseSkill(i)
			).SetUserValue(i).UID = i;

			// 1:Red Whistle, 2:Blue Whistle, 3:Moon Whistle, 4:Black Whistle, 5:White Whistle
			auto Item = Items[Items.Num() - 1];
			switch(Info.NeedWhistle)
			{
				case EWhistleRank::WR_Red  : Item.Color = EDebugMenuColor::RED   ; break;
				case EWhistleRank::WR_Blue : Item.Color = EDebugMenuColor::BLUE  ; break;
				case EWhistleRank::WR_Moon : Item.Color = EDebugMenuColor::YELLOW; break;
				case EWhistleRank::WR_Black: Item.Color = EDebugMenuColor::GRAY  ; break;
				case EWhistleRank::WR_White: Item.Color = EDebugMenuColor::WHITE ; break;
			}
		}
	}

	/** Close debug menu */
	void MenuClose() override
	{
		if(bIsAbyss && GetPlayer() != nullptr) GetPlayer().StatusManager.UpdateAcquiredSkill();
	}

	/** boolValue update callback */
	void OnUpdateBoolValue(const FString ItemName, const bool Value) override
	{
		auto Item = GetCurrentItem();
		if(Value) ReleaseSkill(Item.UID);
		else	  RemoveSkill(Item.UID);
	}

	/** Item was pressed */
	void OnPressItem(UAsDebugMenuBase Parent) override
	{
		auto& Item = GetCurrentItem();

		if(Item.ItemName == "Learn all")
		{
			for(auto& it : Items)
			{
				if(it.UID >= 1 && it.UID <= 100 && it.UID != 90) it.NowVal = 1;
			}
			for(int i = 1 ; i <= 100 ; ++ i) ReleaseSkill(i);
			RemoveSkill(90);
			Redraw();
		}
		else if(Item.ItemName == "All unlearned")
		{
			for(auto& it : Items)
			{
				if(it.UID >= 1 && it.UID <= 100) it.NowVal = 0;
			}
			for(int i = 1 ; i <= 100 ; ++ i) RemoveSkill(i);
			Redraw();
		}
	}

	/** Whether the skill is acquired */
	private bool IsReleaseSkill(int Id)
	{
		return ULibDebug::IsReleasedPlayerSkill(Id, bIsAbyss);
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

}; // class DebugMenuPageSkill : UDebugMenuPage
