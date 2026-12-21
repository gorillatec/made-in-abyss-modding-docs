# UMIAHoldingItem_BowInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines holding item bow interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItem_BowInterface">Open this type in the interactive class reference</a>

```cpp
class UMIAHoldingItem_BowInterface : public UInterface
class IMIAHoldingItem_BowInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnPreShot](#fn-onpreshot) | overridable native event; callable |
| [OnPostShot](#fn-onpostshot) | overridable native event; callable |
| [OnIdleToAim](#fn-onidletoaim) | overridable native event; callable |
| [OnEnd](#fn-onend) | overridable native event; callable |

<a id="fn-onpreshot"></a>
### OnPreShot


<!-- auto-summary:methods:OnPreShot -->

> **Summary.** Handles the pre shot event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnPreShot(bool bAimDownSight);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bAimDownSight` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpostshot"></a>
### OnPostShot


<!-- auto-summary:methods:OnPostShot -->

> **Summary.** Handles the post shot event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnPostShot(bool bAimDownSight);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bAimDownSight` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onidletoaim"></a>
### OnIdleToAim


<!-- auto-summary:methods:OnIdleToAim -->

> **Summary.** Handles the idle to aim event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnIdleToAim(bool bAimDownSight, float PlayRate);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bAimDownSight` | Input | `bool` | — |
| `PlayRate` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onend"></a>
### OnEnd


<!-- auto-summary:methods:OnEnd -->

> **Summary.** Handles the end event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnEnd(bool bAimDownSight);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bAimDownSight` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAHoldingItem_BowBase](MIAHoldingItem_BowBase.md) | inherits | parent / interface |
