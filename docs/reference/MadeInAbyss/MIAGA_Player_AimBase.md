# UMIAGA_Player_AimBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_AimBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_AimBase : public UMIAGA_PlayerBase, public IMIARangedAttackInterface
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)
- [IMIARangedAttackInterface](MIARangedAttackInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateTargetLocation](#fn-updatetargetlocation) | callable |
| [UpdateCrosshair](#fn-updatecrosshair) | callable |
| [OnStateStarted](#fn-onstatestarted) | callable |
| [OnStateEnded](#fn-onstateended) | callable |
| [OnNockedArrow](#fn-onnockedarrow) | callable |
| [OnActionAimStart_End](#fn-onactionaimstart_end) | callable |
| [OnActionAimEnd_End](#fn-onactionaimend_end) | callable |
| [Firing](#fn-firing) | callable |
| [BP_SetCrosshairPredictHit](#fn-bp_setcrosshairpredicthit) | Blueprint implementation event; callable |
| [BP_PlayFireMotion](#fn-bp_playfiremotion) | Blueprint implementation event; callable |
| [BP_OnTick](#fn-bp_ontick) | callable |
| [BP_OnReloadStart](#fn-bp_onreloadstart) | Blueprint implementation event; callable |
| [BP_OnReloadEnd](#fn-bp_onreloadend) | Blueprint implementation event; callable |
| [BP_OnCrosshairStopped](#fn-bp_oncrosshairstopped) | Blueprint implementation event; callable |
| [BP_OnCrosshairMoved](#fn-bp_oncrosshairmoved) | Blueprint implementation event; callable |
| [BP_OnActionAimStart_End](#fn-bp_onactionaimstart_end) | Blueprint implementation event; callable |
| [BP_OnActionAimEnd_End](#fn-bp_onactionaimend_end) | Blueprint implementation event; callable |
| [BP_GetCrosshairSpreadRate](#fn-bp_getcrosshairspreadrate) | Blueprint implementation event; callable |
| [BP_CallCrosshairIncreaseSpread](#fn-bp_callcrosshairincreasespread) | Blueprint implementation event; callable |

<a id="fn-updatetargetlocation"></a>
### UpdateTargetLocation

Header line 88 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void UpdateTargetLocation();
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updatecrosshair"></a>
### UpdateCrosshair

Header line 91 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void UpdateCrosshair(float deltaTime);
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstatestarted"></a>
### OnStateStarted

Header line 94 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnStateStarted(FGameplayTagContainer Tags, FGameplayTagContainer addedTags);
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tags` | Input | `FGameplayTagContainer` | — |
| `addedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstateended"></a>
### OnStateEnded

Header line 97 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnStateEnded(FGameplayTagContainer Tags, FGameplayTagContainer removedTags);
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tags` | Input | `FGameplayTagContainer` | — |
| `removedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onnockedarrow"></a>
### OnNockedArrow

Header line 100 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnNockedArrow();
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onactionaimstart_end"></a>
### OnActionAimStart_End

Header line 103 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnActionAimStart_End();
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onactionaimend_end"></a>
### OnActionAimEnd_End

Header line 106 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnActionAimEnd_End();
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-firing"></a>
### Firing

Header line 109 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void Firing();
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_setcrosshairpredicthit"></a>
### BP_SetCrosshairPredictHit

Header line 112 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_SetCrosshairPredictHit(bool bPredictHit);
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bPredictHit` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_playfiremotion"></a>
### BP_PlayFireMotion

Header line 115 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_PlayFireMotion();
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_ontick"></a>
### BP_OnTick

Header line 118 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool BP_OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onreloadstart"></a>
### BP_OnReloadStart

Header line 121 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnReloadStart();
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onreloadend"></a>
### BP_OnReloadEnd

Header line 124 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnReloadEnd();
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_oncrosshairstopped"></a>
### BP_OnCrosshairStopped

Header line 127 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnCrosshairStopped();
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_oncrosshairmoved"></a>
### BP_OnCrosshairMoved

Header line 130 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnCrosshairMoved();
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onactionaimstart_end"></a>
### BP_OnActionAimStart_End

Header line 133 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnActionAimStart_End();
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onactionaimend_end"></a>
### BP_OnActionAimEnd_End

Header line 136 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnActionAimEnd_End();
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_getcrosshairspreadrate"></a>
### BP_GetCrosshairSpreadRate

Header line 139 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
float BP_GetCrosshairSpreadRate();
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_callcrosshairincreasespread"></a>
### BP_CallCrosshairIncreaseSpread

Header line 142 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_CallCrosshairIncreaseSpread(float increaseAmount);
```

**Target:** a live `UMIAGA_Player_AimBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `increaseAmount` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefWeapon

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAHoldingItem_RangedWeaponBase* RefWeapon;
```

Connected types: [AMIAHoldingItem_RangedWeaponBase](MIAHoldingItem_RangedWeaponBase.md).

### InitialSpeed

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float InitialSpeed;
```

### MinSpreadDegree

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MinSpreadDegree;
```

### MaxSpreadDegree

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxSpreadDegree;
```

### Crosshair_MaxSpreadUnit

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Crosshair_MaxSpreadUnit;
```

### Crosshair_DecreaseSpreadTime

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Crosshair_DecreaseSpreadTime;
```

### CrosshairModifier_InputMove

Header line 36 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CrosshairModifier_InputMove;
```

### CrosshairModifier_TurnAxis

Header line 39 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CrosshairModifier_TurnAxis;
```

### CrosshairModifier_MouseAxis

Header line 42 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CrosshairModifier_MouseAxis;
```

### bAimDownSight

Header line 45 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bAimDownSight;
```

### bEnableCrosshairSpread

Header line 48 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEnableCrosshairSpread;
```

### TargetLocation

Header line 51 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector TargetLocation;
```

### ActualTargetLocation

Header line 54 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector ActualTargetLocation;
```

### PredictHitEnemy

Header line 57 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool PredictHitEnemy;
```

### ParabolicHeightOffset

Header line 60 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ParabolicHeightOffset;
```

### DefaultBulletClass

Header line 63 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AMIAProjectileBase> DefaultBulletClass;
```

Connected types: [AMIAProjectileBase](MIAProjectileBase.md).

### AimOffsetCenterLoc

Header line 66 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector AimOffsetCenterLoc;
```

### AimOffsetCenterRot

Header line 69 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetCenterRot;
```

### AimOffsetPitchMinRot

Header line 72 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetPitchMinRot;
```

### AimOffsetPitchMaxRot

Header line 75 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetPitchMaxRot;
```

### bWeaponBrokenEnd

Header line 78 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bWeaponBrokenEnd;
```

### BulletClass

Header line 82 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TSubclassOf<AMIAProjectileBase> BulletClass;
```

Connected types: [AMIAProjectileBase](MIAProjectileBase.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_AimOffsetBase](MIAGA_Player_AimOffsetBase.md) | inherits | parent / interface |
| [UMIAGA_Player_BowAimBase](MIAGA_Player_BowAimBase.md) | inherits | parent / interface |
| [UMIAGA_Player_GunAimBase](MIAGA_Player_GunAimBase.md) | inherits | parent / interface |
