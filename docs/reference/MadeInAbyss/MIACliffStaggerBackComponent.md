# UMIACliffStaggerBackComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds cliff stagger back behavior to its owning actor; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACliffStaggerBackComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIACliffStaggerBackComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [CheckFloor](#fn-checkfloor) | pure |

<a id="fn-checkfloor"></a>
### CheckFloor


<!-- auto-summary:methods:CheckFloor -->

> **Summary.** Checks floor against current state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CheckFloor() const;
```

**Target:** a live `UMIACliffStaggerBackComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bCliffEdge


<!-- auto-summary:fields:bCliffEdge -->

> **Summary.** Boolean flag for cliff edge.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCliffEdge;
```

### bEnableStaggerBack


<!-- auto-summary:fields:bEnableStaggerBack -->

> **Summary.** Controls whether stagger back is enabled.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEnableStaggerBack;
```

### OnEnterCliffEdgeDelegate


<!-- auto-summary:fields:OnEnterCliffEdgeDelegate -->

> **Summary.** Callback invoked when enter cliff edge delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACliffStaggerBackEnterCliffEdgeDelegate OnEnterCliffEdgeDelegate;
```

Connected types: [FMIACliffStaggerBackEnterCliffEdgeDelegate](MIACliffStaggerBackEnterCliffEdgeDelegateDelegate.md).

### OnLeaveCliffEdgeDelegate


<!-- auto-summary:fields:OnLeaveCliffEdgeDelegate -->

> **Summary.** Callback invoked when leave cliff edge delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACliffStaggerBackVoidDelegate OnLeaveCliffEdgeDelegate;
```

Connected types: [FMIACliffStaggerBackVoidDelegate](MIACliffStaggerBackVoidDelegateDelegate.md).

### DetectCliffEdge_ForwardLength1


<!-- auto-summary:fields:DetectCliffEdge_ForwardLength1 -->

> **Summary.** Numeric value for detect cliff edge forward length1.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetectCliffEdge_ForwardLength1;
```

### DetectCliffEdge_ForwardLength2


<!-- auto-summary:fields:DetectCliffEdge_ForwardLength2 -->

> **Summary.** Numeric value for detect cliff edge forward length2.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetectCliffEdge_ForwardLength2;
```

### DetectCliffEdge_DownwardLength


<!-- auto-summary:fields:DetectCliffEdge_DownwardLength -->

> **Summary.** Number or size of detect cliff edge downward length.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetectCliffEdge_DownwardLength;
```

### ForwardMove_ForwardLength


<!-- auto-summary:fields:ForwardMove_ForwardLength -->

> **Summary.** Number or size of forward move forward length.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForwardMove_ForwardLength;
```

### ForwardMove_Radius


<!-- auto-summary:fields:ForwardMove_Radius -->

> **Summary.** Spatial limit or size for forward move radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForwardMove_Radius;
```

### DetectWall_ForwardLength


<!-- auto-summary:fields:DetectWall_ForwardLength -->

> **Summary.** Number or size of detect wall forward length.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetectWall_ForwardLength;
```

### DetectWall_DownwardLength


<!-- auto-summary:fields:DetectWall_DownwardLength -->

> **Summary.** Number or size of detect wall downward length.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetectWall_DownwardLength;
```

### DetectWall_Radius


<!-- auto-summary:fields:DetectWall_Radius -->

> **Summary.** Spatial limit or size for detect wall radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetectWall_Radius;
```

### ForwardVectorUsedForCheck


<!-- auto-summary:fields:ForwardVectorUsedForCheck -->

> **Summary.** Vector value for forward vector used for check.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector ForwardVectorUsedForCheck;
```

### RotationUsedForCheck


<!-- auto-summary:fields:RotationUsedForCheck -->

> **Summary.** Rotation value for rotation used for check.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator RotationUsedForCheck;
```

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
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `CliffStaggerBackComponent` |
| [UMIAGA_Player_CliffStaggerBack](MIAGA_Player_CliffStaggerBack.md) | property | `RefCliffStaggerBackComponent` |
| [UMIAGA_Player_LookingDownCliff](MIAGA_Player_LookingDownCliff.md) | property | `RefCliffStaggerBackComponent` |
