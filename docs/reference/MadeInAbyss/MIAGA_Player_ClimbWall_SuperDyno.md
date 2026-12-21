# UMIAGA_Player_ClimbWall_SuperDyno

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ga player climb wall super.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_ClimbWall_SuperDyno">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_ClimbWall_SuperDyno : public UMIAGA_Player_ClimbWall_Dyno
```

## Inheritance and interfaces

- [UMIAGA_Player_ClimbWall_Dyno](MIAGA_Player_ClimbWall_Dyno.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTickSuperDyno](#fn-onticksuperdyno) | callable |

<a id="fn-onticksuperdyno"></a>
### OnTickSuperDyno


<!-- auto-summary:methods:OnTickSuperDyno -->

> **Summary.** Handles the tick super dyno event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTickSuperDyno(float deltaTime);
```

**Target:** a live `UMIAGA_Player_ClimbWall_SuperDyno` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
