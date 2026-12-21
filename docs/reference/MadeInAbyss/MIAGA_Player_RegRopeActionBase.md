# UMIAGA_Player_RegRopeActionBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_RegRopeActionBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_RegRopeActionBase : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [PhasePlayMontage_OnFailed](#fn-phaseplaymontage_onfailed) | callable |
| [PhasePlayMontage_OnCompleted](#fn-phaseplaymontage_oncompleted) | callable |
| [PhasePlayMontage_OnAllCompleted](#fn-phaseplaymontage_onallcompleted) | callable |
| [PhaseMoveTo_OnFinished](#fn-phasemoveto_onfinished) | callable |
| [PhaseMoveTo_OnFailed](#fn-phasemoveto_onfailed) | callable |
| [PhaseMoveTo_OnAlmostArrived](#fn-phasemoveto_onalmostarrived) | callable |
| [CharaFadeIn_OnFinished](#fn-charafadein_onfinished) | callable |

<a id="fn-phaseplaymontage_onfailed"></a>
### PhasePlayMontage_OnFailed

Header line 56 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhasePlayMontage_OnFailed();
```

**Target:** a live `UMIAGA_Player_RegRopeActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-phaseplaymontage_oncompleted"></a>
### PhasePlayMontage_OnCompleted

Header line 59 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhasePlayMontage_OnCompleted();
```

**Target:** a live `UMIAGA_Player_RegRopeActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-phaseplaymontage_onallcompleted"></a>
### PhasePlayMontage_OnAllCompleted

Header line 62 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhasePlayMontage_OnAllCompleted();
```

**Target:** a live `UMIAGA_Player_RegRopeActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-phasemoveto_onfinished"></a>
### PhaseMoveTo_OnFinished

Header line 65 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhaseMoveTo_OnFinished();
```

**Target:** a live `UMIAGA_Player_RegRopeActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-phasemoveto_onfailed"></a>
### PhaseMoveTo_OnFailed

Header line 68 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhaseMoveTo_OnFailed();
```

**Target:** a live `UMIAGA_Player_RegRopeActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-phasemoveto_onalmostarrived"></a>
### PhaseMoveTo_OnAlmostArrived

Header line 71 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhaseMoveTo_OnAlmostArrived();
```

**Target:** a live `UMIAGA_Player_RegRopeActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-charafadein_onfinished"></a>
### CharaFadeIn_OnFinished

Header line 75 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void CharaFadeIn_OnFinished();
```

**Target:** a live `UMIAGA_Player_RegRopeActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Montage1

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Montage1;
```

### Montage2

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Montage2;
```

### bNeedMoveTo

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNeedMoveTo;
```

### ApproachLocArrowType

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAKaginematsuArrowType ApproachLocArrowType;
```

Connected types: [EMIAKaginematsuArrowType](EMIAKaginematsuArrowType.md).

### RefGimmick

Header line 31 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AActor* RefGimmick;
```

### RefApproachLocArrow

Header line 34 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UArrowComponent* RefApproachLocArrow;
```

### PlayingMontage

Header line 37 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayingMontage;
```

### PlayMontageQueue

Header line 40 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TArray<UAnimMontage*> PlayMontageQueue;
```

### CurrentPlayMontageTask

Header line 43 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UGameplayTask* CurrentPlayMontageTask;
```

### RefReg

Header line 46 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AMIAAISupporterBase* RefReg;
```

Connected types: [AMIAAISupporterBase](MIAAISupporterBase.md).

### RefRegRopeHelper

Header line 49 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UMIARegRopeHelperComponent* RefRegRopeHelper;
```

Connected types: [UMIARegRopeHelperComponent](MIARegRopeHelperComponent.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_RegRope_EndBottom](MIAGA_Player_RegRope_EndBottom.md) | inherits | parent / interface |
| [UMIAGA_Player_RegRope_EndTop](MIAGA_Player_RegRope_EndTop.md) | inherits | parent / interface |
| [UMIAGA_Player_RegRope_StartBase](MIAGA_Player_RegRope_StartBase.md) | inherits | parent / interface |
