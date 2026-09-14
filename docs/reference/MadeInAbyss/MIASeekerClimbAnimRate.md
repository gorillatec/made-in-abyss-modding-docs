# FMIASeekerClimbAnimRate

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
struct FMIASeekerClimbAnimRate
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Normal

Header line 10 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerSkillParamFloat Normal;
```

Connected types: [FMIASeekerSkillParamFloat](MIASeekerSkillParamFloat.md).

### InjuredLeg

Header line 13 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerSkillParamFloat InjuredLeg;
```

Connected types: [FMIASeekerSkillParamFloat](MIASeekerSkillParamFloat.md).

### InjuredArm

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerSkillParamFloat InjuredArm;
```

Connected types: [FMIASeekerSkillParamFloat](MIASeekerSkillParamFloat.md).

### InjuredBoth

Header line 19 · C++ `public` · read/write in Blueprint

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
