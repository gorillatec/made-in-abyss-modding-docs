# FMIAPlayParticleEffect_OverrideRotationOffset

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured play particle effect override rotation data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPlayParticleEffect_OverrideRotationOffset">Open this type in the interactive class reference</a>

```cpp
struct FMIAPlayParticleEffect_OverrideRotationOffset
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Tags


<!-- auto-summary:fields:Tags -->

> **Summary.** Gameplay tag for tags.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTagContainer Tags;
```

### OverrideRotationOffset


<!-- auto-summary:fields:OverrideRotationOffset -->

> **Summary.** Spatial value for override rotation offset.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator OverrideRotationOffset;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAAN_PlayParticleEffect](MIAAN_PlayParticleEffect.md) | property | `OverrideRotationOffsets` |
