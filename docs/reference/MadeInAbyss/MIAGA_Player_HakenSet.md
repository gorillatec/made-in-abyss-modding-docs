# UMIAGA_Player_HakenSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ga player haken set.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_HakenSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_HakenSet : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnPlayMontageCompleted](#fn-onplaymontagecompleted) | callable |
| [OnMoveToFinished](#fn-onmovetofinished) | callable |
| [OnMoveToFailed](#fn-onmovetofailed) | callable |

<a id="fn-onplaymontagecompleted"></a>
### OnPlayMontageCompleted


<!-- auto-summary:methods:OnPlayMontageCompleted -->

> **Summary.** Handles the play montage completed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageCompleted();
```

**Target:** a live `UMIAGA_Player_HakenSet` instance or a derived instance. Drag from that typed object reference to find the node.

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

**Target:** a live `UMIAGA_Player_HakenSet` instance or a derived instance. Drag from that typed object reference to find the node.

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

**Target:** a live `UMIAGA_Player_HakenSet` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefGimmick


<!-- auto-summary:fields:RefGimmick -->

> **Summary.** Reference to the ref gimmick object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAGimmickBase* RefGimmick;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### PlayMontage


<!-- auto-summary:fields:PlayMontage -->

> **Summary.** Reference to the play montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayMontage;
```

### NormalHakenSetMontage


<!-- auto-summary:fields:NormalHakenSetMontage -->

> **Summary.** Reference to the normal haken set montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* NormalHakenSetMontage;
```

### HakenSetLocArrow


<!-- auto-summary:fields:HakenSetLocArrow -->

> **Summary.** Reference to the haken set loc arrow object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UArrowComponent* HakenSetLocArrow;
```

### bInterrupted


<!-- auto-summary:fields:bInterrupted -->

> **Summary.** Boolean flag for interrupted.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInterrupted;
```
