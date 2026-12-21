# UMIAChangeMapHelperComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds change map helper behavior to its owning actor; extends gimmick helper component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAChangeMapHelperComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAChangeMapHelperComponent : public UMIAGimmickHelperComponent
```

## Inheritance and interfaces

- [UMIAGimmickHelperComponent](MIAGimmickHelperComponent.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [MoveDecided](#fn-movedecided) | callable |
| [CheckEnteredCollision](#fn-checkenteredcollision) | callable |

<a id="fn-movedecided"></a>
### MoveDecided


<!-- auto-summary:methods:MoveDecided -->

> **Summary.** Moves decided.

```cpp
UFUNCTION(BlueprintCallable)
void MoveDecided();
```

**Target:** a live `UMIAChangeMapHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkenteredcollision"></a>
### CheckEnteredCollision


<!-- auto-summary:methods:CheckEnteredCollision -->

> **Summary.** Slot zero receives input enum 1.

```cpp
UFUNCTION(BlueprintCallable)
bool CheckEnteredCollision(AActor* OtherActor, UPrimitiveComponent* OtherComp);
```

**Target:** a live `UMIAChangeMapHelperComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### HelpText_NextMap


<!-- auto-summary:fields:HelpText_NextMap -->

> **Summary.** Text used for help text next map.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_NextMap;
```

### HelpText_MoveInMap


<!-- auto-summary:fields:HelpText_MoveInMap -->

> **Summary.** Text used for help text move in map.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText HelpText_MoveInMap;
```

### GotoMapNo


<!-- auto-summary:fields:GotoMapNo -->

> **Summary.** Numeric value for goto map no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 GotoMapNo;
```

### GoToMapPoint


<!-- auto-summary:fields:GoToMapPoint -->

> **Summary.** Numeric value for go to map point.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 GoToMapPoint;
```

### bUseMapName


<!-- auto-summary:fields:bUseMapName -->

> **Summary.** Controls whether map name is used.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseMapName;
```

### NextMapNo


<!-- auto-summary:fields:NextMapNo -->

> **Summary.** Numeric value for next map no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 NextMapNo;
```

### NextMapPoint


<!-- auto-summary:fields:NextMapPoint -->

> **Summary.** Numeric value for next map point.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 NextMapPoint;
```

### bIsDecided


<!-- auto-summary:fields:bIsDecided -->

> **Summary.** Indicates whether the object is marked decided.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsDecided;
```

### bIsTravel


<!-- auto-summary:fields:bIsTravel -->

> **Summary.** Indicates whether the object is marked travel.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsTravel;
```

### MapChangeCost


<!-- auto-summary:fields:MapChangeCost -->

> **Summary.** Stored map change cost value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAMapChangeCost MapChangeCost;
```

Connected types: [FMIAMapChangeCost](MIAMapChangeCost.md).
