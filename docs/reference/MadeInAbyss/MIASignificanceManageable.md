# UMIASignificanceManageable

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines significance manageable gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASignificanceManageable">Open this type in the interactive class reference</a>

```cpp
class UMIASignificanceManageable : public UInterface
class IMIASignificanceManageable : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [PostSignificance](#fn-postsignificance) | overridable native event; callable |
| [OnChangeSignificance](#fn-onchangesignificance) | overridable native event; callable |
| [IsSignificanceManaged](#fn-issignificancemanaged) | overridable native event; pure (UE4 const/output rule) |
| [CalculateSignificance](#fn-calculatesignificance) | overridable native event; callable |

<a id="fn-postsignificance"></a>
### PostSignificance


<!-- auto-summary:methods:PostSignificance -->

> **Summary.** Performs post significance using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void PostSignificance(float OldSignificance, float Significance, bool bUnregistered);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OldSignificance` | Input | `float` | — |
| `Significance` | Input | `float` | — |
| `bUnregistered` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onchangesignificance"></a>
### OnChangeSignificance


<!-- auto-summary:methods:OnChangeSignificance -->

> **Summary.** Handles the change significance event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnChangeSignificance(EMIASignificanceLevel Significance);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Significance` | Input | `EMIASignificanceLevel` | [EMIASignificanceLevel](EMIASignificanceLevel.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-issignificancemanaged"></a>
### IsSignificanceManaged


<!-- auto-summary:methods:IsSignificanceManaged -->

> **Summary.** Reports whether significance managed is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsSignificanceManaged() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calculatesignificance"></a>
### CalculateSignificance


<!-- auto-summary:methods:CalculateSignificance -->

> **Summary.** Calculates significance from supplied values.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
float CalculateSignificance(const FTransform& InTransform);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InTransform` | Input | `const FTransform&` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACharacterBase](MIACharacterBase.md) | inherits | parent / interface |
