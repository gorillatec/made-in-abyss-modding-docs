# AMIAGameoverLevelCommon

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines gameover level common gameplay or editor data and behavior; extends level script actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGameoverLevelCommon">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAGameoverLevelCommon : public ALevelScriptActor
```

## Inheritance and interfaces

- `ALevelScriptActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UnknownDeath](#fn-unknowndeath) | Blueprint implementation event; callable |
| [PhysiologyDeath](#fn-physiologydeath) | Blueprint implementation event; callable |
| [FallingDeath](#fn-fallingdeath) | Blueprint implementation event; callable |
| [CurseDeath](#fn-cursedeath) | Blueprint implementation event; callable |

<a id="fn-unknowndeath"></a>
### UnknownDeath


<!-- auto-summary:methods:UnknownDeath -->

> **Summary.** Performs unknown death using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void UnknownDeath();
```

**Target:** a live `AMIAGameoverLevelCommon` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-physiologydeath"></a>
### PhysiologyDeath


<!-- auto-summary:methods:PhysiologyDeath -->

> **Summary.** Performs physiology death using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void PhysiologyDeath();
```

**Target:** a live `AMIAGameoverLevelCommon` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-fallingdeath"></a>
### FallingDeath


<!-- auto-summary:methods:FallingDeath -->

> **Summary.** Performs falling death using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void FallingDeath();
```

**Target:** a live `AMIAGameoverLevelCommon` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cursedeath"></a>
### CurseDeath


<!-- auto-summary:methods:CurseDeath -->

> **Summary.** Performs curse death using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void CurseDeath();
```

**Target:** a live `AMIAGameoverLevelCommon` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASingletonObject](MIASingletonObject.md) | property | `GameoverLevelCommon` |
