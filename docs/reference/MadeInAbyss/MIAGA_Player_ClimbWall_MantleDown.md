# UMIAGA_Player_ClimbWall_MantleDown

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ga player climb wall mantle.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_ClimbWall_MantleDown">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_ClimbWall_MantleDown : public UMIAGA_Player_ClimbWall_Mantle
```

## Inheritance and interfaces

- [UMIAGA_Player_ClimbWall_Mantle](MIAGA_Player_ClimbWall_Mantle.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnMoveToFinished](#fn-onmovetofinished) | callable |
| [OnMoveToFailed](#fn-onmovetofailed) | callable |
| [OnMontageFinished](#fn-onmontagefinished) | callable |
| [OnMontageFailed](#fn-onmontagefailed) | callable |

<a id="fn-onmovetofinished"></a>
### OnMoveToFinished


<!-- auto-summary:methods:OnMoveToFinished -->

> **Summary.** Handles the move to finished event.

```cpp
UFUNCTION(BlueprintCallable)
void OnMoveToFinished();
```

**Target:** a live `UMIAGA_Player_ClimbWall_MantleDown` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmovetofailed"></a>
### OnMoveToFailed


<!-- auto-summary:methods:OnMoveToFailed -->

> **Summary.** Handles the move to failed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnMoveToFailed();
```

**Target:** a live `UMIAGA_Player_ClimbWall_MantleDown` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmontagefinished"></a>
### OnMontageFinished


<!-- auto-summary:methods:OnMontageFinished -->

> **Summary.** Handles the montage finished event.

```cpp
UFUNCTION(BlueprintCallable)
void OnMontageFinished();
```

**Target:** a live `UMIAGA_Player_ClimbWall_MantleDown` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmontagefailed"></a>
### OnMontageFailed


<!-- auto-summary:methods:OnMontageFailed -->

> **Summary.** Handles the montage failed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnMontageFailed();
```

**Target:** a live `UMIAGA_Player_ClimbWall_MantleDown` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
