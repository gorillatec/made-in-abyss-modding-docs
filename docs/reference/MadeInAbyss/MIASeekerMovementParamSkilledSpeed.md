# FMIASeekerMovementParamSkilledSpeed

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured seeker movement param skilled speed data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerMovementParamSkilledSpeed">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerMovementParamSkilledSpeed
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Speed


<!-- auto-summary:fields:Speed -->

> **Summary.** Rate or multiplier for speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerSkillParamFloat Speed;
```

Connected types: [FMIASeekerSkillParamFloat](MIASeekerSkillParamFloat.md).

### AnimRate


<!-- auto-summary:fields:AnimRate -->

> **Summary.** Rate or multiplier for anim rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerSkillParamFloat AnimRate;
```

Connected types: [FMIASeekerSkillParamFloat](MIASeekerSkillParamFloat.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASeekerMovementParamSet](MIASeekerMovementParamSet.md) | property | `ParamBowAim` |
| [UMIASeekerMovementParamSet](MIASeekerMovementParamSet.md) | property | `ParamBowAimOffset` |
| [UMIASeekerMovementParamSet](MIASeekerMovementParamSet.md) | property | `ParamDash` |
| [UMIASeekerMovementParamSet](MIASeekerMovementParamSet.md) | property | `ParamGunAim` |
| [UMIASeekerMovementParamSet](MIASeekerMovementParamSet.md) | property | `ParamMiddleWaist` |
