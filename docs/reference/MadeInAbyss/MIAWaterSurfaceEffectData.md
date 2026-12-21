# FMIAWaterSurfaceEffectData

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured water surface effect data data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAWaterSurfaceEffectData">Open this type in the interactive class reference</a>

```cpp
struct FMIAWaterSurfaceEffectData
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SurfaceType


<!-- auto-summary:fields:SurfaceType -->

> **Summary.** Stored surface type value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TEnumAsByte<EPhysicalSurface> SurfaceType;
```

### ShallowFootStepParticle


<!-- auto-summary:fields:ShallowFootStepParticle -->

> **Summary.** Reference to the shallow foot step particle object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* ShallowFootStepParticle;
```

### DeepFootStepParticle


<!-- auto-summary:fields:DeepFootStepParticle -->

> **Summary.** Reference to the deep foot step particle object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* DeepFootStepParticle;
```

### JumpParticle


<!-- auto-summary:fields:JumpParticle -->

> **Summary.** Reference to the jump particle object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* JumpParticle;
```

### IdleParticle


<!-- auto-summary:fields:IdleParticle -->

> **Summary.** Reference to the idle particle object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* IdleParticle;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAWaterSurfaceEffectDataSet](MIAWaterSurfaceEffectDataSet.md) | property | `EffectDatas` |
