# EMenuItemTabKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for emenu item tab kind.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EMenuItemTabKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMenuItemTabKind : uint8 {
    MITK_Rucksack,
    MITK_SubPack,
    MITK_ItemBox,
    MITK_Important,
    MITK_Buy,
    MITK_Equip,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAMenuItemTabInfo](MIAMenuItemTabInfo.md) | property | `Kind` |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | Input | [GetStorageSiteFromTabKind / Kind](MIAMenuFunctionLibrary.md#fn-getstoragesitefromtabkind) |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | returns | [GetTabKindFromStorageSite](MIAMenuFunctionLibrary.md#fn-gettabkindfromstoragesite) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [AddItem / Kind](MIAMenuItemListInfomation.md#fn-additem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [AddMIAItem / Kind](MIAMenuItemListInfomation.md#fn-addmiaitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [AllDeleteItem / Kind](MIAMenuItemListInfomation.md#fn-alldeleteitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [CanSelectCarryItems / Kind](MIAMenuItemListInfomation.md#fn-canselectcarryitems) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [CheckItemEquipError / Kind](MIAMenuItemListInfomation.md#fn-checkitemequiperror) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [DeleteItem / Kind](MIAMenuItemListInfomation.md#fn-deleteitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [EquipItem / Kind](MIAMenuItemListInfomation.md#fn-equipitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [ForcedAddItem / Kind](MIAMenuItemListInfomation.md#fn-forcedadditem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetCapacity / eKind](MIAMenuItemListInfomation.md#fn-getcapacity) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetItem / Kind](MIAMenuItemListInfomation.md#fn-getitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetItemListMenuInfo / Kind](MIAMenuItemListInfomation.md#fn-getitemlistmenuinfo) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetItems / Kind](MIAMenuItemListInfomation.md#fn-getitems) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetLimitWeight / Kind](MIAMenuItemListInfomation.md#fn-getlimitweight) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetMIAItem / Kind](MIAMenuItemListInfomation.md#fn-getmiaitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetMaxCapacity / eKind](MIAMenuItemListInfomation.md#fn-getmaxcapacity) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetMoveItemMax / Kind](MIAMenuItemListInfomation.md#fn-getmoveitemmax) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetMoveVolume / Kind](MIAMenuItemListInfomation.md#fn-getmovevolume) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetWeight / Kind](MIAMenuItemListInfomation.md#fn-getweight) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [InitMoveVolume / Kind](MIAMenuItemListInfomation.md#fn-initmovevolume) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [IsEquipItem / Kind](MIAMenuItemListInfomation.md#fn-isequipitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [IsItemEquipAccessory / Kind](MIAMenuItemListInfomation.md#fn-isitemequipaccessory) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [IsItemEquipCarry / Kind](MIAMenuItemListInfomation.md#fn-isitemequipcarry) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [IsItemEquipCostume / Kind](MIAMenuItemListInfomation.md#fn-isitemequipcostume) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [IsMoveItem / Destination](MIAMenuItemListInfomation.md#fn-ismoveitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [IsMoveItem / From](MIAMenuItemListInfomation.md#fn-ismoveitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [SellItem / eKind](MIAMenuItemListInfomation.md#fn-sellitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [UpdateSettingItem / Kind](MIAMenuItemListInfomation.md#fn-updatesettingitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | returns | [ExtractMenuTabKinds](MIAMenuItemListInfomation.md#fn-extractmenutabkinds) |
