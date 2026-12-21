# EItemSortOrder

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e item sort order choices such as iso ascending, iso descending, num.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EItemSortOrder">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EItemSortOrder : uint8 {
    ISO_Ascending,
    ISO_Descending,
    Num,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAAsyncSortMenuItems](MIAAsyncSortMenuItems.md) | Input | [AsyncSortMenuItems / InOrder](MIAAsyncSortMenuItems.md#fn-asyncsortmenuitems) |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | Output reference | [GetCustomInfoFromSelect / Order](MIAMenuFunctionLibrary.md#fn-getcustominfofromselect) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | property | `SortOrder` |
| [USortWinCursor](SortWinCursor.md) | Input | [Initialize / InSortOrder](SortWinCursor.md#fn-initialize) |
