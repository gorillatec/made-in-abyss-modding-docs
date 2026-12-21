# UMIAGA_RegRope_MoveToNavMesh

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_RegRope_MoveToNavMesh">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_RegRope_MoveToNavMesh : public UMIAGA_AISupporterBase
```

## Inheritance and interfaces

- [UMIAGA_AISupporterBase](MIAGA_AISupporterBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [PhaseMoveTo_OnFinished](#fn-phasemoveto_onfinished) | callable |
| [PhaseMoveTo_OnFailed](#fn-phasemoveto_onfailed) | callable |
| [PhaseMoveTo_OnAlmostArrived](#fn-phasemoveto_onalmostarrived) | callable |

<a id="fn-phasemoveto_onfinished"></a>
### PhaseMoveTo_OnFinished

Header line 13 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhaseMoveTo_OnFinished();
```

**Target:** a live `UMIAGA_RegRope_MoveToNavMesh` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-phasemoveto_onfailed"></a>
### PhaseMoveTo_OnFailed

Header line 16 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhaseMoveTo_OnFailed();
```

**Target:** a live `UMIAGA_RegRope_MoveToNavMesh` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-phasemoveto_onalmostarrived"></a>
### PhaseMoveTo_OnAlmostArrived

Header line 19 · C++ access: `protected` · callable

```cpp
UFUNCTION(BlueprintCallable)
void PhaseMoveTo_OnAlmostArrived();
```

**Target:** a live `UMIAGA_RegRope_MoveToNavMesh` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
