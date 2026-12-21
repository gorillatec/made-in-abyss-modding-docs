# AMIATPSCameraBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared tps camera behavior and data; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIATPSCameraBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIATPSCameraBase : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnUnPossessed](#fn-onunpossessed) | callable |
| [OnStateStart](#fn-onstatestart) | callable |
| [OnStateLockOn_Start](#fn-onstatelockon_start) | callable |
| [OnStateLockOn_End](#fn-onstatelockon_end) | callable |
| [OnStateEnd](#fn-onstateend) | callable |
| [OnStateAimingOrThrowing_Start](#fn-onstateaimingorthrowing_start) | callable |
| [OnStateAimingOrThrowing_End](#fn-onstateaimingorthrowing_end) | callable |
| [OnPossessed](#fn-onpossessed) | callable |
| [OnPlayClimbMantleDownMontage](#fn-onplayclimbmantledownmontage) | callable |
| [OnClimbingStart](#fn-onclimbingstart) | callable |
| [BP_OnStateThrowing_Start](#fn-bp_onstatethrowing_start) | Blueprint implementation event; callable |
| [BP_OnStateThrowing_End](#fn-bp_onstatethrowing_end) | Blueprint implementation event; callable |
| [BP_OnStateLockOnStart](#fn-bp_onstatelockonstart) | Blueprint implementation event; callable |
| [BP_OnStateLockOnEnd](#fn-bp_onstatelockonend) | Blueprint implementation event; callable |
| [BP_OnStateAiming_Start](#fn-bp_onstateaiming_start) | Blueprint implementation event; callable |
| [BP_OnStateAiming_End](#fn-bp_onstateaiming_end) | Blueprint implementation event; callable |

<a id="fn-onunpossessed"></a>
### OnUnPossessed


<!-- auto-summary:methods:OnUnPossessed -->

> **Summary.** Handles the un possessed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnUnPossessed(APawn* possessedPawn);
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `possessedPawn` | Input | `APawn*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstatestart"></a>
### OnStateStart


<!-- auto-summary:methods:OnStateStart -->

> **Summary.** Handles the state start event.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateStart(FGameplayTagContainer inTags, FGameplayTagContainer inAddedTags);
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inTags` | Input | `FGameplayTagContainer` | — |
| `inAddedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstatelockon_start"></a>
### OnStateLockOn_Start


<!-- auto-summary:methods:OnStateLockOn_Start -->

> **Summary.** Handles the state lock on start event.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateLockOn_Start();
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstatelockon_end"></a>
### OnStateLockOn_End


<!-- auto-summary:methods:OnStateLockOn_End -->

> **Summary.** Handles the state lock on end event.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateLockOn_End();
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstateend"></a>
### OnStateEnd


<!-- auto-summary:methods:OnStateEnd -->

> **Summary.** Handles the state end event.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateEnd(FGameplayTagContainer inTags, FGameplayTagContainer inRemovedTags);
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inTags` | Input | `FGameplayTagContainer` | — |
| `inRemovedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstateaimingorthrowing_start"></a>
### OnStateAimingOrThrowing_Start


<!-- auto-summary:methods:OnStateAimingOrThrowing_Start -->

> **Summary.** Handles the state aiming or throwing start event.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateAimingOrThrowing_Start();
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstateaimingorthrowing_end"></a>
### OnStateAimingOrThrowing_End


<!-- auto-summary:methods:OnStateAimingOrThrowing_End -->

> **Summary.** Handles the state aiming or throwing end event.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateAimingOrThrowing_End();
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpossessed"></a>
### OnPossessed


<!-- auto-summary:methods:OnPossessed -->

> **Summary.** Handles the possessed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPossessed(APawn* newPawn);
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `newPawn` | Input | `APawn*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplayclimbmantledownmontage"></a>
### OnPlayClimbMantleDownMontage


<!-- auto-summary:methods:OnPlayClimbMantleDownMontage -->

> **Summary.** Handles the play climb mantle down montage event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayClimbMantleDownMontage();
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onclimbingstart"></a>
### OnClimbingStart


<!-- auto-summary:methods:OnClimbingStart -->

> **Summary.** Handles the climbing start event.

```cpp
UFUNCTION(BlueprintCallable)
void OnClimbingStart();
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onstatethrowing_start"></a>
### BP_OnStateThrowing_Start


<!-- auto-summary:methods:BP_OnStateThrowing_Start -->

> **Summary.** Performs Blueprint on state throwing start using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnStateThrowing_Start();
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onstatethrowing_end"></a>
### BP_OnStateThrowing_End


<!-- auto-summary:methods:BP_OnStateThrowing_End -->

> **Summary.** Performs Blueprint on state throwing end using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnStateThrowing_End();
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onstatelockonstart"></a>
### BP_OnStateLockOnStart


<!-- auto-summary:methods:BP_OnStateLockOnStart -->

> **Summary.** Performs Blueprint on state lock on start using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnStateLockOnStart();
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onstatelockonend"></a>
### BP_OnStateLockOnEnd


<!-- auto-summary:methods:BP_OnStateLockOnEnd -->

> **Summary.** Performs Blueprint on state lock on end using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnStateLockOnEnd();
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onstateaiming_start"></a>
### BP_OnStateAiming_Start


<!-- auto-summary:methods:BP_OnStateAiming_Start -->

> **Summary.** Performs Blueprint on state aiming start using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnStateAiming_Start();
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onstateaiming_end"></a>
### BP_OnStateAiming_End


<!-- auto-summary:methods:BP_OnStateAiming_End -->

> **Summary.** Performs Blueprint on state aiming end using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnStateAiming_End();
```

**Target:** a live `AMIATPSCameraBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ArrowComponent


<!-- auto-summary:fields:ArrowComponent -->

> **Summary.** Reference to the arrow component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UArrowComponent* ArrowComponent;
```

### SpringArmComponent


<!-- auto-summary:fields:SpringArmComponent -->

> **Summary.** Reference to the spring arm component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIASpringArmComponent* SpringArmComponent;
```

Connected types: [UMIASpringArmComponent](MIASpringArmComponent.md).

### CameraComponent


<!-- auto-summary:fields:CameraComponent -->

> **Summary.** Reference to the camera component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UCameraComponent* CameraComponent;
```

### SplineComponent


<!-- auto-summary:fields:SplineComponent -->

> **Summary.** Reference to the spline component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USplineComponent* SplineComponent;
```

### DelayParamSet


<!-- auto-summary:fields:DelayParamSet -->

> **Summary.** Reference to the delay param set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIACameraDelayParamSet* DelayParamSet;
```

Connected types: [UMIACameraDelayParamSet](MIACameraDelayParamSet.md).

### ClimbingStartInterpTime


<!-- auto-summary:fields:ClimbingStartInterpTime -->

> **Summary.** Timing value for climbing start interp time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ClimbingStartInterpTime;
```

### CameraParams


<!-- auto-summary:fields:CameraParams -->

> **Summary.** Lookup table for camera params.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FGameplayTag, FMIACameraParam> CameraParams;
```

Connected types: [FMIACameraParam](MIACameraParam.md).

### FollowCameraParam


<!-- auto-summary:fields:FollowCameraParam -->

> **Summary.** Stored follow camera param value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACameraParam FollowCameraParam;
```

Connected types: [FMIACameraParam](MIACameraParam.md).

### PostprocessMaterialInfos


<!-- auto-summary:fields:PostprocessMaterialInfos -->

> **Summary.** Collection of postprocess material infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPostprocessMaterialInfo> PostprocessMaterialInfos;
```

Connected types: [FMIAPostprocessMaterialInfo](MIAPostprocessMaterialInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_PlayerBase](MIAGA_PlayerBase.md) | property | `RefPostprocessCamera` |
| [UMIAGA_Player_Cooking](MIAGA_Player_Cooking.md) | property | `RefCamera` |
| [UMIAGA_Player_EnemyWatchingBase](MIAGA_Player_EnemyWatchingBase.md) | property | `RefCamera` |
