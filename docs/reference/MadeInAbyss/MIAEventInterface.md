# UMIAEventInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines event interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAEventInterface">Open this type in the interactive class reference</a>

```cpp
class UMIAEventInterface : public UInterface
class IMIAEventInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SendEvent](#fn-sendevent) | overridable native event; callable |
| [OnReceiveEvent](#fn-onreceiveevent) | overridable native event; callable |

<a id="fn-sendevent"></a>
### SendEvent


<!-- auto-summary:methods:SendEvent -->

> **Summary.** Performs send event using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SendEvent(FGameplayTag Tag, FGameplayEventData Payload);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `FGameplayTag` | — |
| `Payload` | Input | `FGameplayEventData` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreceiveevent"></a>
### OnReceiveEvent


<!-- auto-summary:methods:OnReceiveEvent -->

> **Summary.** Handles the receive event event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnReceiveEvent(FGameplayTag Tag, FGameplayEventData Payload);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `FGameplayTag` | — |
| `Payload` | Input | `FGameplayEventData` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACharacterBase](MIACharacterBase.md) | inherits | parent / interface |
| [AMIAHoldingItemBase](MIAHoldingItemBase.md) | inherits | parent / interface |
| [UMIAGameplayAbility](MIAGameplayAbility.md) | inherits | parent / interface |
