# UMIAMoveNotifyInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines move notify interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMoveNotifyInterface">Open this type in the interactive class reference</a>

```cpp
class UMIAMoveNotifyInterface : public UInterface
class IMIAMoveNotifyInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [MoveNotifyEnd](#fn-movenotifyend) | overridable native event; callable |
| [MoveNotifyBegin](#fn-movenotifybegin) | overridable native event; callable |
| [GetMoveNotifyTarget](#fn-getmovenotifytarget) | overridable native event; pure (UE4 const/output rule) |

<a id="fn-movenotifyend"></a>
### MoveNotifyEnd


<!-- auto-summary:methods:MoveNotifyEnd -->

> **Summary.** Performs move notify end using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void MoveNotifyEnd(const FGameplayTag& IDTag);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IDTag` | Input | `const FGameplayTag&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-movenotifybegin"></a>
### MoveNotifyBegin


<!-- auto-summary:methods:MoveNotifyBegin -->

> **Summary.** Performs move notify begin using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void MoveNotifyBegin(const FGameplayTag& IDTag, float TotalDuration);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IDTag` | Input | `const FGameplayTag&` | — |
| `TotalDuration` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmovenotifytarget"></a>
### GetMoveNotifyTarget


<!-- auto-summary:methods:GetMoveNotifyTarget -->

> **Summary.** Returns move notify target data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FVector GetMoveNotifyTarget() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | inherits | parent / interface |
| [UMIAGA_Player_Evade](MIAGA_Player_Evade.md) | inherits | parent / interface |
