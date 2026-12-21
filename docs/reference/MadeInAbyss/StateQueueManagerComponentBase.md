# UStateQueueManagerComponentBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared state queue manager component behavior and data; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.StateQueueManagerComponentBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UStateQueueManagerComponentBase : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SendEvent](#fn-sendevent) | callable |
| [RunSlots](#fn-runslots) | callable |
| [RunAll](#fn-runall) | callable |
| [Run](#fn-run) | callable |
| [RegisterStateQueue](#fn-registerstatequeue) | callable |
| [PushState](#fn-pushstate) | callable |
| [IsIdleSlots](#fn-isidleslots) | pure |
| [IsIdleAll](#fn-isidleall) | pure |
| [IsIdle](#fn-isidle) | pure |
| [GetStateQueue](#fn-getstatequeue) | pure |
| [GetResultSlots](#fn-getresultslots) | pure |
| [GetResultAll](#fn-getresultall) | pure |
| [GetResult](#fn-getresult) | pure |
| [GetDebugString](#fn-getdebugstring) | pure |

<a id="fn-sendevent"></a>
### SendEvent


<!-- auto-summary:methods:SendEvent -->

> **Summary.** Performs send event using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
bool SendEvent(FGameplayTag EventTag);
```

**Target:** a live `UStateQueueManagerComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EventTag` | Input | `FGameplayTag` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-runslots"></a>
### RunSlots


<!-- auto-summary:methods:RunSlots -->

> **Summary.** Performs run slots using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void RunSlots(TArray<int32> Slots);
```

**Target:** a live `UStateQueueManagerComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Slots` | Input | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-runall"></a>
### RunAll


<!-- auto-summary:methods:RunAll -->

> **Summary.** Performs run all using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void RunAll();
```

**Target:** a live `UStateQueueManagerComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-run"></a>
### Run


<!-- auto-summary:methods:Run -->

> **Summary.** Performs run using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void Run(int32 Slot);
```

**Target:** a live `UStateQueueManagerComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Slot` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-registerstatequeue"></a>
### RegisterStateQueue


<!-- auto-summary:methods:RegisterStateQueue -->

> **Summary.** Performs register state queue using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
int32 RegisterStateQueue(UStateQueueComponentBase* StateQueue);
```

**Target:** a live `UStateQueueManagerComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `StateQueue` | Input | `UStateQueueComponentBase*` | [UStateQueueComponentBase](StateQueueComponentBase.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-pushstate"></a>
### PushState


<!-- auto-summary:methods:PushState -->

> **Summary.** Performs push state using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void PushState(UStateBase* State, int32 Slot);
```

**Target:** a live `UStateQueueManagerComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `State` | Input | `UStateBase*` | [UStateBase](StateBase.md) |
| `Slot` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isidleslots"></a>
### IsIdleSlots


<!-- auto-summary:methods:IsIdleSlots -->

> **Summary.** Reports whether idle slots is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsIdleSlots(TArray<int32> Slots) const;
```

**Target:** a live `UStateQueueManagerComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Slots` | Input | `TArray<int32>` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isidleall"></a>
### IsIdleAll


<!-- auto-summary:methods:IsIdleAll -->

> **Summary.** Reports whether idle all is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsIdleAll() const;
```

**Target:** a live `UStateQueueManagerComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isidle"></a>
### IsIdle


<!-- auto-summary:methods:IsIdle -->

> **Summary.** Reports whether idle is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsIdle(int32 Slot) const;
```

**Target:** a live `UStateQueueManagerComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Slot` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getstatequeue"></a>
### GetStateQueue


<!-- auto-summary:methods:GetStateQueue -->

> **Summary.** Returns state queue data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UStateQueueComponentBase* GetStateQueue(int32 Slot) const;
```

**Target:** a live `UStateQueueManagerComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Slot` | Input | `int32` | — |
| Return value | Output | `UStateQueueComponentBase*` | [UStateQueueComponentBase](StateQueueComponentBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getresultslots"></a>
### GetResultSlots


<!-- auto-summary:methods:GetResultSlots -->

> **Summary.** Returns result slots data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
EStateQueueResult GetResultSlots(TArray<int32> Slots) const;
```

**Target:** a live `UStateQueueManagerComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Slots` | Input | `TArray<int32>` | — |
| Return value | Output | `EStateQueueResult` | [EStateQueueResult](EStateQueueResult.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getresultall"></a>
### GetResultAll


<!-- auto-summary:methods:GetResultAll -->

> **Summary.** Returns result all data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
EStateQueueResult GetResultAll() const;
```

**Target:** a live `UStateQueueManagerComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `EStateQueueResult` | [EStateQueueResult](EStateQueueResult.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getresult"></a>
### GetResult


<!-- auto-summary:methods:GetResult -->

> **Summary.** Returns result data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
EStateQueueResult GetResult(int32 Slot) const;
```

**Target:** a live `UStateQueueManagerComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Slot` | Input | `int32` | — |
| Return value | Output | `EStateQueueResult` | [EStateQueueResult](EStateQueueResult.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdebugstring"></a>
### GetDebugString


<!-- auto-summary:methods:GetDebugString -->

> **Summary.** Returns debug string data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FString GetDebugString() const;
```

**Target:** a live `UStateQueueManagerComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UStateQueueComponentBase](StateQueueComponentBase.md) | property | `RefManager` |
