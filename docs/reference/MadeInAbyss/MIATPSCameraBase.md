# AMIATPSCameraBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 51 · C++ access: `private` · callable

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

Header line 55 · C++ access: `public` · callable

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

Header line 58 · C++ access: `public` · callable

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

Header line 61 · C++ access: `public` · callable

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

Header line 64 · C++ access: `public` · callable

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

Header line 67 · C++ access: `public` · callable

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

Header line 70 · C++ access: `public` · callable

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

Header line 74 · C++ access: `private` · callable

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

Header line 78 · C++ access: `public` · callable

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

Header line 81 · C++ access: `public` · callable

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

Header line 84 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 87 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 90 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 93 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 96 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 99 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UArrowComponent* ArrowComponent;
```

### SpringArmComponent

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIASpringArmComponent* SpringArmComponent;
```

Connected types: [UMIASpringArmComponent](MIASpringArmComponent.md).

### CameraComponent

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UCameraComponent* CameraComponent;
```

### SplineComponent

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USplineComponent* SplineComponent;
```

### DelayParamSet

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIACameraDelayParamSet* DelayParamSet;
```

Connected types: [UMIACameraDelayParamSet](MIACameraDelayParamSet.md).

### ClimbingStartInterpTime

Header line 36 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ClimbingStartInterpTime;
```

### CameraParams

Header line 39 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FGameplayTag, FMIACameraParam> CameraParams;
```

Connected types: [FMIACameraParam](MIACameraParam.md).

### FollowCameraParam

Header line 42 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACameraParam FollowCameraParam;
```

Connected types: [FMIACameraParam](MIACameraParam.md).

### PostprocessMaterialInfos

Header line 45 · C++ `public` · read/write in Blueprint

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
