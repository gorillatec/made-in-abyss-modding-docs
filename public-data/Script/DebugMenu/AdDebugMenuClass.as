//*****************************************************************************
//	Class for the debug menu
//*****************************************************************************
import Core.Utils;
import Core.Fiber;
import Core.ASEventUtils;
/******************************************************************************
*	Item type
******************************************************************************/
enum EDebugMenuItemKind
{
	SPACER,
	LABEL,
	BUTTON,
	BOOL,
	INT,
	FLOAT,
	STRING,
};

/******************************************************************************
*	Item type
******************************************************************************/
enum EDebugMenuColor
{
	WHITE,
	RED,
	BLUE,
	YELLOW,
	GRAY,
};

/******************************************************************************
*	Page structure class
******************************************************************************/
class UDebugMenuPage : UObject
{
	/** Page name */
	FString PageName;

	/** index */
	int Index;

	/** Tab widget */
	UAsDebugMenuTab TabWidget;

	/** Page widget */
	UAsDebugMenuPage PageWidget;

	/** Item list */
	TArray<UDebugMenuItem> Items;

	/** Selected item */
	int ItemIndex = 0;

	/** Whether there are selectable elements */
	private bool bSelectable = false;

	/**
	 * Constructor
	 *
	 * @param InPageName  Page name
	 */
	UDebugMenuPage(const FString& InPageName)
	{
		PageName = InPageName;
	}

	/**
	 * Create spacer
	 */
	UDebugMenuItem AddItemSpacer()
	{
		Items.Add(UDebugMenuItem("", EDebugMenuItemKind::SPACER));
		return Items[Items.Num() - 1];
	}

	/**
	 * Create label item
	 *
	 * @param ItemName  item name
	*/
	UDebugMenuItem AddItemLabel(const FString& ItemName)
	{
		Items.Add(UDebugMenuItem(ItemName, EDebugMenuItemKind::LABEL));
		return Items[Items.Num() - 1];
	}

	/**
	 * Create button item
	 *
	 * @param ItemName  item name
	*/
	UDebugMenuItem AddItemButton(const FString& ItemName)
	{
		Items.Add(UDebugMenuItem(ItemName, EDebugMenuItemKind::BUTTON));
		return Items[Items.Num() - 1];
	}


	/**
	 * boolcreate item
	 *
	 * @param ItemName   item name
	 * @param NowVal     Current value
	 * @param bReadOnly  trueIf so, changes forbidden
	*/
	UDebugMenuItem AddItemBool(
		const FString& ItemName, const bool NowVal, const bool bReadOnly = false
	) {
		Items.Add(UDebugMenuItem(
			ItemName, EDebugMenuItemKind::BOOL,
			NowVal ? 1 : 0, 0, bReadOnly ? 0 : 1
		));
		return Items[Items.Num() - 1];
	}

	/**
	 * intcreate item
	 *
	 * @param ItemName  item name
	 * @param NowVal    Current value
	 * @param MinVal    Minimum value
	 * @param MaxVal    Maximum value
	 * @param ValStep   increment
	*/
	UDebugMenuItem AddItemInt(
		const FString& ItemName,
		const int NowVal,
		const int MinVal  = 0,
		const int MaxVal  = 0,
		const int ValStep = 1
	) {
		Items.Add(UDebugMenuItem(
			ItemName, EDebugMenuItemKind::INT,
			NowVal, MinVal, MaxVal, ValStep
		));
		return Items[Items.Num() - 1];
	}

	/**
	 * stringcreate item
	 *
	 * @param ItemName       item name
	 * @param NowVal         Current value
	 * @param InStringTable  String table
	 * @param bReadOnly      trueIf so, changes forbidden
	*/
	UDebugMenuItem AddItemString(
		const FString& ItemName,
		const int NowVal,
		const TArray<FString> InStringTable,
		const bool bReadOnly = false
	) {
		Items.Add(UDebugMenuItem(
			ItemName, EDebugMenuItemKind::STRING,
			NowVal, 0, bReadOnly ? 0 : InStringTable.Num() - 1, 1
		));

		Items[Items.Num() - 1].StringTable = InStringTable;

		return Items[Items.Num() - 1];
	}

	/**
	 * initialization
	 *
	 * @param Parent   Parent widget
	 * @param InIndex  index
	 */
	UDebugMenuPage Initialize(UAsDebugMenuBase Parent, const int InIndex)
	{
		Index = InIndex;

		// Tab widget
		TabWidget = Parent.CreateAsDebugMenuTab();
		TabWidget.SetMargin(0.f, 0.f, 8.f, 0.f);
		TabWidget.SetLabel(PageName);

		// Page widget
		PageWidget = Parent.CreateAsDebugMenuPage();
		for(int i = 0 ; i < Items.Num() ; ++ i)
		{
			Items[i].Initialize(PageWidget, i);
			if(Items[i].IsSelectable() && !IsSelectable())
			{
				ItemIndex = i;
				bSelectable = true;
			}
		}
		if(IsSelectable()) Items[ItemIndex].SetFocus(true);

		return this;
	}

