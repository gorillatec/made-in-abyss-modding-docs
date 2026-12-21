# UMIAGA_Player_RopeClimbActionBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player rope climb action behavior and data; extends ga player base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_RopeClimbActionBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_RopeClimbActionBase : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnPlayMontageFailed](#fn-onplaymontagefailed) | callable |
| [OnPlayMontageCompleted](#fn-onplaymontagecompleted) | callable |
| [OnMoveToFinished](#fn-onmovetofinished) | callable |
| [OnMoveToFailed](#fn-onmovetofailed) | callable |
| [OnMoveToAlmostArrived](#fn-onmovetoalmostarrived) | callable |

<a id="fn-onplaymontagefailed"></a>
### OnPlayMontageFailed


<!-- auto-summary:methods:OnPlayMontageFailed -->

> **Summary.** Handles the play montage failed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageFailed();
```

**Target:** a live `UMIAGA_Player_RopeClimbActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplaymontagecompleted"></a>
### OnPlayMontageCompleted


<!-- auto-summary:methods:OnPlayMontageCompleted -->

> **Summary.** Handles the play montage completed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageCompleted();
```

**Target:** a live `UMIAGA_Player_RopeClimbActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmovetofinished"></a>
### OnMoveToFinished


<!-- auto-summary:methods:OnMoveToFinished -->

> **Summary.** Handles the move to finished event.

```cpp
UFUNCTION(BlueprintCallable)
void OnMoveToFinished();
```

**Target:** a live `UMIAGA_Player_RopeClimbActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmovetofailed"></a>
### OnMoveToFailed


<!-- auto-summary:methods:OnMoveToFailed -->

> **Summary.** Handles the move to failed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnMoveToFailed();
```

**Target:** a live `UMIAGA_Player_RopeClimbActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmovetoalmostarrived"></a>
### OnMoveToAlmostArrived


<!-- auto-summary:methods:OnMoveToAlmostArrived -->

> **Summary.** Handles the move to almost arrived event.

```cpp
UFUNCTION(BlueprintCallable)
void OnMoveToAlmostArrived();
```

**Target:** a live `UMIAGA_Player_RopeClimbActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bUseAnimPlayRate


<!-- auto-summary:fields:bUseAnimPlayRate -->

> **Summary.** Controls whether anim play rate is used.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseAnimPlayRate;
```

### bNeedMoveTo


<!-- auto-summary:fields:bNeedMoveTo -->

> **Summary.** Boolean flag for need move to.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNeedMoveTo;
```

### bMoveToRotationOnly


<!-- auto-summary:fields:bMoveToRotationOnly -->

> **Summary.** Boolean flag for move to rotation only.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMoveToRotationOnly;
```

### bAllowAlmostArrived


<!-- auto-summary:fields:bAllowAlmostArrived -->

> **Summary.** Boolean flag for allow almost arrived.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bAllowAlmostArrived;
```

### ApproachLocArrowType


<!-- auto-summary:fields:ApproachLocArrowType -->

> **Summary.** Category or mode used for approach loc arrow type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAKaginematsuArrowType ApproachLocArrowType;
```

Connected types: [EMIAKaginematsuArrowType](EMIAKaginematsuArrowType.md).

### RopeMontageType


<!-- auto-summary:fields:RopeMontageType -->

> **Summary.** Category or mode used for rope montage type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAPlayerRopeMontageType RopeMontageType;
```

Connected types: [EMIAPlayerRopeMontageType](EMIAPlayerRopeMontageType.md).

### NextGAClass


<!-- auto-summary:fields:NextGAClass -->

> **Summary.** Stored next ga class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UGameplayAbility> NextGAClass;
```

### RefGimmick


<!-- auto-summary:fields:RefGimmick -->

> **Summary.** Reference to the ref gimmick object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AActor* RefGimmick;
```

### PlayMontage


<!-- auto-summary:fields:PlayMontage -->

> **Summary.** Reference to the play montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayMontage;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_RopeClimb_EndBottom](MIAGA_Player_RopeClimb_EndBottom.md) | inherits | parent / interface |
| [UMIAGA_Player_RopeClimb_EndTop](MIAGA_Player_RopeClimb_EndTop.md) | inherits | parent / interface |
| [UMIAGA_Player_RopeClimb_RopeSet](MIAGA_Player_RopeClimb_RopeSet.md) | inherits | parent / interface |
| [UMIAGA_Player_RopeClimb_StartBottom](MIAGA_Player_RopeClimb_StartBottom.md) | inherits | parent / interface |
| [UMIAGA_Player_RopeClimb_StartCatch](MIAGA_Player_RopeClimb_StartCatch.md) | inherits | parent / interface |
| [UMIAGA_Player_RopeClimb_StartTop](MIAGA_Player_RopeClimb_StartTop.md) | inherits | parent / interface |
