# AMIAPawn

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines pawn gameplay or editor data and behavior; extends pawn.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPawn">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAPawn : public APawn
```

## Inheritance and interfaces

- `APawn` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnPostInitializeComponents](#fn-onpostinitializecomponents) | Blueprint implementation event; callable |

<a id="fn-onpostinitializecomponents"></a>
### OnPostInitializeComponents


<!-- auto-summary:methods:OnPostInitializeComponents -->

> **Summary.** Handles the post initialize components event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnPostInitializeComponents();
```

**Target:** a live `AMIAPawn` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
