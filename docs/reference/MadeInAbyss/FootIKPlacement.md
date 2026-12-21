# FFootIKPlacement

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured foot ikplacement data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.FootIKPlacement">Open this type in the interactive class reference</a>

```cpp
struct FFootIKPlacement
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### EffectorPos


<!-- auto-summary:fields:EffectorPos -->

> **Summary.** Numeric value for effector pos.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float EffectorPos;
```

### JointLoc


<!-- auto-summary:fields:JointLoc -->

> **Summary.** Vector value for joint loc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector JointLoc;
```

### Rotation


<!-- auto-summary:fields:Rotation -->

> **Summary.** Spatial value for rotation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator Rotation;
```

### SocketName


<!-- auto-summary:fields:SocketName -->

> **Summary.** Stored socket name value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName SocketName;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UFootIKComponent](FootIKComponent.md) | property | `Placements` |
| [UFootIKComponent](FootIKComponent.md) | returns | [GetPlacement](FootIKComponent.md#fn-getplacement) |
