# FMIASeekerMovementParamSpeed

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured seeker movement param speed data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerMovementParamSpeed">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerMovementParamSpeed
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Normal


<!-- auto-summary:fields:Normal -->

> **Summary.** Numeric value for normal.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Normal;
```

### Overweight


<!-- auto-summary:fields:Overweight -->

> **Summary.** Numeric value for overweight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Overweight;
```

### LockOn


<!-- auto-summary:fields:LockOn -->

> **Summary.** Numeric value for lock on.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LockOn;
```

### InjuredArm


<!-- auto-summary:fields:InjuredArm -->

> **Summary.** Numeric value for injured arm.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float InjuredArm;
```

### InjuredLeg


<!-- auto-summary:fields:InjuredLeg -->

> **Summary.** Numeric value for injured leg.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float InjuredLeg;
```

### Watching


<!-- auto-summary:fields:Watching -->

> **Summary.** Numeric value for watching.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Watching;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASeekerMovementParamSet](MIASeekerMovementParamSet.md) | property | `MovementSpeed` |
