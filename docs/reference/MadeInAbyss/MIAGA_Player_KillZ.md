# UMIAGA_Player_KillZ

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ga player kill z.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_KillZ">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_KillZ : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnExpiredWaitTime](#fn-onexpiredwaittime) | callable |

<a id="fn-onexpiredwaittime"></a>
### OnExpiredWaitTime


<!-- auto-summary:methods:OnExpiredWaitTime -->

> **Summary.** Handles the expired wait time event.

```cpp
UFUNCTION(BlueprintCallable)
void OnExpiredWaitTime();
```

**Target:** a live `UMIAGA_Player_KillZ` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
