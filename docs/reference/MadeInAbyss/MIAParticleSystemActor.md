# AMIAParticleSystemActor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines particle system actor gameplay or editor data and behavior; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAParticleSystemActor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAParticleSystemActor : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SpawnParticleAttached](#fn-spawnparticleattached) | callable |
| [SetParticleAlpha](#fn-setparticlealpha) | callable |
| [IsFaded](#fn-isfaded) | pure |
| [FadeOut](#fn-fadeout) | callable |
| [FadeIn](#fn-fadein) | callable |

<a id="fn-spawnparticleattached"></a>
### SpawnParticleAttached


<!-- auto-summary:methods:SpawnParticleAttached -->

> **Summary.** Spawns particle attached.

```cpp
UFUNCTION(BlueprintCallable)
UParticleSystemComponent* SpawnParticleAttached(UParticleSystem* inParticleTemplate, USceneComponent* AttachToComponent, FName AttachPointName, TEnumAsByte<EAttachLocation::Type> LocationType, FVector Location, FRotator Rotation, FVector Scale);
```

**Target:** a live `AMIAParticleSystemActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inParticleTemplate` | Input | `UParticleSystem*` | — |
| `AttachToComponent` | Input | `USceneComponent*` | — |
| `AttachPointName` | Input | `FName` | — |
| `LocationType` | Input | `TEnumAsByte<EAttachLocation::Type>` | [Type](../CascadeExtensionPlugin/ESpaceAxis.md) |
| `Location` | Input | `FVector` | — |
| `Rotation` | Input | `FRotator` | — |
| `Scale` | Input | `FVector` | — |
| Return value | Output | `UParticleSystemComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setparticlealpha"></a>
### SetParticleAlpha


<!-- auto-summary:methods:SetParticleAlpha -->

> **Summary.** Iterates the spawned particle list without clamping the parameter.

```cpp
UFUNCTION(BlueprintCallable)
void SetParticleAlpha(FName ParamName, float Alpha);
```

**Target:** a live `AMIAParticleSystemActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ParamName` | Input | `FName` | — |
| `Alpha` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isfaded"></a>
### IsFaded


<!-- auto-summary:methods:IsFaded -->

> **Summary.** The SDK uses the existing FadeOut timer to drive the private native fade state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsFaded() const;
```

**Target:** a live `AMIAParticleSystemActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-fadeout"></a>
### FadeOut


<!-- auto-summary:methods:FadeOut -->

> **Summary.** Fades out.

```cpp
UFUNCTION(BlueprintCallable)
void FadeOut(FName ParamName, float FadeTime, bool inbFadeOutAutoDestroy);
```

**Target:** a live `AMIAParticleSystemActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ParamName` | Input | `FName` | — |
| `FadeTime` | Input | `float` | — |
| `inbFadeOutAutoDestroy` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-fadein"></a>
### FadeIn


<!-- auto-summary:methods:FadeIn -->

> **Summary.** The SDK uses the existing FadeOut timer to drive the private native fade state.

```cpp
UFUNCTION(BlueprintCallable)
void FadeIn(FName ParamName, float FadeTime);
```

**Target:** a live `AMIAParticleSystemActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ParamName` | Input | `FName` | — |
| `FadeTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SceneComp


<!-- auto-summary:fields:SceneComp -->

> **Summary.** Reference to the scene comp object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USceneComponent* SceneComp;
```

### ParticleTemplate


<!-- auto-summary:fields:ParticleTemplate -->

> **Summary.** Reference to the particle template object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* ParticleTemplate;
```

### SpawnedParticles


<!-- auto-summary:fields:SpawnedParticles -->

> **Summary.** Collection of spawned particles values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
TArray<UParticleSystemComponent*> SpawnedParticles;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_AbyssCurseWarning](MIAGA_Player_AbyssCurseWarning.md) | property | `SpawnedParticleSystemActor` |
| [UMIAGA_Player_StaminaPenalty](MIAGA_Player_StaminaPenalty.md) | property | `SpawnedParticleSystemActor` |
