# AMIAGameoverLevelUnique

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines gameover level unique gameplay or editor data and behavior; extends level script actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGameoverLevelUnique">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAGameoverLevelUnique : public ALevelScriptActor
```

## Inheritance and interfaces

- `ALevelScriptActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [GimmickDeath](#fn-gimmickdeath) | Blueprint implementation event; callable |
| [EnemyDeath](#fn-enemydeath) | Blueprint implementation event; callable |

<a id="fn-gimmickdeath"></a>
### GimmickDeath


<!-- auto-summary:methods:GimmickDeath -->

> **Summary.** Performs gimmick death using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void GimmickDeath(int32 ID);
```

**Target:** a live `AMIAGameoverLevelUnique` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enemydeath"></a>
### EnemyDeath


<!-- auto-summary:methods:EnemyDeath -->

> **Summary.** Performs enemy death using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void EnemyDeath(int32 ID);
```

**Target:** a live `AMIAGameoverLevelUnique` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASingletonObject](MIASingletonObject.md) | property | `GameoverLevelUnique` |
