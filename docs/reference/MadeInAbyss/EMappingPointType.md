# EMappingPointType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMappingPointType : uint8 {
    MPT_None,
    MPT_MapChange,
    MPT_MapEntrance,
    MPT_MainEvent,
    MPT_SubEvent,
    MPT_Stamp,
    Num,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAGimmickBase](MIAGimmickBase.md) | property | `MappingPointType` |
| [AMIAGimmickBase](MIAGimmickBase.md) | returns | [GetMappingPointType](MIAGimmickBase.md#fn-getmappingpointtype) |
| [FMIAMarkingInfo](MIAMarkingInfo.md) | property | `MappingPointType` |
| [FMIAMarkingPointInfo](MIAMarkingPointInfo.md) | property | `MappingPointType` |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [IsMarkedPoint / PointType](MIAFlagManagerSubsystem.md#fn-ismarkedpoint) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [MarkPoint / PointType](MIAFlagManagerSubsystem.md#fn-markpoint) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [UnmarkPoint / PointType](MIAFlagManagerSubsystem.md#fn-unmarkpoint) |
| [UMIAMappingFunctionLibrary](MIAMappingFunctionLibrary.md) | Output reference | [GetMarkingPointType / PointType](MIAMappingFunctionLibrary.md#fn-getmarkingpointtype) |
