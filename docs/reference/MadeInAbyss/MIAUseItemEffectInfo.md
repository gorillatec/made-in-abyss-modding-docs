# FMIAUseItemEffectInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
struct FMIAUseItemEffectInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ParticleTemplate

Header line 12 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* ParticleTemplate;
```

### ParticleSpawnSocketName

Header line 15 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName ParticleSpawnSocketName;
```

### PostEffectTag

Header line 18 · C++ `public` · read/write in Blueprint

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
