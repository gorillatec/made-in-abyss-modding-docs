# UMIAGA_Player_AbyssCurseWarning

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ga player abyss curse warning.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_AbyssCurseWarning">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_AbyssCurseWarning : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTick](#fn-ontick) | callable |

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Handles the tick event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_AbyssCurseWarning` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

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

### OffsetLocation


<!-- auto-summary:fields:OffsetLocation -->

> **Summary.** Spatial value for offset location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector OffsetLocation;
```

### OffsetRotation


<!-- auto-summary:fields:OffsetRotation -->

> **Summary.** Spatial value for offset rotation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator OffsetRotation;
```

### IntensityRateMin


<!-- auto-summary:fields:IntensityRateMin -->

> **Summary.** Numeric value for intensity rate min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float IntensityRateMin;
```

### IntensityRateMax


<!-- auto-summary:fields:IntensityRateMax -->

> **Summary.** Numeric value for intensity rate max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float IntensityRateMax;
```

### SpawnedParticle


<!-- auto-summary:fields:SpawnedParticle -->

> **Summary.** Reference to the spawned particle object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UParticleSystemComponent* SpawnedParticle;
```

### SpawnedParticleSystemActor


<!-- auto-summary:fields:SpawnedParticleSystemActor -->

> **Summary.** Reference to the spawned particle system actor object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAParticleSystemActor* SpawnedParticleSystemActor;
```

Connected types: [AMIAParticleSystemActor](MIAParticleSystemActor.md).
