# UMIAGA_Player_LockOn

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ga player lock on.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_LockOn">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_LockOn : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [RightTarget](#fn-righttarget) | callable |
| [OnTick](#fn-ontick) | callable |
| [OnAttachedHoldingItem](#fn-onattachedholdingitem) | callable |
| [LeftTarget](#fn-lefttarget) | callable |

<a id="fn-righttarget"></a>
### RightTarget


<!-- auto-summary:methods:RightTarget -->

> **Summary.** Performs right target using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void RightTarget();
```

**Target:** a live `UMIAGA_Player_LockOn` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Handles the tick event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_LockOn` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onattachedholdingitem"></a>
### OnAttachedHoldingItem


<!-- auto-summary:methods:OnAttachedHoldingItem -->

> **Summary.** Handles the attached holding item event.

```cpp
UFUNCTION(BlueprintCallable)
void OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo);
```

**Target:** a live `UMIAGA_Player_LockOn` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `currentItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |
| `prevItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-lefttarget"></a>
### LeftTarget


<!-- auto-summary:methods:LeftTarget -->

> **Summary.** Performs left target using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void LeftTarget();
```

**Target:** a live `UMIAGA_Player_LockOn` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### TargetActor


<!-- auto-summary:fields:TargetActor -->

> **Summary.** Reference to the current target actor.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* TargetActor;
```

### TargetSearchRange


<!-- auto-summary:fields:TargetSearchRange -->

> **Summary.** Spatial limit or size for target search range.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TargetSearchRange;
```

### TargetFOV


<!-- auto-summary:fields:TargetFOV -->

> **Summary.** Numeric value for target field of view.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TargetFOV;
```

### TargetMarkerClass


<!-- auto-summary:fields:TargetMarkerClass -->

> **Summary.** Stored target marker class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UUserWidget> TargetMarkerClass;
```

### TargetMarker


<!-- auto-summary:fields:TargetMarker -->

> **Summary.** Reference to the target marker object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UUserWidget* TargetMarker;
```
