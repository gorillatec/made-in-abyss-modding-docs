# UMIAFacialInstance

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines facial instance gameplay or editor data and behavior.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAFacialInstance">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAFacialInstance : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTimelineFinished](#fn-ontimelinefinished) | callable |
| [OnTimeline](#fn-ontimeline) | callable |
| [OnRepeatTimerEnd](#fn-onrepeattimerend) | callable |

<a id="fn-ontimelinefinished"></a>
### OnTimelineFinished


<!-- auto-summary:methods:OnTimelineFinished -->

> **Summary.** Handles the timeline finished event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTimelineFinished();
```

**Target:** a live `UMIAFacialInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ontimeline"></a>
### OnTimeline


<!-- auto-summary:methods:OnTimeline -->

> **Summary.** Handles the timeline event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTimeline(float Value);
```

**Target:** a live `UMIAFacialInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onrepeattimerend"></a>
### OnRepeatTimerEnd


<!-- auto-summary:methods:OnRepeatTimerEnd -->

> **Summary.** Handles the repeat timer end event.

```cpp
UFUNCTION(BlueprintCallable)
void OnRepeatTimerEnd();
```

**Target:** a live `UMIAFacialInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Timeline


<!-- auto-summary:fields:Timeline -->

> **Summary.** Reference to the timeline object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UTimelineComponent* Timeline;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAFacialManagerComponent](MIAFacialManagerComponent.md) | property | `ActiveInstances` |