	/** Close debug menu */
	void MenuClose() {}

	/**
	 * Whether there are selectable elements
	 *
	 * @param  trueIf so, there are selectable elements
	 */
	bool IsSelectable() { return bSelectable; }

	/** Whether value change is prohibited */
	bool IsValueReadOnly()
	{
		return !IsSelectable() || Items[ItemIndex].IsReadOnly();
	}

	/**
	 * Focus settings
	 *
	 * @param bIsFocus  trueIf so, focused
	 */
	void SetFocus(const bool bIsFocus)
	{
		TabWidget.SetFocused(bIsFocus);
	}

	/** Get current item */
	UDebugMenuItem& GetCurrentItem()
	{
		return Items[ItemIndex];
	}

	/** Get the selectable item for the previous label */
	int GetItemForPrevLabel()
	{
		// No selectable items
		if(!IsSelectable()) return -1;

		// Find the label
		int NewIndex = -1;
		int Count = 2;
		for(int i = 1 ; i < Items.Num() ; ++ i)
		{
			int Idx = (ItemIndex - i + Items.Num()) % Items.Num();

			if(Items[Idx].IsSelectable()) NewIndex = Idx;
			else if(Items[Idx].Kind == EDebugMenuItemKind::LABEL)
			{
				-- Count;
				if(Count <= 0 && NewIndex != -1) break;
				NewIndex = -1;
			}
		}

		return NewIndex;
	}

	/** Get the selectable item for the next label */
	int GetItemForNextLabel()
	{
		// No selectable items
		if(!IsSelectable()) return -1;

		// Find the label
		int NewIndex = -1;
		for(int i = 1 ; i < Items.Num() ; ++ i)
		{
			int Idx = (ItemIndex + i) % Items.Num();

			if(Items[Idx].Kind == EDebugMenuItemKind::LABEL)
			{
				NewIndex = Idx;
			}
			else if(Items[Idx].IsSelectable() && NewIndex != -1)
			{
				NewIndex = Idx;
				break;
			}
		}

		return NewIndex;
	}

	/**
	 * Set item value
	 *
	 * @param InName   item name
	 * @param InValue  Value
	*/
	void SetItemValue(const FString InName, const int InValue)
	{
		for(auto& Item : Items)
		{
			if(Item.ItemName == InName)
			{
				Item.NowVal = InValue;
				Item.UpdateValue();
				return;
			}
		}
	}

	/**
	 * Item was pressed
	 *
	 * @param Parent  Debug menu class
	 *
	 * @return  trueif true, end the debug menu and
	 */
	void OnPressItem(UAsDebugMenuBase Parent) {}

	/** Value was updated */
	void OnUpdateValue()
	{
		auto Item = GetCurrentItem();

		Item.UpdateValue();
		if(Item.Kind == EDebugMenuItemKind::BOOL)
		{
			OnUpdateBoolValue(Item.ItemName, Item.NowVal == 0 ? false : true);
		}
		else if(false
			|| Item.Kind == EDebugMenuItemKind::INT
			|| Item.Kind == EDebugMenuItemKind::STRING
		)
		{
			OnUpdateIntValue(Item.ItemName, Item.NowVal);
		}
		else if(Item.Kind == EDebugMenuItemKind::FLOAT)
		{
			OnUpdateFloatValue(Item.ItemName, Item.NowVal / 100.f);
		}
	}

	/** Redraw all items */
	void Redraw()
	{
		for(auto& Item : Items) { Item.UpdateValue(); }
	}

	/** boolValue update callback */
	void OnUpdateBoolValue(const FString ItemName, const bool Value) {}

	/** intValue update callback */
	void OnUpdateIntValue(const FString ItemName, const int Value) {}

	/** floatValue update callback */
	void OnUpdateFloatValue(const FString ItemName, const float Value) {}

}; // class UDebugMenuPage : UObject

/******************************************************************************
*	Item struct
******************************************************************************/
class UDebugMenuItem : UObject
{
	/** item name */
	FString ItemName;

	/** index */
	int Index;

	/** uniqueID */
	int UID = 0;

	/** Item type */
	EDebugMenuItemKind Kind;

	/** Item widget */
	UAsDebugMenuItem ItemWidget;

	/** Minimum value */
	int MinVal = 0;

