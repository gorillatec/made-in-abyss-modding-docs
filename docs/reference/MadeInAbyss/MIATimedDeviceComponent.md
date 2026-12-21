# UMIATimedDeviceComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIATimedDeviceComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIATimedDeviceComponent : public UActorComponent, public IMIASequenceInterface
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)
- [IMIASequenceInterface](MIASequenceInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [Start](#fn-start) | callable |
| [Reset](#fn-reset) | callable |
| [IsExpired](#fn-isexpired) | pure |
| [IsActivated](#fn-isactivated) | pure |
| [ForceExpired](#fn-forceexpired) | callable |
| [CanUse](#fn-canuse) | pure |

<a id="fn-start"></a>
### Start

Header line 52 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
UParticleSystemComponent* Start(UMIATimedDeviceComponent* takeOverTimedDevice, USceneComponent* AttachToComponent, bool bSwitchOn, bool bTakeOverHideFlag);
```

**Target:** a live `UMIATimedDeviceComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `takeOverTimedDevice` | Input | `UMIATimedDeviceComponent*` | [UMIATimedDeviceComponent](MIATimedDeviceComponent.md) |
| `AttachToComponent` | Input | `USceneComponent*` | — |
| `bSwitchOn` | Input | `bool` | — |
| `bTakeOverHideFlag` | Input | `bool` | — |
| Return value | Output | `UParticleSystemComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-reset"></a>
### Reset

Header line 55 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void Reset();
```

**Target:** a live `UMIATimedDeviceComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isexpired"></a>
### IsExpired

Header line 58 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsExpired() const;
```

**Target:** a live `UMIATimedDeviceComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isactivated"></a>
### IsActivated

Header line 61 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsActivated() const;
```

**Target:** a live `UMIATimedDeviceComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-forceexpired"></a>
### ForceExpired

Header line 64 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ForceExpired();
```

**Target:** a live `UMIATimedDeviceComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canuse"></a>
### CanUse

Header line 67 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanUse() const;
```

**Target:** a live `UMIATimedDeviceComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### DurationTime

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DurationTime;
```

### RemainTime

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RemainTime;
```

### OnStartedDelegate

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIATimedDeviceOnStartedDelegate OnStartedDelegate;
```

Connected types: [FMIATimedDeviceOnStartedDelegate](MIATimedDeviceOnStartedDelegateDelegate.md).

### OnExpiredDelegate

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIATimedDeviceVoidDelegate OnExpiredDelegate;
```

Connected types: [FMIATimedDeviceVoidDelegate](MIATimedDeviceVoidDelegateDelegate.md).

### ActivatedParticleTemplate

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* ActivatedParticleTemplate;
```

### SEActorClass

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AMIASmokeCandleTorchSEActor> SEActorClass;
```

Connected types: [AMIASmokeCandleTorchSEActor](MIASmokeCandleTorchSEActor.md).

### PlaySEId

Header line 38 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PlaySEId;
```

### bTransferred

Header line 41 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bTransferred;
```

### ActivatedParticleComp

Header line 44 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UParticleSystemComponent* ActivatedParticleComp;
```

### SpawnedSEActor

Header line 47 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIASmokeCandleTorchSEActor* SpawnedSEActor;
```

Connected types: [AMIASmokeCandleTorchSEActor](MIASmokeCandleTorchSEActor.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAHoldingItem_GrenadeWeaponBase](MIAHoldingItem_GrenadeWeaponBase.md) | property | `TimedDeviceComponent` |
| [AMIAHoldingItem_SmokeCandleTorchBase](MIAHoldingItem_SmokeCandleTorchBase.md) | Input | [BP_StartEffectParticle / timedDevice](MIAHoldingItem_SmokeCandleTorchBase.md#fn-bp_starteffectparticle) |
