# UMIATimedDeviceComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds timed device behavior to its owning actor; extends actor component.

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


<!-- auto-summary:methods:Start -->

> **Summary.** Starts start.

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


<!-- auto-summary:methods:Reset -->

> **Summary.** Resets time, transfer and tick state.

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


<!-- auto-summary:methods:IsExpired -->

> **Summary.** Checks whether it is expired.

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


<!-- auto-summary:methods:IsActivated -->

> **Summary.** Checks whether it is activated.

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


<!-- auto-summary:methods:ForceExpired -->

> **Summary.** Handles force expired.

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


<!-- auto-summary:methods:CanUse -->

> **Summary.** Checks whether use is allowed.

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


<!-- auto-summary:fields:DurationTime -->

> **Summary.** Timing value for duration time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DurationTime;
```

### RemainTime


<!-- auto-summary:fields:RemainTime -->

> **Summary.** Timing value for remain time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RemainTime;
```

### OnStartedDelegate


<!-- auto-summary:fields:OnStartedDelegate -->

> **Summary.** Callback invoked when started delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIATimedDeviceOnStartedDelegate OnStartedDelegate;
```

Connected types: [FMIATimedDeviceOnStartedDelegate](MIATimedDeviceOnStartedDelegateDelegate.md).

### OnExpiredDelegate


<!-- auto-summary:fields:OnExpiredDelegate -->

> **Summary.** Callback invoked when expired delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIATimedDeviceVoidDelegate OnExpiredDelegate;
```

Connected types: [FMIATimedDeviceVoidDelegate](MIATimedDeviceVoidDelegateDelegate.md).

### ActivatedParticleTemplate


<!-- auto-summary:fields:ActivatedParticleTemplate -->

> **Summary.** Reference to the activated particle template object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* ActivatedParticleTemplate;
```

### SEActorClass


<!-- auto-summary:fields:SEActorClass -->

> **Summary.** Stored se actor class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AMIASmokeCandleTorchSEActor> SEActorClass;
```

Connected types: [AMIASmokeCandleTorchSEActor](MIASmokeCandleTorchSEActor.md).

### PlaySEId


<!-- auto-summary:fields:PlaySEId -->

> **Summary.** Identifier for play se.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PlaySEId;
```

### bTransferred


<!-- auto-summary:fields:bTransferred -->

> **Summary.** Boolean flag for transferred.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bTransferred;
```

### ActivatedParticleComp


<!-- auto-summary:fields:ActivatedParticleComp -->

> **Summary.** Reference to the activated particle comp object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UParticleSystemComponent* ActivatedParticleComp;
```

### SpawnedSEActor


<!-- auto-summary:fields:SpawnedSEActor -->

> **Summary.** Reference to the spawned se actor object or class.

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
