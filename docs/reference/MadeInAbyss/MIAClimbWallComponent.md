# UMIAClimbWallComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds climb wall behavior to its owning actor; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAClimbWallComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAClimbWallComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnOwnerCapsuleEndOverlap](#fn-onownercapsuleendoverlap) | callable |
| [OnOwnerCapsuleBeginOverlap](#fn-onownercapsulebeginoverlap) | callable |
| [OnMantleMoveEnd](#fn-onmantlemoveend) | callable |
| [OnClimbMoveStart](#fn-onclimbmovestart) | callable |
| [OnClimbMove](#fn-onclimbmove) | callable |
| [IsLedge](#fn-isledge) | pure |
| [IsFrontFacingWall](#fn-isfrontfacingwall) | pure |
| [CheckSlip](#fn-checkslip) | callable |
| [CheckMantleUp](#fn-checkmantleup) | callable |
| [BroadcastOnPlayClimbMantleDownMontage](#fn-broadcastonplayclimbmantledownmontage) | callable |
| [BroadcastClimbingStart](#fn-broadcastclimbingstart) | callable |
| [BroadcastClimbingEnd](#fn-broadcastclimbingend) | callable |

<a id="fn-onownercapsuleendoverlap"></a>
### OnOwnerCapsuleEndOverlap


<!-- auto-summary:methods:OnOwnerCapsuleEndOverlap -->

> **Summary.** Handles the owner capsule end overlap event.

```cpp
UFUNCTION(BlueprintCallable)
void OnOwnerCapsuleEndOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex);
```

**Target:** a live `UMIAClimbWallComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedComponent` | Input | `UPrimitiveComponent*` | — |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| `OtherBodyIndex` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onownercapsulebeginoverlap"></a>
### OnOwnerCapsuleBeginOverlap


<!-- auto-summary:methods:OnOwnerCapsuleBeginOverlap -->

> **Summary.** Handles the owner capsule begin overlap event.

```cpp
UFUNCTION(BlueprintCallable)
void OnOwnerCapsuleBeginOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult);
```

**Target:** a live `UMIAClimbWallComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedComponent` | Input | `UPrimitiveComponent*` | — |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| `OtherBodyIndex` | Input | `int32` | — |
| `bFromSweep` | Input | `bool` | — |
| `SweepResult` | Input | `const FHitResult&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmantlemoveend"></a>
### OnMantleMoveEnd


<!-- auto-summary:methods:OnMantleMoveEnd -->

> **Summary.** Handles the mantle move end event.

```cpp
UFUNCTION(BlueprintCallable)
void OnMantleMoveEnd();
```

**Target:** a live `UMIAClimbWallComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onclimbmovestart"></a>
### OnClimbMoveStart


<!-- auto-summary:methods:OnClimbMoveStart -->

> **Summary.** Handles the climb move start event.

```cpp
UFUNCTION(BlueprintCallable)
void OnClimbMoveStart();
```

**Target:** a live `UMIAClimbWallComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onclimbmove"></a>
### OnClimbMove


<!-- auto-summary:methods:OnClimbMove -->

> **Summary.** Handles the climb move event.

```cpp
UFUNCTION(BlueprintCallable)
void OnClimbMove();
```

**Target:** a live `UMIAClimbWallComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isledge"></a>
### IsLedge


<!-- auto-summary:methods:IsLedge -->

> **Summary.** Reports whether ledge is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsLedge() const;
```

**Target:** a live `UMIAClimbWallComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isfrontfacingwall"></a>
### IsFrontFacingWall


<!-- auto-summary:methods:IsFrontFacingWall -->

> **Summary.** Reports whether front facing wall is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsFrontFacingWall() const;
```

**Target:** a live `UMIAClimbWallComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkslip"></a>
### CheckSlip


<!-- auto-summary:methods:CheckSlip -->

> **Summary.** Checks slip against current state.

```cpp
UFUNCTION(BlueprintCallable)
bool CheckSlip(bool bForDyno);
```

**Target:** a live `UMIAClimbWallComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bForDyno` | Input | `bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkmantleup"></a>
### CheckMantleUp


<!-- auto-summary:methods:CheckMantleUp -->

> **Summary.** Checks mantle up against current state.

```cpp
UFUNCTION(BlueprintCallable)
bool CheckMantleUp(bool bForDyno);
```

**Target:** a live `UMIAClimbWallComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bForDyno` | Input | `bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-broadcastonplayclimbmantledownmontage"></a>
### BroadcastOnPlayClimbMantleDownMontage


<!-- auto-summary:methods:BroadcastOnPlayClimbMantleDownMontage -->

> **Summary.** Performs broadcast on play climb mantle down montage using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void BroadcastOnPlayClimbMantleDownMontage();
```

**Target:** a live `UMIAClimbWallComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-broadcastclimbingstart"></a>
### BroadcastClimbingStart


<!-- auto-summary:methods:BroadcastClimbingStart -->

> **Summary.** Performs broadcast climbing start using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void BroadcastClimbingStart();
```

**Target:** a live `UMIAClimbWallComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-broadcastclimbingend"></a>
### BroadcastClimbingEnd


<!-- auto-summary:methods:BroadcastClimbingEnd -->

> **Summary.** Performs broadcast climbing end using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void BroadcastClimbingEnd();
```

**Target:** a live `UMIAClimbWallComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### TopOffsetZ


<!-- auto-summary:fields:TopOffsetZ -->

> **Summary.** Numeric value for top offset z.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TopOffsetZ;
```

### BottomOffsetZ


<!-- auto-summary:fields:BottomOffsetZ -->

> **Summary.** Numeric value for bottom offset z.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BottomOffsetZ;
```

### ReachHandOffsetY


<!-- auto-summary:fields:ReachHandOffsetY -->

> **Summary.** Numeric value for reach hand offset y.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ReachHandOffsetY;
```

### ReachHandOffsetZ


<!-- auto-summary:fields:ReachHandOffsetZ -->

> **Summary.** Numeric value for reach hand offset z.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ReachHandOffsetZ;
```

### SlippingCheckOffsetY


<!-- auto-summary:fields:SlippingCheckOffsetY -->

> **Summary.** Numeric value for slipping check offset y.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SlippingCheckOffsetY;
```

### CapsuleRadius


<!-- auto-summary:fields:CapsuleRadius -->

> **Summary.** Spatial limit or size for capsule radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CapsuleRadius;
```

### OnBeginFaceWallDelegate


<!-- auto-summary:fields:OnBeginFaceWallDelegate -->

> **Summary.** Callback invoked when begin face wall delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnBeginFaceWallDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnEndFaceWallDelegate


<!-- auto-summary:fields:OnEndFaceWallDelegate -->

> **Summary.** Callback invoked when end face wall delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnEndFaceWallDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnEnterLedgeDelegate


<!-- auto-summary:fields:OnEnterLedgeDelegate -->

> **Summary.** Callback invoked when enter ledge delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnEnterLedgeDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnLeftLedgeDelegate


<!-- auto-summary:fields:OnLeftLedgeDelegate -->

> **Summary.** Callback invoked when left ledge delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnLeftLedgeDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnClimbingStartDelegate


<!-- auto-summary:fields:OnClimbingStartDelegate -->

> **Summary.** Callback invoked when climbing start delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnClimbingStartDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnClimbingEndDelegate


<!-- auto-summary:fields:OnClimbingEndDelegate -->

> **Summary.** Callback invoked when climbing end delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnClimbingEndDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnReachedBottomDelegate


<!-- auto-summary:fields:OnReachedBottomDelegate -->

> **Summary.** Callback invoked when reached bottom delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallReachedBottomDelegate OnReachedBottomDelegate;
```

Connected types: [FMIAClimbWallReachedBottomDelegate](MIAClimbWallReachedBottomDelegateDelegate.md).

### OnLeftBottomDelegate


<!-- auto-summary:fields:OnLeftBottomDelegate -->

> **Summary.** Callback invoked when left bottom delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnLeftBottomDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnSlippedDelegate


<!-- auto-summary:fields:OnSlippedDelegate -->

> **Summary.** Callback invoked when slipped delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnSlippedDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnStartMantleUpDelegate


<!-- auto-summary:fields:OnStartMantleUpDelegate -->

> **Summary.** Callback invoked when start mantle up delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnStartMantleUpDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnStartMantleDownDelegate


<!-- auto-summary:fields:OnStartMantleDownDelegate -->

> **Summary.** Callback invoked when start mantle down delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnStartMantleDownDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnPlayClimbMantleDownMontageDelegate


<!-- auto-summary:fields:OnPlayClimbMantleDownMontageDelegate -->

> **Summary.** Callback invoked when play climb mantle down montage delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnPlayClimbMantleDownMontageDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnStartMantleMoveDelegate


<!-- auto-summary:fields:OnStartMantleMoveDelegate -->

> **Summary.** Callback invoked when start mantle move delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnStartMantleMoveDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### ClimbStartLocation


<!-- auto-summary:fields:ClimbStartLocation -->

> **Summary.** Spatial value for climb start location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector ClimbStartLocation;
```

### ClimbStartRotation


<!-- auto-summary:fields:ClimbStartRotation -->

> **Summary.** Spatial value for climb start rotation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator ClimbStartRotation;
```

### ClimbWallNormal


<!-- auto-summary:fields:ClimbWallNormal -->

> **Summary.** Vector value for climb wall normal.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector ClimbWallNormal;
```

### MantleTargetLocation


<!-- auto-summary:fields:MantleTargetLocation -->

> **Summary.** Spatial value for mantle target location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector MantleTargetLocation;
```

### MantleTargetRotation


<!-- auto-summary:fields:MantleTargetRotation -->

> **Summary.** Spatial value for mantle target rotation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator MantleTargetRotation;
```

### bNeedMoveTo


<!-- auto-summary:fields:bNeedMoveTo -->

> **Summary.** Boolean flag for need move to.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNeedMoveTo;
```

### bApproachBottom


<!-- auto-summary:fields:bApproachBottom -->

> **Summary.** Boolean flag for approach bottom.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bApproachBottom;
```

### bHoldForwardInput


<!-- auto-summary:fields:bHoldForwardInput -->

> **Summary.** Boolean flag for hold forward input.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bHoldForwardInput;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `ClimbWallComponent` |
| [UMIACliffStaggerBackComponent](MIACliffStaggerBackComponent.md) | property | `RefClimbWallComponent` |
| [UMIAGA_Player_ClimbBase](MIAGA_Player_ClimbBase.md) | property | `RefClimbWallComponent` |
| [UMIAGA_Player_ClimbWall_Dyno](MIAGA_Player_ClimbWall_Dyno.md) | property | `RefClimbWallComponent` |
| [UMIAGA_Player_ClimbWall_Mantle](MIAGA_Player_ClimbWall_Mantle.md) | property | `RefClimbWallComponent` |
| [UMIAGA_Player_RopeClimbBase](MIAGA_Player_RopeClimbBase.md) | property | `RefClimbWallComponent` |
| [UMIAPlayerInterface](MIAPlayerInterface.md) | returns | [GetClimbWallComponent](MIAPlayerInterface.md#fn-getclimbwallcomponent) |
