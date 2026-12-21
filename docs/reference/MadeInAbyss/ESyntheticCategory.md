# ESyntheticCategory

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e synthetic category choices such as sc weapon, sc bullet, sc cuisine.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ESyntheticCategory">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class ESyntheticCategory : uint8 {
    SC_Weapon,
    SC_Bullet,
    SC_Cuisine,
    SC_Tool,
    SC_Clothes,
    Num,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASyntheticItemInfo](MIASyntheticItemInfo.md) | property | `Category` |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | Input | [GetSyntheticIdListByCategory / Category](MIADatabaseFunctionLibrary.md#fn-getsyntheticidlistbycategory) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [CanSynthesizeItem / Category](MIAMenuItemListInfomation.md#fn-cansynthesizeitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetSyntheticCategoryIndex / InCategory](MIAMenuItemListInfomation.md#fn-getsyntheticcategoryindex) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [IsNewSynthesizeItem / Category](MIAMenuItemListInfomation.md#fn-isnewsynthesizeitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [IsNewedSyntheticCategory / Category](MIAMenuItemListInfomation.md#fn-isnewedsyntheticcategory) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [NewSynthesizeCategoryOff / Category](MIAMenuItemListInfomation.md#fn-newsynthesizecategoryoff) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | property | `SyntheticCategories` |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | returns | [GetSyntheticCategory](MIAMenuItemListInfomation.md#fn-getsyntheticcategory) |
