# UMIASplineImporterComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds spline importer behavior to its owning actor; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASplineImporterComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASplineImporterComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [BuildSpline](#fn-buildspline) | callable |

<a id="fn-buildspline"></a>
### BuildSpline


<!-- auto-summary:methods:BuildSpline -->

> **Summary.** Has no local gameplay work; the reviewed native body only releases its value arguments.

```cpp
UFUNCTION(BlueprintCallable)
void BuildSpline(USplineComponent* targetSpline, bool bLeaning);
```

**Target:** a live `UMIASplineImporterComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `targetSpline` | Input | `USplineComponent*` | — |
| `bLeaning` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
