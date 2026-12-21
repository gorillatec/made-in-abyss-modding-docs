# UMIAClimbWallComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 101 · C++ access: `public` · callable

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

Header line 104 · C++ access: `public` · callable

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

Header line 107 · C++ access: `public` · callable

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

Header line 110 · C++ access: `public` · callable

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

Header line 113 · C++ access: `public` · callable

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

Header line 116 · C++ access: `public` · pure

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

Header line 119 · C++ access: `public` · pure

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

Header line 122 · C++ access: `public` · callable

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

Header line 125 · C++ access: `public` · callable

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

Header line 128 · C++ access: `public` · callable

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

Header line 131 · C++ access: `public` · callable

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

Header line 134 · C++ access: `public` · callable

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

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TopOffsetZ;
```

### BottomOffsetZ

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BottomOffsetZ;
```

### ReachHandOffsetY

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ReachHandOffsetY;
```

### ReachHandOffsetZ

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ReachHandOffsetZ;
```

### SlippingCheckOffsetY

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SlippingCheckOffsetY;
```

### CapsuleRadius

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CapsuleRadius;
```

### OnBeginFaceWallDelegate

Header line 36 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnBeginFaceWallDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnEndFaceWallDelegate

Header line 39 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnEndFaceWallDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnEnterLedgeDelegate

Header line 42 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnEnterLedgeDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnLeftLedgeDelegate

Header line 45 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnLeftLedgeDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnClimbingStartDelegate

Header line 48 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnClimbingStartDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnClimbingEndDelegate

Header line 51 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnClimbingEndDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnReachedBottomDelegate

Header line 54 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallReachedBottomDelegate OnReachedBottomDelegate;
```

Connected types: [FMIAClimbWallReachedBottomDelegate](MIAClimbWallReachedBottomDelegateDelegate.md).

### OnLeftBottomDelegate

Header line 57 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnLeftBottomDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnSlippedDelegate

Header line 60 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnSlippedDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnStartMantleUpDelegate

Header line 63 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnStartMantleUpDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnStartMantleDownDelegate

Header line 66 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnStartMantleDownDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnPlayClimbMantleDownMontageDelegate

Header line 69 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnPlayClimbMantleDownMontageDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### OnStartMantleMoveDelegate

Header line 72 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAClimbWallVoidDelegate OnStartMantleMoveDelegate;
```

Connected types: [FMIAClimbWallVoidDelegate](MIAClimbWallVoidDelegateDelegate.md).

### ClimbStartLocation

Header line 75 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector ClimbStartLocation;
```

### ClimbStartRotation

Header line 78 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator ClimbStartRotation;
```

### ClimbWallNormal

Header line 81 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector ClimbWallNormal;
```

### MantleTargetLocation

Header line 84 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector MantleTargetLocation;
```

### MantleTargetRotation

Header line 87 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator MantleTargetRotation;
```

### bNeedMoveTo

Header line 90 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNeedMoveTo;
```

### bApproachBottom

Header line 93 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bApproachBottom;
```

### bHoldForwardInput

Header line 96 · C++ `public` · read/write in Blueprint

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