	/** Maximum value */
	int MaxVal = 0;

	/** increment */
	int ValStep = 1;

	/** Current value */
	int NowVal = 0;

	/** String table */
	TArray<FString> StringTable;

	/** color */
	EDebugMenuColor Color = EDebugMenuColor::WHITE;

	/** Whether selectable */
	protected bool bIsSelectable = true;

	/** Identifier */
	protected FString Identifier = "";

	/** User value */
	protected int UserValue = 0;

	/**
	 * Constructor
	 *
	 * @param InItemName  item name
	 * @param InKind      Item type
	 * @param InNowVal    Current value
	 * @param InMinVal    Minimum value
	 * @param InMaxVal    Maximum value
	 * @param InValStep   increment
	 */
	UDebugMenuItem(
		const FString& InItemName,
		EDebugMenuItemKind InKind,
		const int InNowVal  = 0,
		const int InMinVal  = 0,
		const int InMaxVal  = 0,
		const int InValStep = 1
	) {
		ItemName = InItemName;
		Kind     = InKind;
		NowVal   = InNowVal;
		MinVal   = InMinVal;
		MaxVal   = InMaxVal;
		ValStep  = InValStep;

		bIsSelectable = (true
			&& Kind != EDebugMenuItemKind::LABEL
			&& Kind != EDebugMenuItemKind::SPACER
		);
	}

	/**
	 * initialization
	 *
	 * @param Parent   Parent widget
	 * @param InIndex  index
	 */
	UDebugMenuItem Initialize(UAsDebugMenuPage Parent, const int InIndex)
	{
		Index = InIndex;

		// Item widget
		ItemWidget = Parent.AddItem(Index);
		ItemWidget.Initialize(Kind);
		ItemWidget.SetLabel(ItemName);
		ItemWidget.SetColor(Color);
		UpdateValue();

		return this;
	}

	/**
	 * User value settings
	 *
	 * @param Value  User value
	 */
	UDebugMenuItem SetUserValue(const int Value)
	{
		UserValue = Value;
		return this;
	}

	/**
	 * Get user value
	 *
	 * @return  User value
	 */
	int GetUserValue() { return UserValue; }

	/**
	 * Set identifier
	 *
	 * @param Value  Identifier
	 */
	UDebugMenuItem SetIdentifier(const FString Value)
	{
		Identifier = Value;
		return this;
	}

	/**
	 * Get identifier
	 *
	 * @return  Identifier
	 */
	FString GetIdentifier() { return Identifier; }

	/**
	 * Whether selectable
	 *
	 * @return  trueIf so, selectable
	 */
	bool IsSelectable() { return bIsSelectable; }

	/**
	 * Set selectable state
	 *
	 * @param Flag  trueIf so, selectable
	 */
	UDebugMenuItem Selectable(const bool Flag) {
		bIsSelectable = Flag;
		return this;
	}

	/**
	 * Color settings
	 *
	 * @param Color  Preset
	 */
	UDebugMenuItem SetColor(const EDebugMenuColor Color)
	{
		this.Color = Color;
		return this;
	}

	/**
	 * ReadOnlywhether
	 *
	 * @return  truethenReadOnly
	 */
	bool IsReadOnly() { return MinVal == MaxVal; }

	/**
	 * Value update
	 */
	void UpdateValue()
	{
		FString ValueString;

		switch(Kind)
		{
			case EDebugMenuItemKind::BOOL:
			{
				ValueString = NowVal == 0 ? "OFF" : "ON";
				break;
			}
			case EDebugMenuItemKind::INT:
			{
				ValueString = FString::Printf("%d", NowVal);
				break;
			}
			case EDebugMenuItemKind::FLOAT:
			{
				ValueString = FString::Printf("%.2f", NowVal);
				break;
			}
			case EDebugMenuItemKind::STRING:
			{
				ValueString = StringTable[NowVal];
				break;
			}
		}

		ItemWidget.SetValue(ValueString);
	}

	/**
	 * Focus settings
	 *
	 * @param bForcus  trueIf so, focus
	 */
	void SetFocus(const bool bForcus)
	{
		ItemWidget.SetFocused(bForcus);
	}

}; // class UDebugMenuItem : UObject

//*****************************************************************************
//	Debug menu base class
//*****************************************************************************
class UAsDebugMenuBase : UPauseUserWidget
{
	/** Fiber for async processing */
	private UASFibers Fibers;

	/** Map number to transition to */
	protected int MapNo;

	/** Custom event name */
	protected FName SeqName;

	/** During cheat */
	bool bCheatFlying = false;

	/** Pre-execution initialization */
	UFUNCTION(BlueprintOverride)
	void PreConstruct(bool IsDesignTime)
	{
		Fibers = UASFibers::Create();
	}

