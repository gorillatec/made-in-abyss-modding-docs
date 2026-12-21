# FMIAMenuItemInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups menu item information fields including icon, identifier into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMenuItemInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAMenuItemInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Index


<!-- auto-summary:fields:Index -->

> **Summary.** Position of the selected entry in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Index;
```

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

### Icon


<!-- auto-summary:fields:Icon -->

> **Summary.** Category or mode used for icon.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMenuItemInfoIcon Icon;
```

Connected types: [EMenuItemInfoIcon](EMenuItemInfoIcon.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAMenuItemTabInfo](MIAMenuItemTabInfo.md) | property | `Items` |
| [ULibDebug](LibDebug.md) | Input | [GetStringMIAMenuItem / Item](LibDebug.md#fn-getstringmiamenuitem) |
| [UMIAAsyncSortMenuItems](MIAAsyncSortMenuItems.md) | Input | [AsyncSortMenuItems / InItems](MIAAsyncSortMenuItems.md#fn-asyncsortmenuitems) |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | Input | [Conv_MIAItemToMIAMenuItemInfo / MenuItem](MIAMenuFunctionLibrary.md#fn-conv_miaitemtomiamenuiteminfo) |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | Input | [ConvertMoveItem / MenuItem](MIAMenuFunctionLibrary.md#fn-convertmoveitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [CanTradeItem / Item](MIAMenuItemListInfomation.md#fn-cantradeitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetEquipDetail / InItem](MIAMenuItemListInfomation.md#fn-getequipdetail) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [IsEquipItem / Item](MIAMenuItemListInfomation.md#fn-isequipitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [IsMoveItem / Item](MIAMenuItemListInfomation.md#fn-ismoveitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [IsThrowAwayItem / Item](MIAMenuItemListInfomation.md#fn-isthrowawayitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [UpdateCursor / WorkItem](MIAMenuItemListInfomation.md#fn-updatecursor) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | returns | [GetItem](MIAMenuItemListInfomation.md#fn-getitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | returns | [GetItems](MIAMenuItemListInfomation.md#fn-getitems) |
| [UMIAPresentControl](MIAPresentControl.md) | Input | [DeleteItem / InItem](MIAPresentControl.md#fn-deleteitem) |
| [UMIAPresentControl](MIAPresentControl.md) | returns | [GetItems](MIAPresentControl.md#fn-getitems) |
