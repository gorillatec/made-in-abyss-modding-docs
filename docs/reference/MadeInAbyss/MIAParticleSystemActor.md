# AMIAParticleSystemActor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 28 · C++ access: `public` · callable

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

Header line 31 · C++ access: `public` · callable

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

Header line 34 · C++ access: `public` · pure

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

Header line 37 · C++ access: `public` · callable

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

Header line 40 · C++ access: `public` · callable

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

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USceneComponent* SceneComp;
```

### ParticleTemplate

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* ParticleTemplate;
```

### SpawnedParticles

Header line 23 · C++ `public` · read/write in Blueprint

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
