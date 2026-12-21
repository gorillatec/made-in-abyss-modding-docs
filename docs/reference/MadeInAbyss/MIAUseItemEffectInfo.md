# FMIAUseItemEffectInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured use item effect info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAUseItemEffectInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAUseItemEffectInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ParticleTemplate


<!-- auto-summary:fields:ParticleTemplate -->

> **Summary.** Reference to the particle template object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* ParticleTemplate;
```

### ParticleSpawnSocketName


<!-- auto-summary:fields:ParticleSpawnSocketName -->

> **Summary.** Stored particle spawn socket name value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName ParticleSpawnSocketName;
```

### PostEffectTag


<!-- auto-summary:fields:PostEffectTag -->

> **Summary.** Gameplay tag for post effect tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag PostEffectTag;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_UseItemBase](MIAGA_Player_UseItemBase.md) | property | `EffectInfoDetrimentalEffect` |
| [UMIAGA_Player_UseItemBase](MIAGA_Player_UseItemBase.md) | property | `EffectInfoLife` |
| [UMIAGA_Player_UseItemBase](MIAGA_Player_UseItemBase.md) | property | `EffectInfoSatiety` |
| [UMIAGA_Player_UseItemBase](MIAGA_Player_UseItemBase.md) | property | `EffectInfoStamina` |
