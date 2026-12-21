# FMIAAIHumanShootingMotions

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured aihuman shooting motions data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAIHumanShootingMotions">Open this type in the interactive class reference</a>

```cpp
struct FMIAAIHumanShootingMotions
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Prepare


<!-- auto-summary:fields:Prepare -->

> **Summary.** Reference to the prepare object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Prepare;
```

### Shot


<!-- auto-summary:fields:Shot -->

> **Summary.** Reference to the shot object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Shot;
```

### Reload


<!-- auto-summary:fields:Reload -->

> **Summary.** Reference to the reload object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Reload;
```

### AimOffset


<!-- auto-summary:fields:AimOffset -->

> **Summary.** Spatial value for aim offset.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* AimOffset;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAAIHumanWeaponSet](MIAAIHumanWeaponSet.md) | property | `ShootingMotions` |
