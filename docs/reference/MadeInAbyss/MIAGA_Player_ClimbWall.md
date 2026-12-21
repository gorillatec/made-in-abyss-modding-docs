# UMIAGA_Player_ClimbWall

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 19 · C++ access: `public` · callable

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

Header line 22 · C++ access: `public` · callable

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

Header line 25 · C++ access: `public` · callable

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

Header line 28 · C++ access: `public` · callable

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

Header line 32 · C++ access: `private` · callable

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

Header line 35 · C++ access: `private` · callable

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

Header line 39 · C++ access: `public` · callable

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

Header line 42 · C++ access: `public` · callable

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

Header line 45 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 11 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FallDamageCorrectNorm;
```

### FallDamageCorrectExponent

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FallDamageCorrectExponent;
```