	/** Close debug menu */
	void MenuClose() {}

	/** Page switch */
	UFUNCTION(BlueprintEvent)
	void ChangePage(const int PageIndex) {}

	/** Create tab widget */
	UFUNCTION(BlueprintEvent)
	UAsDebugMenuTab CreateAsDebugMenuTab() { return nullptr; };

	/** Create the page widget */
	UFUNCTION(BlueprintEvent)
	UAsDebugMenuPage CreateAsDebugMenuPage() { return nullptr; };

	/** Display control */
	UFUNCTION(BlueprintEvent)
	void HideMenu(const bool flag) {};

	/**
	 * Async process call
	 *
	 * @param EventName  event name
	 * @param InParent   Parent of the event to call
	*/
	void OnExecEvent(const FName EventName, UObject InParent = nullptr)
	{
		auto MainFiber = UASFiber::Create(InParent != nullptr ? InParent : this, EventName);
		if(MainFiber != nullptr) Fibers.PushBack(MainFiber);
	}

	/**
	 * map change(async)
	 *
	 * @param MapNo  Map number
	 */
	void MapChange(const int MapNo)
	{
		this.MapNo = MapNo;
		OnExecEvent(n"OnMapChange");
	}

	/** map change(sync) */
	void OnMapChange() {}

	/**
	 * Play sequence(async)
	 *
	 * @param SeqName  Custom event name
	*/
	void PlaySequuence(const FName SeqName)
	{
		this.SeqName = SeqName;
		OnExecEvent(n"OnPlaySequuence");
	}

	/** Play sequence(sync) */
	void OnPlaySequuence() {}

	/** Tick */
	UFUNCTION(BlueprintOverride)
	void Tick(FGeometry MyGeometry, float DeltaTime)
	{
		Fibers.Execute(DeltaTime);
	}

	/** Start cheat */
	void BeginCheat()
	{
		bCheatFlying = true;
	}

	/** End cheat */
	void EndCheat()
	{
		bCheatFlying = false;
	}

}; // class UAsDebugMenuBase : UPauseUserWidget

/******************************************************************************
*	Tab widget class
******************************************************************************/
class UAsDebugMenuTab : UAsDebugMenuWidgetBase
{

}; // class UAsDebugItemTab : UUserWidget

/******************************************************************************
*	Page widget class
******************************************************************************/
class UAsDebugMenuPage : UAsDebugMenuWidgetBase
{
	/** Add item to page */
	UFUNCTION(BlueprintEvent)
	UAsDebugMenuItem AddItem(const int Index) { return nullptr; }

}; // class UAsDebugMenuItemPage : UUserWidget

/******************************************************************************
*	Item widget class
******************************************************************************/
class UAsDebugMenuItem : UAsDebugMenuWidgetBase
{
	/** initialization */
	UFUNCTION(BlueprintEvent)
	void Initialize(const EDebugMenuItemKind Kind) {}

	/**
	 * Value settings
	 *
	 * @param InLabel  Label
	 */
	UFUNCTION(BlueprintEvent)
	void SetValue(const FString InValue) {}

	/**
	 * Value display control
	 *
	 * @param bHide  trueif so, hide
	 */
	UFUNCTION(BlueprintEvent)
	void HideValue(const bool bHide = true) {}

	/**
	 * Color settings
	 *
	 * @param Color  Preset
	 */
	UFUNCTION(BlueprintEvent)
	void SetColor(const EDebugMenuColor Color) {}

}; // class UAsDebugMenuItem : UUserWidget

//*****************************************************************************
//	Widget base class
//*****************************************************************************
class UAsDebugMenuWidgetBase : UUserWidget
{
	/**
	 * Margin settings
	 *
	 * @param Left    Left margin
	 * @param Top     Top margin
	 * @param Right   Right margin
	 * @param Bottom  Bottom margin
	 */
	void SetMargin(
		const float Left,
		const float Top,
		const float Right,
		const float Bottom
	) {
		FMargin Margin;

		Margin.Left   = Left;
		Margin.Top    = Top;
		Margin.Right  = Right;
		Margin.Bottom = Bottom;

		SetPadding(Margin);
	}

	/**
	 * Label settings
	 *
	 * @param InLabel  Label
	 */
	UFUNCTION(BlueprintEvent)
	void SetLabel(const FString InLabel) {}

	/**
	 * Focus settings
	 *
	 * @param bForcus  trueIf so, focus
	 */
	UFUNCTION(BlueprintEvent)
	void SetFocused(const bool bForcus) {}

}; // class UAsDebugMenuWidgetBase : UUserWidget
