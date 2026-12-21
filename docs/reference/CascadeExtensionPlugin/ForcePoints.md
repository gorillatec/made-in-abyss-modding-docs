# FForcePoints

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Force-point positions, intensity and distance-weight parameters.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.ForcePoints">Open this type in the interactive class reference</a>

```cpp
struct CASCADEEXTENSIONPLUGIN_API FForcePoints
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Intensity


<!-- auto-summary:fields:Intensity -->

> **Summary.** Strength applied by the force points.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Intensity;
```

### PointLocations


<!-- auto-summary:fields:PointLocations -->

> **Summary.** Positions from which particle forces originate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FVector> PointLocations;
```

### SeparationDistanceWeight


<!-- auto-summary:fields:SeparationDistanceWeight -->

> **Summary.** Distance curve weighting particle separation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TEnumAsByte<EDistanceWeight::Type> SeparationDistanceWeight;
```

Connected types: [Type](ESpaceAxis.md).

### DistanceScale


<!-- auto-summary:fields:DistanceScale -->

> **Summary.** Scale applied to distance-based force weighting.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DistanceScale;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UForcePointDataProvider](ForcePointDataProvider.md) | returns | [GetForcePoints](ForcePointDataProvider.md#fn-getforcepoints) |
