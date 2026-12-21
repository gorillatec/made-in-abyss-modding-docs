# FMIAMarkingInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups marking information fields including mapping point type, points into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMarkingInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAMarkingInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MappingPointType


<!-- auto-summary:fields:MappingPointType -->

> **Summary.** Category or mode used for mapping point type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMappingPointType MappingPointType;
```

Connected types: [EMappingPointType](EMappingPointType.md).

### Points


<!-- auto-summary:fields:Points -->

> **Summary.** Collection of points values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMarkingPointInfo> Points;
```

Connected types: [FMIAMarkingPointInfo](MIAMarkingPointInfo.md).

### ReservedPoints


<!-- auto-summary:fields:ReservedPoints -->

> **Summary.** Collection of reserved points values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMarkingPointInfo> ReservedPoints;
```

Connected types: [FMIAMarkingPointInfo](MIAMarkingPointInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAMappingInfo](MIAMappingInfo.md) | property | `MarkingInfos` |
