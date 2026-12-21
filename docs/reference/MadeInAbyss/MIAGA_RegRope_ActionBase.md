# UMIAGA_RegRope_ActionBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_RegRope_ActionBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_RegRope_ActionBase : public UMIAGA_AISupporterBase
```

## Inheritance and interfaces

- [UMIAGA_AISupporterBase](MIAGA_AISupporterBase.md)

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
| [PhaseAIMoveTo_OnSuccessed](#fn-phaseaimoveto_onsuccessed) | callable |
| [PhaseAIMoveTo_OnFailed](#fn-phaseaimoveto_onfailed) | callable |
| [CharaFadeIn_OnFinished](#fn-charafadein_onfinished) | callable |

<a id="fn-phaseplaymontage_onfailed"></a>
### PhasePlayMontage_OnFailed

Header line 60 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhasePlayMontage_OnFailed();
```

**Target:** a live `UMIAGA_RegRope_ActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-phaseplaymontage_oncompleted"></a>
### PhasePlayMontage_OnCompleted

Header line 63 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhasePlayMontage_OnCompleted();
```

**Target:** a live `UMIAGA_RegRope_ActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-phaseplaymontage_onallcompleted"></a>
### PhasePlayMontage_OnAllCompleted

Header line 66 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhasePlayMontage_OnAllCompleted();
```

**Target:** a live `UMIAGA_RegRope_ActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-phasemoveto_onfinished"></a>
### PhaseMoveTo_OnFinished

Header line 69 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhaseMoveTo_OnFinished();
```

**Target:** a live `UMIAGA_RegRope_ActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-phasemoveto_onfailed"></a>
### PhaseMoveTo_OnFailed

Header line 72 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhaseMoveTo_OnFailed();
```

**Target:** a live `UMIAGA_RegRope_ActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-phasemoveto_onalmostarrived"></a>
### PhaseMoveTo_OnAlmostArrived

Header line 75 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhaseMoveTo_OnAlmostArrived();
```

**Target:** a live `UMIAGA_RegRope_ActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-phaseaimoveto_onsuccessed"></a>
### PhaseAIMoveTo_OnSuccessed

Header line 78 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhaseAIMoveTo_OnSuccessed(TEnumAsByte<EPathFollowingResult::Type> MovementResult);
```

**Target:** a live `UMIAGA_RegRope_ActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MovementResult` | Input | `TEnumAsByte<EPathFollowingResult::Type>` | [Type](../CascadeExtensionPlugin/ESpaceAxis.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-phaseaimoveto_onfailed"></a>
### PhaseAIMoveTo_OnFailed

Header line 81 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhaseAIMoveTo_OnFailed(TEnumAsByte<EPathFollowingResult::Type> MovementResult);
```

**Target:** a live `UMIAGA_RegRope_ActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MovementResult` | Input | `TEnumAsByte<EPathFollowingResult::Type>` | [Type](../CascadeExtensionPlugin/ESpaceAxis.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-charafadein_onfinished"></a>
### CharaFadeIn_OnFinished

Header line 85 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void CharaFadeIn_OnFinished();
```

**Target:** a live `UMIAGA_RegRope_ActionBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Montage1

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Montage1;
```

### Montage2

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Montage2;
```

### bNeedMoveTo

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNeedMoveTo;
```

### bAutoStartPhase

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bAutoStartPhase;
```

### ApproachLocArrowType

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAKaginematsuArrowType ApproachLocArrowType;
```

Connected types: [EMIAKaginematsuArrowType](EMIAKaginematsuArrowType.md).

### RefGimmick

Header line 35 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AActor* RefGimmick;
```

### RefHelper

Header line 38 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UMIARegRopeHelperComponent* RefHelper;
```

Connected types: [UMIARegRopeHelperComponent](MIARegRopeHelperComponent.md).

### RefPlayer

Header line 41 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AMIAPlayerBase* RefPlayer;
```

Connected types: [AMIAPlayerBase](MIAPlayerBase.md).

### RefApproachLocArrow

Header line 44 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UArrowComponent* RefApproachLocArrow;
```

### PlayingMontage

Header line 47 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayingMontage;
```

### PlayMontageQueue

Header line 50 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TArray<UAnimMontage*> PlayMontageQueue;
```

### CurrentPlayMontageTask

Header line 53 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UGameplayTask* CurrentPlayMontageTask;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_RegRope_EndBase](MIAGA_RegRope_EndBase.md) | inherits | parent / interface |
| [UMIAGA_RegRope_StartBase](MIAGA_RegRope_StartBase.md) | inherits | parent / interface |
