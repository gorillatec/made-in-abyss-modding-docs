# UMIATriggerVolumeInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines trigger volume interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIATriggerVolumeInterface">Open this type in the interactive class reference</a>

```cpp
class UMIATriggerVolumeInterface : public UInterface
class IMIATriggerVolumeInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTriggerVolumeEndOverlap](#fn-ontriggervolumeendoverlap) | overridable native event; callable |
| [OnTriggerVolumeBeginOverlap](#fn-ontriggervolumebeginoverlap) | overridable native event; callable |

<a id="fn-ontriggervolumeendoverlap"></a>
### OnTriggerVolumeEndOverlap


<!-- auto-summary:methods:OnTriggerVolumeEndOverlap -->

> **Summary.** Handles the trigger volume end overlap event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnTriggerVolumeEndOverlap(FGameplayTag IDTag, FGameplayTagContainer LabelTags, float FloatValue);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IDTag` | Input | `FGameplayTag` | — |
| `LabelTags` | Input | `FGameplayTagContainer` | — |
| `FloatValue` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ontriggervolumebeginoverlap"></a>
### OnTriggerVolumeBeginOverlap


<!-- auto-summary:methods:OnTriggerVolumeBeginOverlap -->

> **Summary.** Handles the trigger volume begin overlap event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnTriggerVolumeBeginOverlap(FGameplayTag IDTag, FGameplayTagContainer LabelTags, float FloatValue);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IDTag` | Input | `FGameplayTag` | — |
| `LabelTags` | Input | `FGameplayTagContainer` | — |
| `FloatValue` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | inherits | parent / interface |
