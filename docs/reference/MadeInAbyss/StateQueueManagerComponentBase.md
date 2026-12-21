# UStateQueueManagerComponentBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 17 · C++ access: `public` · callable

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

Header line 20 · C++ access: `public` · callable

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

Header line 23 · C++ access: `public` · callable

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

Header line 26 · C++ access: `public` · callable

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

Header line 29 · C++ access: `public` · callable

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

Header line 32 · C++ access: `public` · callable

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

Header line 35 · C++ access: `public` · pure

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

Header line 38 · C++ access: `public` · pure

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

Header line 41 · C++ access: `public` · pure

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

Header line 44 · C++ access: `public` · pure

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

Header line 47 · C++ access: `public` · pure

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

Header line 50 · C++ access: `public` · pure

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

Header line 53 · C++ access: `public` · pure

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

Header line 56 · C++ access: `public` · pure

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
