# FMIAItem

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups item fields including identifier, num into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAItem">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAItem
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ID


<!-- auto-summary:fields:ID -->

> **Summary.** Identifier for the associated record.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ID;
```

### Num


<!-- auto-summary:fields:Num -->

> **Summary.** Number or size of num.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Num;
```

### Work


<!-- auto-summary:fields:Work -->

> **Summary.** Numeric value for work.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Work;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [AddItems / List](MIAPlayerBase.md#fn-additems) |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [CanAddEvenOneItem / List](MIAPlayerBase.md#fn-canaddevenoneitem) |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [CanAddItems / List](MIAPlayerBase.md#fn-canadditems) |
| [FMIABagBase](MIABagBase.md) | property | `Items` |
| [FMIAItemRingMenuInfo](MIAItemRingMenuInfo.md) | property | `Arrows` |
| [FMIAItemRingMenuInfo](MIAItemRingMenuInfo.md) | property | `Baits` |
| [FMIAItemRingMenuInfo](MIAItemRingMenuInfo.md) | property | `Bullets` |
| [FMIAListItem](MIAListItem.md) | property | `Item` |
| [FMIAQuestInfo](MIAQuestInfo.md) | property | `RewardItems` |
| [FMIASelectItemInfo](MIASelectItemInfo.md) | property | `Item` |
| [FMIASyntheticInfo](MIASyntheticInfo.md) | property | `Materials` |
| [ULibDebug](LibDebug.md) | Input | [GetStringMIAItem / Item](LibDebug.md#fn-getstringmiaitem) |
| [UMIABagInterface](MIABagInterface.md) | Input | [AddItems / List](MIABagInterface.md#fn-additems) |
| [UMIABagInterface](MIABagInterface.md) | Input | [AddMIAItem / InItem](MIABagInterface.md#fn-addmiaitem) |
| [UMIABagInterface](MIABagInterface.md) | Input | [CanAddEvenOneItem / List](MIABagInterface.md#fn-canaddevenoneitem) |
| [UMIABagInterface](MIABagInterface.md) | Input | [CanAddItems / List](MIABagInterface.md#fn-canadditems) |
| [UMIABagInterface](MIABagInterface.md) | Input | [CanStorageItem / List](MIABagInterface.md#fn-canstorageitem) |
| [UMIABagInterface](MIABagInterface.md) | Input | [ForcedAddItem / InItem](MIABagInterface.md#fn-forcedadditem) |
| [UMIABagInterface](MIABagInterface.md) | Input | [ForcedAddItems / List](MIABagInterface.md#fn-forcedadditems) |
| [UMIABagInterface](MIABagInterface.md) | Input | [OperateAddItems / List](MIABagInterface.md#fn-operateadditems) |
| [UMIABagInterface](MIABagInterface.md) | returns | [GetItemByIndex](MIABagInterface.md#fn-getitembyindex) |
| [UMIABagInterface](MIABagInterface.md) | returns | [GetItemIdList](MIABagInterface.md#fn-getitemidlist) |
| [UMIABagInterface](MIABagInterface.md) | returns | [GetItems](MIABagInterface.md#fn-getitems) |
| [UMIABagInterface](MIABagInterface.md) | returns | [OperateAddItems](MIABagInterface.md#fn-operateadditems) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [RecoveryItem / SetItem](MIACharacterStatus.md#fn-recoveryitem) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Output reference | [GetSelectWeapon / Item](MIACharacterStatus.md#fn-getselectweapon) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Output reference | [GetSelectWeapon / Setting](MIACharacterStatus.md#fn-getselectweapon) |
| [UMIACharacterStatus](MIACharacterStatus.md) | property | `ArrowList` |
| [UMIACharacterStatus](MIACharacterStatus.md) | property | `BaitList` |
| [UMIACharacterStatus](MIACharacterStatus.md) | property | `BulletList` |
| [UMIACharacterStatus](MIACharacterStatus.md) | returns | [GetSelectOthers](MIACharacterStatus.md#fn-getselectothers) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | Input | [EqualEqual_MIAItem / A](MIADatabaseFunctionLibrary.md#fn-equalequal_miaitem) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | Input | [EqualEqual_MIAItem / B](MIADatabaseFunctionLibrary.md#fn-equalequal_miaitem) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | Input | [GetDurableRate / Item](MIADatabaseFunctionLibrary.md#fn-getdurablerate) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | Input | [GetItemRecoveryInfo / Item](MIADatabaseFunctionLibrary.md#fn-getitemrecoveryinfo) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | Input | [NotEqual_MIAItem / A](MIADatabaseFunctionLibrary.md#fn-notequal_miaitem) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | Input | [NotEqual_MIAItem / B](MIADatabaseFunctionLibrary.md#fn-notequal_miaitem) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetDefeatRewardItemList](MIADatabaseFunctionLibrary.md#fn-getdefeatrewarditemlist) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetDefeatRewardList](MIADatabaseFunctionLibrary.md#fn-getdefeatrewardlist) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetInterDeviceDefeatRewardList](MIADatabaseFunctionLibrary.md#fn-getinterdevicedefeatrewardlist) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [MakeMIAItem](MIADatabaseFunctionLibrary.md#fn-makemiaitem) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [AddMiningRelicCount / Items](MIAFlagManagerSubsystem.md#fn-addminingreliccount) |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | Output reference | [ItemRingListShowControl / ListItems](MIAMenuFunctionLibrary.md#fn-itemringlistshowcontrol) |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | returns | [Conv_MIAItemToMIAMenuItemInfo](MIAMenuFunctionLibrary.md#fn-conv_miaitemtomiamenuiteminfo) |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | returns | [ConvertMoveItem](MIAMenuFunctionLibrary.md#fn-convertmoveitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [AddMIAItem / InItem](MIAMenuItemListInfomation.md#fn-addmiaitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [ForcedAddItem / InItem](MIAMenuItemListInfomation.md#fn-forcedadditem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetMoveItemMax / Item](MIAMenuItemListInfomation.md#fn-getmoveitemmax) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetThrowAwayNumMax / Item](MIAMenuItemListInfomation.md#fn-getthrowawaynummax) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | returns | [GetEquipItem](MIAMenuItemListInfomation.md#fn-getequipitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | returns | [GetMIAItem](MIAMenuItemListInfomation.md#fn-getmiaitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | returns | [GetTargetItem](MIAMenuItemListInfomation.md#fn-gettargetitem) |
| [UMIAPlayerInterface](MIAPlayerInterface.md) | Output reference | [GetSelectItem / outItem](MIAPlayerInterface.md#fn-getselectitem) |
| [UMIAPlayerInterface](MIAPlayerInterface.md) | Output reference | [GetSelectItem / outSetting](MIAPlayerInterface.md#fn-getselectitem) |
| [UMIAPlayerInterface](MIAPlayerInterface.md) | returns | [GetSelectOthers](MIAPlayerInterface.md#fn-getselectothers) |
