# FMIAFacialPresetData

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups facial preset data fields including init weights, play datas into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAFacialPresetData">Open this type in the interactive class reference</a>

```cpp
struct FMIAFacialPresetData
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Priority


<!-- auto-summary:fields:Priority -->

> **Summary.** Category or mode used for priority.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAFacialPriority Priority;
```

Connected types: [EMIAFacialPriority](EMIAFacialPriority.md).

### PlayMode


<!-- auto-summary:fields:PlayMode -->

> **Summary.** Category or mode used for play mode.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAFacialPlayMode PlayMode;
```

Connected types: [EMIAFacialPlayMode](EMIAFacialPlayMode.md).

### InitWeights


<!-- auto-summary:fields:InitWeights -->

> **Summary.** Collection of init weights values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAFacialMorphTargetWeight> InitWeights;
```

Connected types: [FMIAFacialMorphTargetWeight](MIAFacialMorphTargetWeight.md).

### PlayDatas


<!-- auto-summary:fields:PlayDatas -->

> **Summary.** Collection of play datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAFacialPlayData> PlayDatas;
```

Connected types: [FMIAFacialPlayData](MIAFacialPlayData.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAFacialManagerComponent](MIAFacialManagerComponent.md) | property | `OverridePresets` |
| [UMIAFacialPresetDataSet](MIAFacialPresetDataSet.md) | property | `Presets` |
