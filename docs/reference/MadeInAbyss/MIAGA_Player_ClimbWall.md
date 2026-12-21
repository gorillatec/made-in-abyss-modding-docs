# UMIAGA_Player_ClimbWall

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ga player climb wall.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_ClimbWall">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_ClimbWall : public UMIAGA_Player_ClimbBase
```

## Inheritance and interfaces

- [UMIAGA_Player_ClimbBase](MIAGA_Player_ClimbBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnStartMantleUp](#fn-onstartmantleup) | callable |
| [OnStartMantleDown](#fn-onstartmantledown) | callable |
| [OnSlipped](#fn-onslipped) | callable |
| [OnReachedBottom](#fn-onreachedbottom) | callable |
| [OnMoveToFinished](#fn-onmovetofinished) | callable |
| [OnMoveToAlmostArrived](#fn-onmovetoalmostarrived) | callable |
| [OnLeftBottom](#fn-onleftbottom) | callable |
| [OnAttachedHoldingItem](#fn-onattachedholdingitem) | callable |
| [BP_OnAttachedHoldingItem](#fn-bp_onattachedholdingitem) | Blueprint implementation event; callable |

<a id="fn-onstartmantleup"></a>
### OnStartMantleUp


<!-- auto-summary:methods:OnStartMantleUp -->

> **Summary.** Handles the start mantle up event.

```cpp
UFUNCTION(BlueprintCallable)
void OnStartMantleUp();
```

**Target:** a live `UMIAGA_Player_ClimbWall` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstartmantledown"></a>
### OnStartMantleDown


<!-- auto-summary:methods:OnStartMantleDown -->

> **Summary.** Handles the start mantle down event.

```cpp
UFUNCTION(BlueprintCallable)
void OnStartMantleDown();
```

**Target:** a live `UMIAGA_Player_ClimbWall` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onslipped"></a>
### OnSlipped


<!-- auto-summary:methods:OnSlipped -->

> **Summary.** Handles the slipped event.

```cpp
UFUNCTION(BlueprintCallable)
void OnSlipped();
```

**Target:** a live `UMIAGA_Player_ClimbWall` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onreachedbottom"></a>
### OnReachedBottom


<!-- auto-summary:methods:OnReachedBottom -->

> **Summary.** Handles the reached bottom event.

```cpp
UFUNCTION(BlueprintCallable)
void OnReachedBottom(int32 floorType);
```

**Target:** a live `UMIAGA_Player_ClimbWall` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `floorType` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmovetofinished"></a>
### OnMoveToFinished


<!-- auto-summary:methods:OnMoveToFinished -->

> **Summary.** Handles the move to finished event.

```cpp
UFUNCTION(BlueprintCallable)
void OnMoveToFinished();
```

**Target:** a live `UMIAGA_Player_ClimbWall` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmovetoalmostarrived"></a>
### OnMoveToAlmostArrived


<!-- auto-summary:methods:OnMoveToAlmostArrived -->

> **Summary.** Handles the move to almost arrived event.

```cpp
UFUNCTION(BlueprintCallable)
void OnMoveToAlmostArrived();
```

**Target:** a live `UMIAGA_Player_ClimbWall` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onleftbottom"></a>
### OnLeftBottom


<!-- auto-summary:methods:OnLeftBottom -->

> **Summary.** Handles the left bottom event.

```cpp
UFUNCTION(BlueprintCallable)
void OnLeftBottom();
```

**Target:** a live `UMIAGA_Player_ClimbWall` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onattachedholdingitem"></a>
### OnAttachedHoldingItem


<!-- auto-summary:methods:OnAttachedHoldingItem -->

> **Summary.** Handles the attached holding item event.

```cpp
UFUNCTION(BlueprintCallable)
void OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo);
```

**Target:** a live `UMIAGA_Player_ClimbWall` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `currentItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |
| `prevItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onattachedholdingitem"></a>
### BP_OnAttachedHoldingItem


<!-- auto-summary:methods:BP_OnAttachedHoldingItem -->

> **Summary.** Performs Blueprint on attached holding item using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo);
```

**Target:** a live `UMIAGA_Player_ClimbWall` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `currentItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### FallDamageCorrectNorm


<!-- auto-summary:fields:FallDamageCorrectNorm -->

> **Summary.** Numeric value for fall damage correct norm.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FallDamageCorrectNorm;
```

### FallDamageCorrectExponent


<!-- auto-summary:fields:FallDamageCorrectExponent -->

> **Summary.** Numeric value for fall damage correct exponent.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FallDamageCorrectExponent;
```
