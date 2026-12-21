# EShopActionKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e shop action kind choices such as sak buy, sak sell.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EShopActionKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EShopActionKind : uint8 {
    SAK_Buy,
    SAK_Sell,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAEventWidget](MIAEventWidget.md) | Input | [DecidedShopTrade / InAction](MIAEventWidget.md#fn-decidedshoptrade) |
| [UMIAEventWidget](MIAEventWidget.md) | Input | [SetShopAction / Action](MIAEventWidget.md#fn-setshopaction) |
| [UMIAEventWidget](MIAEventWidget.md) | property | `CallAction` |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [CanTradeItem / InAct](MIAMenuItemListInfomation.md#fn-cantradeitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetTradeItemMax / InAct](MIAMenuItemListInfomation.md#fn-gettradeitemmax) |
