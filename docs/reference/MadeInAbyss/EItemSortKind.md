# EItemSortKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e item sort kind choices such as isk possession, isk weight, isk grade.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EItemSortKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EItemSortKind : uint8 {
    ISK_Possession,
    ISK_Weight,
    ISK_Grade,
    ISK_WeaponKind,
    ISK_ClothesKind,
    ISK_AcceSlot,
    ISK_Attack,
    ISK_Defense,
    ISK_RcyHealth,
    ISK_RcyHunger,
    ISK_RcyStamina,
    Num,
    ISK_Kind,
    ISK_SortId,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAAsyncSortMenuItems](MIAAsyncSortMenuItems.md) | Input | [AsyncSortMenuItems / InKind](MIAAsyncSortMenuItems.md#fn-asyncsortmenuitems) |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | Output reference | [GetCustomInfoFromSelect / SortKind](MIAMenuFunctionLibrary.md#fn-getcustominfofromselect) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | property | `SortKind` |
| [USortWinCursor](SortWinCursor.md) | Input | [GetSortKindListIndex / InSortKind](SortWinCursor.md#fn-getsortkindlistindex) |
| [USortWinCursor](SortWinCursor.md) | Input | [Initialize / InSortKind](SortWinCursor.md#fn-initialize) |
| [USortWinCursor](SortWinCursor.md) | property | `SortKindList` |
| [USortWinCursor](SortWinCursor.md) | returns | [GetFocusSortKind](SortWinCursor.md#fn-getfocussortkind) |
| [USortWinCursor](SortWinCursor.md) | returns | [GetSortKindList](SortWinCursor.md#fn-getsortkindlist) |
