# UMIAGA_Player_DebuffBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player debuff behavior and data; extends ga player base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_DebuffBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_DebuffBase : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTick](#fn-ontick) | callable |
| [OnExpiredDelayTime](#fn-onexpireddelaytime) | callable |

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Handles the tick event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_DebuffBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onexpireddelaytime"></a>
### OnExpiredDelayTime


<!-- auto-summary:methods:OnExpiredDelayTime -->

> **Summary.** Handles the expired delay time event.

```cpp
UFUNCTION(BlueprintCallable)
void OnExpiredDelayTime();
```

**Target:** a live `UMIAGA_Player_DebuffBase` instance or a derived instance. Drag from that typed object reference to find the node.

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

### SocketName


<!-- auto-summary:fields:SocketName -->

> **Summary.** Stored socket name value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName SocketName;
```

### DurationTime


<!-- auto-summary:fields:DurationTime -->

> **Summary.** Timing value for duration time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DurationTime;
```

### ParticleSpawnDelayTime


<!-- auto-summary:fields:ParticleSpawnDelayTime -->

> **Summary.** Timing value for particle spawn delay time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ParticleSpawnDelayTime;
```

### SpawnedParticle


<!-- auto-summary:fields:SpawnedParticle -->

> **Summary.** Reference to the spawned particle object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UParticleSystemComponent* SpawnedParticle;
```
