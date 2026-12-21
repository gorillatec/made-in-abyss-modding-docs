# UMIAGA_Player_DetrimentalEffectBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player detrimental effect behavior and data; extends ga player base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_DetrimentalEffectBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_DetrimentalEffectBase : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SpawnParticle](#fn-spawnparticle) | callable |

<a id="fn-spawnparticle"></a>
### SpawnParticle


<!-- auto-summary:methods:SpawnParticle -->

> **Summary.** Spawns particle into the world.

```cpp
UFUNCTION(BlueprintCallable)
void SpawnParticle();
```

**Target:** a live `UMIAGA_Player_DetrimentalEffectBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ParticleTemplate


<!-- auto-summary:fields:ParticleTemplate -->

> **Summary.** Reference to the particle template object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* ParticleTemplate;
```

### SpawnedParticle


<!-- auto-summary:fields:SpawnedParticle -->

> **Summary.** Reference to the spawned particle object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UParticleSystemComponent* SpawnedParticle;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_DetrimentalEffect_InjuredBase](MIAGA_Player_DetrimentalEffect_InjuredBase.md) | inherits | parent / interface |
| [UMIAGA_Player_DetrimentalEffect_Paralyze](MIAGA_Player_DetrimentalEffect_Paralyze.md) | inherits | parent / interface |
| [UMIAGA_Player_DetrimentalEffect_Starving](MIAGA_Player_DetrimentalEffect_Starving.md) | inherits | parent / interface |
