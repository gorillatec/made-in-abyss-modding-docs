# FMIAApplyCurveParam

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured apply curve param data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAApplyCurveParam">Open this type in the interactive class reference</a>

```cpp
struct FMIAApplyCurveParam
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### VariableName


<!-- auto-summary:fields:VariableName -->

> **Summary.** Stored variable name value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName VariableName;
```

### bUseCurveAsset


<!-- auto-summary:fields:bUseCurveAsset -->

> **Summary.** Controls whether curve asset is used.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseCurveAsset;
```

### CurveName


<!-- auto-summary:fields:CurveName -->

> **Summary.** Stored curve name value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName CurveName;
```

### CurveAsset


<!-- auto-summary:fields:CurveAsset -->

> **Summary.** Reference to the curve asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UCurveFloat* CurveAsset;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAANS_ApplyCurve](MIAANS_ApplyCurve.md) | property | `Params` |
