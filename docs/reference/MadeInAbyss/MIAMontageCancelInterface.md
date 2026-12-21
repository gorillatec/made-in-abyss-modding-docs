# UMIAMontageCancelInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines montage cancel interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMontageCancelInterface">Open this type in the interactive class reference</a>

```cpp
class UMIAMontageCancelInterface : public UInterface
class IMIAMontageCancelInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnMontageCancelled](#fn-onmontagecancelled) | overridable native event; callable |
| [MontageCancelNotifyTick](#fn-montagecancelnotifytick) | overridable native event; callable |
| [MontageCancelNotifyEnd](#fn-montagecancelnotifyend) | overridable native event; callable |
| [MontageCancelNotifyBegin](#fn-montagecancelnotifybegin) | overridable native event; callable |

<a id="fn-onmontagecancelled"></a>
### OnMontageCancelled


<!-- auto-summary:methods:OnMontageCancelled -->

> **Summary.** Handles the montage cancelled event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnMontageCancelled(const UMIAANS_MontageCancel* ans, USkeletalMeshComponent* MeshComp, UAnimSequenceBase* anim);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ans` | Input | `const UMIAANS_MontageCancel*` | [UMIAANS_MontageCancel](MIAANS_MontageCancel.md) |
| `MeshComp` | Input | `USkeletalMeshComponent*` | — |
| `anim` | Input | `UAnimSequenceBase*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-montagecancelnotifytick"></a>
### MontageCancelNotifyTick


<!-- auto-summary:methods:MontageCancelNotifyTick -->

> **Summary.** Performs montage cancel notify tick using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool MontageCancelNotifyTick(const UMIAANS_MontageCancel* ans, USkeletalMeshComponent* MeshComp, UAnimSequenceBase* anim, float deltaTime);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ans` | Input | `const UMIAANS_MontageCancel*` | [UMIAANS_MontageCancel](MIAANS_MontageCancel.md) |
| `MeshComp` | Input | `USkeletalMeshComponent*` | — |
| `anim` | Input | `UAnimSequenceBase*` | — |
| `deltaTime` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-montagecancelnotifyend"></a>
### MontageCancelNotifyEnd


<!-- auto-summary:methods:MontageCancelNotifyEnd -->

> **Summary.** Performs montage cancel notify end using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void MontageCancelNotifyEnd(const UMIAANS_MontageCancel* ans, USkeletalMeshComponent* MeshComp, UAnimSequenceBase* anim);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ans` | Input | `const UMIAANS_MontageCancel*` | [UMIAANS_MontageCancel](MIAANS_MontageCancel.md) |
| `MeshComp` | Input | `USkeletalMeshComponent*` | — |
| `anim` | Input | `UAnimSequenceBase*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-montagecancelnotifybegin"></a>
### MontageCancelNotifyBegin


<!-- auto-summary:methods:MontageCancelNotifyBegin -->

> **Summary.** Performs montage cancel notify begin using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void MontageCancelNotifyBegin(const UMIAANS_MontageCancel* ans, USkeletalMeshComponent* MeshComp, UAnimSequenceBase* anim);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ans` | Input | `const UMIAANS_MontageCancel*` | [UMIAANS_MontageCancel](MIAANS_MontageCancel.md) |
| `MeshComp` | Input | `USkeletalMeshComponent*` | — |
| `anim` | Input | `UAnimSequenceBase*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | inherits | parent / interface |
