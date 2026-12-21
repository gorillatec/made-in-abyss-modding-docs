# UMIAGA_Player_ClimbBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player climb behavior and data; extends ga player base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_ClimbBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_ClimbBase : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTick](#fn-ontick) | callable |
| [OnExpiredWaitTime](#fn-onexpiredwaittime) | callable |
| [ClimbMoveStart](#fn-climbmovestart) | callable |
| [ChangeMoveMotion](#fn-changemovemotion) | callable |
| [BP_StartMoveTo](#fn-bp_startmoveto) | Blueprint implementation event; callable |
| [BP_StartInterpTo](#fn-bp_startinterpto) | Blueprint implementation event; callable |
| [BP_OnClimbSlipping_Start](#fn-bp_onclimbslipping_start) | Blueprint implementation event; callable |
| [BP_OnClimbSlipping_End](#fn-bp_onclimbslipping_end) | Blueprint implementation event; callable |
| [BP_OnClimbMoveStarted](#fn-bp_onclimbmovestarted) | Blueprint implementation event; callable |

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Handles the tick event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_ClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onexpiredwaittime"></a>
### OnExpiredWaitTime


<!-- auto-summary:methods:OnExpiredWaitTime -->

> **Summary.** Handles the expired wait time event.

```cpp
UFUNCTION(BlueprintCallable)
void OnExpiredWaitTime();
```

**Target:** a live `UMIAGA_Player_ClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-climbmovestart"></a>
### ClimbMoveStart


<!-- auto-summary:methods:ClimbMoveStart -->

> **Summary.** Performs climb move start using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void ClimbMoveStart();
```

**Target:** a live `UMIAGA_Player_ClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changemovemotion"></a>
### ChangeMoveMotion


<!-- auto-summary:methods:ChangeMoveMotion -->

> **Summary.** Changes move motion from supplied input.

```cpp
UFUNCTION(BlueprintCallable)
void ChangeMoveMotion();
```

**Target:** a live `UMIAGA_Player_ClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_startmoveto"></a>
### BP_StartMoveTo


<!-- auto-summary:methods:BP_StartMoveTo -->

> **Summary.** Performs Blueprint start move to using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_StartMoveTo();
```

**Target:** a live `UMIAGA_Player_ClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_startinterpto"></a>
### BP_StartInterpTo


<!-- auto-summary:methods:BP_StartInterpTo -->

> **Summary.** Performs Blueprint start interp to using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_StartInterpTo();
```

**Target:** a live `UMIAGA_Player_ClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onclimbslipping_start"></a>
### BP_OnClimbSlipping_Start


<!-- auto-summary:methods:BP_OnClimbSlipping_Start -->

> **Summary.** Performs Blueprint on climb slipping start using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnClimbSlipping_Start();
```

**Target:** a live `UMIAGA_Player_ClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onclimbslipping_end"></a>
### BP_OnClimbSlipping_End


<!-- auto-summary:methods:BP_OnClimbSlipping_End -->

> **Summary.** Performs Blueprint on climb slipping end using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnClimbSlipping_End();
```

**Target:** a live `UMIAGA_Player_ClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onclimbmovestarted"></a>
### BP_OnClimbMoveStarted


<!-- auto-summary:methods:BP_OnClimbMoveStarted -->

> **Summary.** Performs Blueprint on climb move started using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnClimbMoveStarted();
```

**Target:** a live `UMIAGA_Player_ClimbBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefClimbWallComponent


<!-- auto-summary:fields:RefClimbWallComponent -->

> **Summary.** Reference to the ref climb wall component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAClimbWallComponent* RefClimbWallComponent;
```

Connected types: [UMIAClimbWallComponent](MIAClimbWallComponent.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_ClimbWall](MIAGA_Player_ClimbWall.md) | inherits | parent / interface |
| [UMIAGA_Player_MantleMove](MIAGA_Player_MantleMove.md) | inherits | parent / interface |
