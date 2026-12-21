# AMIAProjectileAoEBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared projectile ao e behavior and data; extends projectile base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAProjectileAoEBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAProjectileAoEBase : public AMIAProjectileBase
```

## Inheritance and interfaces

- [AMIAProjectileBase](MIAProjectileBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SpawnParticle](#fn-spawnparticle) | Blueprint implementation event; callable |
| [PlaySe](#fn-playse) | callable |
| [OnComponentBeginOverlap](#fn-oncomponentbeginoverlap) | callable |
| [Enabled](#fn-enabled) | callable |
| [Disabled](#fn-disabled) | callable |

<a id="fn-spawnparticle"></a>
### SpawnParticle


<!-- auto-summary:methods:SpawnParticle -->

> **Summary.** Spawns particle into the world.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void SpawnParticle();
```

**Target:** a live `AMIAProjectileAoEBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playse"></a>
### PlaySe


<!-- auto-summary:methods:PlaySe -->

> **Summary.** Starts se playback or behavior.

```cpp
UFUNCTION(BlueprintCallable)
UAudioComponent* PlaySe(int32 SeId, FVector Location, bool bUseActorLocation);
```

**Target:** a live `AMIAProjectileAoEBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SeId` | Input | `int32` | — |
| `Location` | Input | `FVector` | — |
| `bUseActorLocation` | Input | `bool` | — |
| Return value | Output | `UAudioComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oncomponentbeginoverlap"></a>
### OnComponentBeginOverlap


<!-- auto-summary:methods:OnComponentBeginOverlap -->

> **Summary.** Handles the component begin overlap event.

```cpp
UFUNCTION(BlueprintCallable)
void OnComponentBeginOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult);
```

**Target:** a live `AMIAProjectileAoEBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedComponent` | Input | `UPrimitiveComponent*` | — |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| `OtherBodyIndex` | Input | `int32` | — |
| `bFromSweep` | Input | `bool` | — |
| `SweepResult` | Input | `const FHitResult&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enabled"></a>
### Enabled


<!-- auto-summary:methods:Enabled -->

> **Summary.** Enables d behavior.

```cpp
UFUNCTION(BlueprintCallable)
void Enabled(bool bEnable);
```

**Target:** a live `AMIAProjectileAoEBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bEnable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-disabled"></a>
### Disabled


<!-- auto-summary:methods:Disabled -->

> **Summary.** Disables d behavior.

```cpp
UFUNCTION(BlueprintCallable)
void Disabled(bool bDisable);
```

**Target:** a live `AMIAProjectileAoEBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bDisable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SphereComponent


<!-- auto-summary:fields:SphereComponent -->

> **Summary.** Reference to the sphere component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USphereComponent* SphereComponent;
```

### particle


<!-- auto-summary:fields:particle -->

> **Summary.** Reference to the particle object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* particle;
```

### StartRadius


<!-- auto-summary:fields:StartRadius -->

> **Summary.** Spatial limit or size for start radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float StartRadius;
```

### EndRadius


<!-- auto-summary:fields:EndRadius -->

> **Summary.** Spatial limit or size for end radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float EndRadius;
```

### DurationTime


<!-- auto-summary:fields:DurationTime -->

> **Summary.** Timing value for duration time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DurationTime;
```

### SoundAsset


<!-- auto-summary:fields:SoundAsset -->

> **Summary.** Reference to the sound asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* SoundAsset;
```
