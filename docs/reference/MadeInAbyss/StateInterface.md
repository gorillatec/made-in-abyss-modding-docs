# UStateInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.StateInterface">Open this type in the interactive class reference</a>

```cpp
class UStateInterface : public UInterface
class IStateInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnStateTick](#fn-onstatetick) | overridable native event; callable |
| [OnStateEnd](#fn-onstateend) | overridable native event; callable |
| [OnStateBegin](#fn-onstatebegin) | overridable native event; callable |
| [GetResult](#fn-getresult) | overridable native event; pure (UE4 const/output rule) |

<a id="fn-onstatetick"></a>
### OnStateTick

Header line 15 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnStateTick(float DeltaSeconds);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `DeltaSeconds` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstateend"></a>
### OnStateEnd

Header line 18 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnStateEnd();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstatebegin"></a>
### OnStateBegin

Header line 21 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnStateBegin();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getresult"></a>
### GetResult

Header line 24 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
EStateQueueResult GetResult() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `EStateQueueResult` | [EStateQueueResult](EStateQueueResult.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UStateBase](StateBase.md) | inherits | parent / interface |
| [UStateQueueComponentBase](StateQueueComponentBase.md) | inherits | parent / interface |
