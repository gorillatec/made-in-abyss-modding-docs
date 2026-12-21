# FMIASeekerSkillParamFloat

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups seeker skill param float fields including after, before into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerSkillParamFloat">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerSkillParamFloat
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Before


<!-- auto-summary:fields:Before -->

> **Summary.** Numeric value for before.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Before;
```

### After


<!-- auto-summary:fields:After -->

> **Summary.** Numeric value for after.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float After;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASeekerClimbAnimRate](MIASeekerClimbAnimRate.md) | property | `InjuredArm` |
| [FMIASeekerClimbAnimRate](MIASeekerClimbAnimRate.md) | property | `InjuredBoth` |
| [FMIASeekerClimbAnimRate](MIASeekerClimbAnimRate.md) | property | `InjuredLeg` |
| [FMIASeekerClimbAnimRate](MIASeekerClimbAnimRate.md) | property | `Normal` |
| [FMIASeekerMovementParamSkilledSpeed](MIASeekerMovementParamSkilledSpeed.md) | property | `AnimRate` |
| [FMIASeekerMovementParamSkilledSpeed](MIASeekerMovementParamSkilledSpeed.md) | property | `Speed` |
| [UMIASeekerRangedAttackInfoSet](MIASeekerRangedAttackInfoSet.md) | property | `BowRange` |
| [UMIASeekerRangedAttackInfoSet](MIASeekerRangedAttackInfoSet.md) | property | `BowReloadPlayRate` |
| [UMIASeekerRangedAttackInfoSet](MIASeekerRangedAttackInfoSet.md) | property | `GunAimSpeed` |
