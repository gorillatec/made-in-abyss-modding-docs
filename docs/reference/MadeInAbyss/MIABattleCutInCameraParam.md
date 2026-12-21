# FMIABattleCutInCameraParam

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured battle cut in camera param data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABattleCutInCameraParam">Open this type in the interactive class reference</a>

```cpp
struct FMIABattleCutInCameraParam
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bInterporation


<!-- auto-summary:fields:bInterporation -->

> **Summary.** Boolean flag for interporation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInterporation;
```

### SrcInfo


<!-- auto-summary:fields:SrcInfo -->

> **Summary.** Stored src information value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIABattleCutInCameraInterpInfo SrcInfo;
```

Connected types: [FMIABattleCutInCameraInterpInfo](MIABattleCutInCameraInterpInfo.md).

### DstInfo


<!-- auto-summary:fields:DstInfo -->

> **Summary.** Stored dst information value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIABattleCutInCameraInterpInfo DstInfo;
```

Connected types: [FMIABattleCutInCameraInterpInfo](MIABattleCutInCameraInterpInfo.md).

### LocInterpSpeed


<!-- auto-summary:fields:LocInterpSpeed -->

> **Summary.** Rate or multiplier for loc interp speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LocInterpSpeed;
```

### RotInterpSpeed


<!-- auto-summary:fields:RotInterpSpeed -->

> **Summary.** Rate or multiplier for rot interp speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RotInterpSpeed;
```

### FOVInterpSpeed


<!-- auto-summary:fields:FOVInterpSpeed -->

> **Summary.** Rate or multiplier for field of view interp speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FOVInterpSpeed;
```

### ArmLengthInterpSpeed


<!-- auto-summary:fields:ArmLengthInterpSpeed -->

> **Summary.** Rate or multiplier for arm length interp speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ArmLengthInterpSpeed;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIABattleCutInCameraParamSet](MIABattleCutInCameraParamSet.md) | property | `Params` |
