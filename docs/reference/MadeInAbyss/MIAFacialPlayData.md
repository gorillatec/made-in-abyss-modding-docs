# FMIAFacialPlayData

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured facial play data data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAFacialPlayData">Open this type in the interactive class reference</a>

```cpp
struct FMIAFacialPlayData
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Curve


<!-- auto-summary:fields:Curve -->

> **Summary.** Reference to the curve object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UCurveFloat* Curve;
```

### bEnableTimelineLength


<!-- auto-summary:fields:bEnableTimelineLength -->

> **Summary.** Controls whether timeline length is enabled.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEnableTimelineLength;
```

### TimelineLength


<!-- auto-summary:fields:TimelineLength -->

> **Summary.** Number or size of timeline length.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TimelineLength;
```

### bLoop


<!-- auto-summary:fields:bLoop -->

> **Summary.** Boolean flag for loop.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bLoop;
```

### bAutoRepeat


<!-- auto-summary:fields:bAutoRepeat -->

> **Summary.** Boolean flag for auto repeat.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bAutoRepeat;
```

### RepeatIntervalMin


<!-- auto-summary:fields:RepeatIntervalMin -->

> **Summary.** Numeric value for repeat interval min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RepeatIntervalMin;
```

### RepeatIntervalMax


<!-- auto-summary:fields:RepeatIntervalMax -->

> **Summary.** Numeric value for repeat interval max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RepeatIntervalMax;
```

### MorphTargetNames


<!-- auto-summary:fields:MorphTargetNames -->

> **Summary.** Collection of morph target names values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FName> MorphTargetNames;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAFacialPresetData](MIAFacialPresetData.md) | property | `PlayDatas` |
