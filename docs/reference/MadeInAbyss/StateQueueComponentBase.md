# UStateQueueComponentBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.StateQueueComponentBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UStateQueueComponentBase : public UActorComponent, public IStateInterface
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)
- [IStateInterface](StateInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SwitchState](#fn-switchstate) | callable |
| [StartQueue](#fn-startqueue) | callable |
| [PushState](#fn-pushstate) | callable |
| [PopState](#fn-popstate) | callable |
| [IsIdle](#fn-isidle) | callable |
| [GetDebugString](#fn-getdebugstring) | pure |

<a id="fn-switchstate"></a>
### SwitchState

Header line 25 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SwitchState();
```

**Target:** a live `UStateQueueComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-startqueue"></a>
### StartQueue

Header line 28 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void StartQueue();
```

**Target:** a live `UStateQueueComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-pushstate"></a>
### PushState

Header line 31 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PushState(UStateBase* State);
```

**Target:** a live `UStateQueueComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `State` | Input | `UStateBase*` | [UStateBase](StateBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-popstate"></a>
### PopState

Header line 34 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
UStateBase* PopState();
```

**Target:** a live `UStateQueueComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UStateBase*` | [UStateBase](StateBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isidle"></a>
### IsIdle

Header line 37 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool IsIdle();
```

**Target:** a live `UStateQueueComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdebugstring"></a>
### GetDebugString

Header line 40 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FString GetDebugString() const;
```

**Target:** a live `UStateQueueComponentBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### CurrentState

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UStateBase* CurrentState;
```

Connected types: [UStateBase](StateBase.md).

### SlotId

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SlotId;
```

### RefManager

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UStateQueueManagerComponentBase* RefManager;
```

Connected types: [UStateQueueManagerComponentBase](StateQueueManagerComponentBase.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UStateQueueManagerComponentBase](StateQueueManagerComponentBase.md) | Input | [RegisterStateQueue / StateQueue](StateQueueManagerComponentBase.md#fn-registerstatequeue) |
| [UStateQueueManagerComponentBase](StateQueueManagerComponentBase.md) | returns | [GetStateQueue](StateQueueManagerComponentBase.md#fn-getstatequeue) |
