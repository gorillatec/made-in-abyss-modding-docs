# FFootIKDesc

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured foot ikdesc data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.FootIKDesc">Open this type in the interactive class reference</a>

```cpp
struct FFootIKDesc
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### AdjustOffset


<!-- auto-summary:fields:AdjustOffset -->

> **Summary.** Spatial value for adjust offset.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AdjustOffset;
```

### TraceDistance


<!-- auto-summary:fields:TraceDistance -->

> **Summary.** Spatial limit or size for trace distance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TraceDistance;
```

### TraceRadius


<!-- auto-summary:fields:TraceRadius -->

> **Summary.** Spatial limit or size for trace radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TraceRadius;
```

### FootInterpSpeed


<!-- auto-summary:fields:FootInterpSpeed -->

> **Summary.** Rate or multiplier for foot interp speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FootInterpSpeed;
```

### HipInterpSpeed


<!-- auto-summary:fields:HipInterpSpeed -->

> **Summary.** Rate or multiplier for hip interp speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float HipInterpSpeed;
```

### CapsuleHeightInterpSpeed


<!-- auto-summary:fields:CapsuleHeightInterpSpeed -->

> **Summary.** Rate or multiplier for capsule height interp speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CapsuleHeightInterpSpeed;
```

### RotClampRollMin


<!-- auto-summary:fields:RotClampRollMin -->

> **Summary.** Numeric value for rot clamp roll min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RotClampRollMin;
```

### RotClampRollMax


<!-- auto-summary:fields:RotClampRollMax -->

> **Summary.** Numeric value for rot clamp roll max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RotClampRollMax;
```

### RotClampPitchMin


<!-- auto-summary:fields:RotClampPitchMin -->

> **Summary.** Numeric value for rot clamp pitch min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RotClampPitchMin;
```

### RotClampPitchMax


<!-- auto-summary:fields:RotClampPitchMax -->

> **Summary.** Numeric value for rot clamp pitch max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RotClampPitchMax;
```

### SocketNames


<!-- auto-summary:fields:SocketNames -->

> **Summary.** Collection of socket names values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FName> SocketNames;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UFootIKComponent](FootIKComponent.md) | property | `Desc` |
