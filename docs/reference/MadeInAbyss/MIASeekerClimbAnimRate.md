# FMIASeekerClimbAnimRate

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured seeker climb anim rate data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerClimbAnimRate">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerClimbAnimRate
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Normal


<!-- auto-summary:fields:Normal -->

> **Summary.** Stored normal value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerSkillParamFloat Normal;
```

Connected types: [FMIASeekerSkillParamFloat](MIASeekerSkillParamFloat.md).

### InjuredLeg


<!-- auto-summary:fields:InjuredLeg -->

> **Summary.** Stored injured leg value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerSkillParamFloat InjuredLeg;
```

Connected types: [FMIASeekerSkillParamFloat](MIASeekerSkillParamFloat.md).

### InjuredArm


<!-- auto-summary:fields:InjuredArm -->

> **Summary.** Stored injured arm value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerSkillParamFloat InjuredArm;
```

Connected types: [FMIASeekerSkillParamFloat](MIASeekerSkillParamFloat.md).

### InjuredBoth


<!-- auto-summary:fields:InjuredBoth -->

> **Summary.** Stored injured both value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerSkillParamFloat InjuredBoth;
```

Connected types: [FMIASeekerSkillParamFloat](MIASeekerSkillParamFloat.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASeekerMovementParamSet](MIASeekerMovementParamSet.md) | property | `ClimbWall_AnimRate` |
| [UMIASeekerMovementParamSet](MIASeekerMovementParamSet.md) | property | `Rope_AnimRate` |
