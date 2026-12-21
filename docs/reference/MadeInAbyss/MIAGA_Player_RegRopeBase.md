# UMIAGA_Player_RegRopeBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player reg rope behavior and data.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_RegRopeBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_RegRopeBase : public UMIAGA_Player_RopeClimbBase
```

## Inheritance and interfaces

- [UMIAGA_Player_RopeClimbBase](MIAGA_Player_RopeClimbBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [BP_OnStopped](#fn-bp_onstopped) | Blueprint implementation event; callable |
| [BP_OnMoved](#fn-bp_onmoved) | Blueprint implementation event; callable |

<a id="fn-bp_onstopped"></a>
### BP_OnStopped


<!-- auto-summary:methods:BP_OnStopped -->

> **Summary.** Performs Blueprint on stopped using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnStopped();
```

**Target:** a live `UMIAGA_Player_RegRopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onmoved"></a>
### BP_OnMoved


<!-- auto-summary:methods:BP_OnMoved -->

> **Summary.** Performs Blueprint on moved using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnMoved();
```

**Target:** a live `UMIAGA_Player_RegRopeBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### IdleMoveBS


<!-- auto-summary:fields:IdleMoveBS -->

> **Summary.** Reference to the idle move bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* IdleMoveBS;
```

### MoveSpeed


<!-- auto-summary:fields:MoveSpeed -->

> **Summary.** Rate or multiplier for move speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MoveSpeed;
```

### MaxRegArmLength


<!-- auto-summary:fields:MaxRegArmLength -->

> **Summary.** Number or size of max reg arm length.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxRegArmLength;
```

### StartDistanceTop


<!-- auto-summary:fields:StartDistanceTop -->

> **Summary.** Numeric value for start distance top.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float StartDistanceTop;
```

### StartDistanceBottom


<!-- auto-summary:fields:StartDistanceBottom -->

> **Summary.** Numeric value for start distance bottom.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float StartDistanceBottom;
```

### EndDistanceTop


<!-- auto-summary:fields:EndDistanceTop -->

> **Summary.** Numeric value for end distance top.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float EndDistanceTop;
```

### EndDistanceBottom


<!-- auto-summary:fields:EndDistanceBottom -->

> **Summary.** Numeric value for end distance bottom.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float EndDistanceBottom;
```

### RefReg


<!-- auto-summary:fields:RefReg -->

> **Summary.** Reference to the ref reg object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AMIAAISupporterBase* RefReg;
```

Connected types: [AMIAAISupporterBase](MIAAISupporterBase.md).

### RefRegRopeHelper


<!-- auto-summary:fields:RefRegRopeHelper -->

> **Summary.** Reference to the ref reg rope helper object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UMIARegRopeHelperComponent* RefRegRopeHelper;
```

Connected types: [UMIARegRopeHelperComponent](MIARegRopeHelperComponent.md).
