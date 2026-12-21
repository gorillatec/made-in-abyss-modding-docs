# EOrthSelectPlace

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for eorth select place.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EOrthSelectPlace">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EOrthSelectPlace : uint8 {
    OSP_BercelloOrphanage,
    OSP_CaveUnionHeadquarters,
    OSP_ToolShop,
    OSP_RelicAppraisalOffice,
    OSP_LaffyShop,
    OSP_FleetCaravan,
    OSP_AbyssGate,
    Num,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [GetOrthPlaceEventMark / Place](MIAFlagManagerSubsystem.md#fn-getorthplaceeventmark) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [IsNewDisplayPlace / Place](MIAFlagManagerSubsystem.md#fn-isnewdisplayplace) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [IsReleasedOrthPlace / Place](MIAFlagManagerSubsystem.md#fn-isreleasedorthplace) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [SetOrthPlaceEventMark / Place](MIAFlagManagerSubsystem.md#fn-setorthplaceeventmark) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [SetOrthPlaceRelease / Place](MIAFlagManagerSubsystem.md#fn-setorthplacerelease) |
