//*****************************************************************************
//	Debug menu
//*****************************************************************************
import DebugMenu.AdDebugMenuClass;
//*****************************************************************************
//	Debug menu class
//*****************************************************************************
class UAsDebugMenu : UAsDebugMenuBase
{
	//*************************************************************************
	//	variable
	//*************************************************************************
	private UPauseUserWidget RootWiget;

	/** Page list */
	TArray<UDebugMenuPage> Pages;

	/** Selected page */
	int PageIndex = 0;

	//*************************************************************************
	//	function
	//*************************************************************************
	/** Constructor */
	UFUNCTION(BlueprintOverride)
	void Construct()
	{
	}

	/**
	 * initialization
	 *
	 * @param InRootWiget  Parent widget
	 */
	UFUNCTION()
	void Initialize(UPauseUserWidget InRootWiget)
	{
		RootWiget = InRootWiget;

		// Remove unnecessary messages
		System::ExecuteConsoleCommand("DisableAllScreenMessages");

		for(int i = 0 ; i < Pages.Num() ; ++ i)
		{
			Pages[i].Initialize(this, i).SetFocus(i == PageIndex);
		}
		ChangePage(PageIndex);

		AddToViewport();
		Gameplay::SetGamePaused(true);
		if(RootWiget != nullptr) RootWiget.WidgetPadEnabled(false);
	}


	/** Close debug menu */
	void MenuClose() override
	{
		for(auto& Page : Pages) { Page.MenuClose(); }

		OnExecEvent(n"OnMenuClose", this);
	}

	/** Close debug menu(async) */
	void OnMenuClose()
	{
		RemoveFromParent();
		Gameplay::SetGamePaused(false);
		if(RootWiget != nullptr) RootWiget.WidgetPadEnabled(true);

		if(GetPlayer() != nullptr) GetPlayer().OnClosedDebugMenu();
	}

	/** Tick */
	UFUNCTION(BlueprintOverride)
	void Tick(FGeometry MyGeometry, float DeltaTime) override
	{
		Super::Tick(MyGeometry, DeltaTime);

		if(bCheatFlying) return;

		auto PC = Cast<AMIAPlayerController>(Gameplay::GetPlayerController(0));

		auto& Page = Pages[PageIndex];
		int Step = PC.IsButtonEnabled(EKeyStateAssign::PAD_RL) && PC.IsButtonEnabled(EKeyStateAssign::PAD_RU) ? 1000 :
				   PC.IsButtonEnabled(EKeyStateAssign::PAD_RU) ? 100 :
				   PC.IsButtonEnabled(EKeyStateAssign::PAD_RL) ?  10 : 1;

		// Cancel
		if(PC.IsButtonPressed(EKeyStateAssign::PAD_CANCEL))
		{
			MenuClose();
		}
		// Confirm
		else if(PC.IsButtonPressed(EKeyStateAssign::PAD_OK))
		{
			Page.OnPressItem(this);
		}
		// ↑
		else if(PC.IsButtonRepeated(EKeyStateAssign::PAD_LU) && Page.IsSelectable())
		{
			Page.Items[Page.ItemIndex].SetFocus(false);
			while(true)
			{
				if(Page.ItemIndex == 0) Page.ItemIndex = Page.Items.Num();
				-- Page.ItemIndex;
				if(Page.Items[Page.ItemIndex].IsSelectable()) break;
			}
			Page.Items[Page.ItemIndex].SetFocus(true);
		}
		// ↓
		else if(PC.IsButtonRepeated(EKeyStateAssign::PAD_LD) && Page.IsSelectable())
		{
			Page.Items[Page.ItemIndex].SetFocus(false);
			while(true)
			{
				++ Page.ItemIndex;
				if(Page.ItemIndex == Page.Items.Num()) Page.ItemIndex = 0;
				if(Page.Items[Page.ItemIndex].IsSelectable()) break;
			}
			Page.Items[Page.ItemIndex].SetFocus(true);
		}
		// ←
		else if(PC.IsButtonRepeated(EKeyStateAssign::PAD_LL) && !Page.IsValueReadOnly())
		{
			auto &Item = Page.GetCurrentItem();

			Item.NowVal -= Item.ValStep * Step;
			if(Item.NowVal < Item.MinVal) Item.NowVal = Item.MaxVal;

			Page.OnUpdateValue();
		}
		// →
		else if(PC.IsButtonRepeated(EKeyStateAssign::PAD_LR) && !Page.IsValueReadOnly())
		{
			auto &Item = Page.GetCurrentItem();

			Item.NowVal += Item.ValStep * Step;
			if(Item.NowVal > Item.MaxVal) Item.NowVal = Item.MinVal;

			Page.OnUpdateValue();
		}
		// L1
		else if(Pages.Num() > 1 && PC.IsButtonPressed(EKeyStateAssign::PAD_L1))
		{
			Page.SetFocus(false);
			if(PageIndex == 0) PageIndex = Pages.Num();
			-- PageIndex;
			Pages[PageIndex].SetFocus(true);
			ChangePage(PageIndex);
		}
		// R1
		else if(Pages.Num() > 1 && PC.IsButtonPressed(EKeyStateAssign::PAD_R1))
		{
			Page.SetFocus(false);
			++ PageIndex;
			if(PageIndex == Pages.Num()) PageIndex = 0;
			Pages[PageIndex].SetFocus(true);
			ChangePage(PageIndex);
		}
		// To previous item
		else if(PC.IsButtonPressed(EKeyStateAssign::PAD_L2) && Page.IsSelectable())
		{
			int NextIndex = Page.GetItemForPrevLabel();
			if(NextIndex != -1)
			{
				Page.Items[Page.ItemIndex].SetFocus(false);
				Page.ItemIndex = NextIndex;
				Page.Items[Page.ItemIndex].SetFocus(true);
			}
		}
		// To the next item
		else if(PC.IsButtonPressed(EKeyStateAssign::PAD_R2) && Page.IsSelectable())
		{
			int NextIndex = Page.GetItemForNextLabel();
			if(NextIndex != -1)
			{
				Page.Items[Page.ItemIndex].SetFocus(false);
				Page.ItemIndex = NextIndex;
				Page.Items[Page.ItemIndex].SetFocus(true);
			}
		}
	}

	/** Value update callback */
	void OnUpdateValue(const FString ItemName, const int Value) {}

}; // class UAsDebugMenu : UAsDebugMenuBase
