# FMIAMarkingPointInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMarkingPointInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAMarkingPointInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MappingPointType

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMappingPointType MappingPointType;
```

Connected types: [EMappingPointType](EMappingPointType.md).

### PointIndex

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PointIndex;
```

### Location

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Location;
```

### bUndiscovered

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUndiscovered;
```

### GoToMapId

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 GoToMapId;
```

### GoToMapPoint

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 GoToMapPoint;
```

### Gimmick

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAGimmickBase* Gimmick;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### StampType

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMappingStampType StampType;
```

Connected types: [EMappingStampType](EMappingStampType.md).

### QuestId

Header line 38 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 QuestId;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAMarkingInfo](MIAMarkingInfo.md) | property | `Points` |
| [FMIAMarkingInfo](MIAMarkingInfo.md) | property | `ReservedPoints` |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Output reference | [MarkPoint / PointInfo](MIAFlagManagerSubsystem.md#fn-markpoint) |
| [UMIAMappingFunctionLibrary](MIAMappingFunctionLibrary.md) | Input | [GetMarkingPointType / MarkingPoint](MIAMappingFunctionLibrary.md#fn-getmarkingpointtype) |
| [UMIAMappingFunctionLibrary](MIAMappingFunctionLibrary.md) | Input | [IsMarkedPoint2 / MarkingPoint](MIAMappingFunctionLibrary.md#fn-ismarkedpoint2) |
| [UMIAMappingFunctionLibrary](MIAMappingFunctionLibrary.md) | Input | [IsVisibleMarkingPoint / MarkingPoint](MIAMappingFunctionLibrary.md#fn-isvisiblemarkingpoint) |
| [UMIAMappingFunctionLibrary](MIAMappingFunctionLibrary.md) | Output reference | [GetMarkingPoints / MarkingPoints](MIAMappingFunctionLibrary.md#fn-getmarkingpoints) |
| [UMIAMappingFunctionLibrary](MIAMappingFunctionLibrary.md) | Output reference | [GetMarkingPointsForDetailMap / MarkingPoints](MIAMappingFunctionLibrary.md#fn-getmarkingpointsfordetailmap) |
| [UMIAMappingFunctionLibrary](MIAMappingFunctionLibrary.md) | Output reference | [GetMarkingPointsForMiniMap / MarkingPoints](MIAMappingFunctionLibrary.md#fn-getmarkingpointsforminimap) |
