# UMIACableComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds cable behavior to its owning actor; extends cable component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACableComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIACableComponent : public UCableComponent
```

## Inheritance and interfaces

- `UCableComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [InitPosition](#fn-initposition) | callable |
| [AttractCable](#fn-attractcable) | callable |

<a id="fn-initposition"></a>
### InitPosition


<!-- auto-summary:methods:InitPosition -->

> **Summary.** Initializes position data.

```cpp
UFUNCTION(BlueprintCallable)
void InitPosition(const FVector& StartPos, const FVector& EndPos);
```

**Target:** a live `UMIACableComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `StartPos` | Input | `const FVector&` | — |
| `EndPos` | Input | `const FVector&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-attractcable"></a>
### AttractCable


<!-- auto-summary:methods:AttractCable -->

> **Summary.** Performs attract cable using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void AttractCable(const FVector& Loc);
```

**Target:** a live `UMIACableComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Loc` | Input | `const FVector&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### CableDamping


<!-- auto-summary:fields:CableDamping -->

> **Summary.** Numeric value for cable damping.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CableDamping;
```

### UVOffset


<!-- auto-summary:fields:UVOffset -->

> **Summary.** Spatial value for uv offset.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D UVOffset;
```

### bHangActor


<!-- auto-summary:fields:bHangActor -->

> **Summary.** Boolean flag for hang actor.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bHangActor;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAHoldingItem_FishingRodBase](MIAHoldingItem_FishingRodBase.md) | property | `FishingLineFloatHook` |
| [AMIAHoldingItem_FishingRodBase](MIAHoldingItem_FishingRodBase.md) | property | `FishingLineForPiranha` |
| [AMIAHoldingItem_FishingRodBase](MIAHoldingItem_FishingRodBase.md) | property | `FishingLineForPiranhaFloat` |
| [AMIAHoldingItem_FishingRodBase](MIAHoldingItem_FishingRodBase.md) | property | `FishingLineHandFloat` |
| [AMIAHoldingItem_FishingRodBase](MIAHoldingItem_FishingRodBase.md) | property | `FishingLineTopFloat` |
| [AMIAHoldingItem_FishingRodBase](MIAHoldingItem_FishingRodBase.md) | property | `FishingLineTopHand` |
| [AMIARegRope](MIARegRope.md) | property | `Wire` |
| [AMIARopeBase](MIARopeBase.md) | Input | [GetStartEndLocation / cable](MIARopeBase.md#fn-getstartendlocation) |
| [AMIARopeBase](MIARopeBase.md) | Input | [SetProperLength / cable](MIARopeBase.md#fn-setproperlength) |
| [AMIARopeBase](MIARopeBase.md) | property | `AttachDummyRope` |
| [AMIARopeBase](MIARopeBase.md) | property | `CableFirst` |
| [AMIARopeBase](MIARopeBase.md) | property | `CableMiddle` |
| [AMIARopeBase](MIARopeBase.md) | property | `CableSecond` |
| [UMIAKaginematsuHelperComponent](MIAKaginematsuHelperComponent.md) | Input | [BP_InitDummyRope / dummyRope](MIAKaginematsuHelperComponent.md#fn-bp_initdummyrope) |
| [UMIAKaginematsuHelperComponent](MIAKaginematsuHelperComponent.md) | Input | [BP_InitDummyRope / setOnDummyRope](MIAKaginematsuHelperComponent.md#fn-bp_initdummyrope) |
| [UMIAKaginematsuHelperComponent](MIAKaginematsuHelperComponent.md) | property | `RefDummyRope` |
| [UMIAKaginematsuHelperComponent](MIAKaginematsuHelperComponent.md) | property | `RefSetOnDummyRope` |
| [UMIAKaginematsuInterface](MIAKaginematsuInterface.md) | returns | [GetRope](MIAKaginematsuInterface.md#fn-getrope) |
| [UMIARegRopeHelperComponent](MIARegRopeHelperComponent.md) | property | `SpawnedWire` |
