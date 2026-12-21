# UMIAAbnormalState

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAbnormalState">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAbnormalState : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StateTick](#fn-statetick) | callable |
| [SetFractureSites](#fn-setfracturesites) | callable |
| [SetFractureSite](#fn-setfracturesite) | callable |
| [SetAbnormalStates](#fn-setabnormalstates) | callable |
| [SetAbnormalState](#fn-setabnormalstate) | callable |
| [RecoveryAbnormalStates](#fn-recoveryabnormalstates) | callable |
| [RecoveryAbnormalState](#fn-recoveryabnormalstate) | callable |
| [IsSiteInjury](#fn-issiteinjury) | pure |
| [IsPoisoning](#fn-ispoisoning) | pure |
| [IsAbnormalStates](#fn-isabnormalstates) | pure |
| [IsAbnormalState](#fn-isabnormalstate) | pure |
| [InitParamater](#fn-initparamater) | callable |
| [GetSatietyMagnification](#fn-getsatietymagnification) | pure |
| [GetMovementSpeedReductionRate](#fn-getmovementspeedreductionrate) | pure |
| [GetLifeDecreaseValue](#fn-getlifedecreasevalue) | pure |
| [GetAbnormalStateBitMask](#fn-getabnormalstatebitmask) | pure |

<a id="fn-statetick"></a>
### StateTick

Header line 31 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void StateTick(const float deltaTime);
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setfracturesites"></a>
### SetFractureSites

Header line 34 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetFractureSites(const int32 Sites);
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Sites` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setfracturesite"></a>
### SetFractureSite

Header line 37 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetFractureSite(const EFractureSite Site);
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Site` | Input | `const EFractureSite` | [EFractureSite](EFractureSite.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setabnormalstates"></a>
### SetAbnormalStates

Header line 40 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetAbnormalStates(const int32 States);
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `States` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setabnormalstate"></a>
### SetAbnormalState

Header line 43 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetAbnormalState(const EAbnormalState State, const float EffectTime);
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `State` | Input | `const EAbnormalState` | [EAbnormalState](EAbnormalState.md) |
| `EffectTime` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-recoveryabnormalstates"></a>
### RecoveryAbnormalStates

Header line 46 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void RecoveryAbnormalStates(const int32 States);
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `States` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-recoveryabnormalstate"></a>
### RecoveryAbnormalState

Header line 49 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void RecoveryAbnormalState(const EAbnormalState State);
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `State` | Input | `const EAbnormalState` | [EAbnormalState](EAbnormalState.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-issiteinjury"></a>
### IsSiteInjury

Header line 52 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsSiteInjury() const;
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ispoisoning"></a>
### IsPoisoning

Header line 55 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsPoisoning() const;
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isabnormalstates"></a>
### IsAbnormalStates

Header line 58 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsAbnormalStates() const;
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isabnormalstate"></a>
### IsAbnormalState

Header line 61 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsAbnormalState(const EAbnormalState State) const;
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `State` | Input | `const EAbnormalState` | [EAbnormalState](EAbnormalState.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initparamater"></a>
### InitParamater

Header line 64 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void InitParamater();
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsatietymagnification"></a>
### GetSatietyMagnification

Header line 67 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetSatietyMagnification() const;
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmovementspeedreductionrate"></a>
### GetMovementSpeedReductionRate

Header line 70 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetMovementSpeedReductionRate() const;
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlifedecreasevalue"></a>
### GetLifeDecreaseValue

Header line 73 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetLifeDecreaseValue(const float deltaTime);
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `const float` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getabnormalstatebitmask"></a>
### GetAbnormalStateBitMask

Header line 76 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetAbnormalStateBitMask() const;
```

**Target:** a live `UMIAAbnormalState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnChangeStateDelegate

Header line 15 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAAbnormalStateDelegate OnChangeStateDelegate;
```

Connected types: [FMIAAbnormalStateDelegate](MIAAbnormalStateDelegateDelegate.md).

### AbnormalInfo

Header line 19 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAAbnormalInfomation* AbnormalInfo;
```

Connected types: [UMIAAbnormalInfomation](MIAAbnormalInfomation.md).

### Timer

Header line 22 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> Timer;
```

### ResistanceRates

Header line 25 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> ResistanceRates;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | property | `AbnormalState` |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `DetrimentalEffectManager` |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [Initialize / State](MIACharacterStatus.md#fn-initialize) |
