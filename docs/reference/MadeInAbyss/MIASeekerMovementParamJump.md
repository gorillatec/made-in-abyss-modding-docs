# FMIASeekerMovementParamJump

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured seeker movement param jump data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerMovementParamJump">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerMovementParamJump
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MaxHeight


<!-- auto-summary:fields:MaxHeight -->

> **Summary.** Spatial limit or size for max height.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxHeight;
```

### MinHeight


<!-- auto-summary:fields:MinHeight -->

> **Summary.** Spatial limit or size for min height.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MinHeight;
```

### MaxButtonHoldTime


<!-- auto-summary:fields:MaxButtonHoldTime -->

> **Summary.** Timing value for max button hold time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxButtonHoldTime;
```

### GravityScale


<!-- auto-summary:fields:GravityScale -->

> **Summary.** Rate or multiplier for gravity scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float GravityScale;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASeekerMovementParamSet](MIASeekerMovementParamSet.md) | property | `ParamJump` |
