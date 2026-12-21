# EMappingEventType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for emapping event type.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EMappingEventType">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMappingEventType : uint8 {
    MET_None,
    MET_MainEvent,
    MET_SubEvent,
    Num,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerController](MIAPlayerController.md) | Input | [OpenSelectMapMenu / EventTypes](MIAPlayerController.md#fn-openselectmapmenu) |
| [AMIAPlayerController](MIAPlayerController.md) | Input | [UpdateMapMenuEventTypes / EventTypes](MIAPlayerController.md#fn-updatemapmenueventtypes) |
| [FMIAEventMarkingPointInfo](MIAEventMarkingPointInfo.md) | property | `EventType` |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [SetOrthPlaceEventMark / Type](MIAFlagManagerSubsystem.md#fn-setorthplaceeventmark) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | property | `OrthPlaceEventTypes` |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | returns | [GetOrthPlaceEventMark](MIAFlagManagerSubsystem.md#fn-getorthplaceeventmark) |
| [UMIAGameInstance](MIAGameInstance.md) | Input | [AddEventMarkingPoint / EventType](MIAGameInstance.md#fn-addeventmarkingpoint) |
| [UMIAGameInstance](MIAGameInstance.md) | Input | [OnAddEventMarkingPoint / EventType](MIAGameInstance.md#fn-onaddeventmarkingpoint) |
| [UMIAMappingFunctionLibrary](MIAMappingFunctionLibrary.md) | Input | [AddEventMarkingPoint / EventType](MIAMappingFunctionLibrary.md#fn-addeventmarkingpoint) |
