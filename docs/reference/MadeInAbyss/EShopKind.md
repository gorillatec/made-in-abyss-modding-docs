# EShopKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class EShopKind : uint8 {
    SK_ToolShop,
    SK_LaffyShop,
    SK_FleetCaravan,
    SK_RelicAppraisalOffice,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAEventWidget](MIAEventWidget.md) | Input | [InitShop / Kind](MIAEventWidget.md#fn-initshop) |
| [UMIAEventWidget](MIAEventWidget.md) | property | `CallKind` |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [GetShopDisplayWhistle / eKind](MIAFlagManagerSubsystem.md#fn-getshopdisplaywhistle) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [SetShopDisplayWhistle / eKind](MIAFlagManagerSubsystem.md#fn-setshopdisplaywhistle) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [UpdateNewDisplay / eKind](MIAFlagManagerSubsystem.md#fn-updatenewdisplay) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [InitNewDisplay / eKind](MIAMenuItemListInfomation.md#fn-initnewdisplay) |
