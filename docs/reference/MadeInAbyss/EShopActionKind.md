# EShopActionKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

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
