# UMIAGA_Player_AimBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player aim behavior and data; extends ga player base.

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


<!-- auto-summary:methods:UpdateTargetLocation -->

> **Summary.** Updates target location from current game state.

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


<!-- auto-summary:methods:UpdateCrosshair -->

> **Summary.** Updates crosshair from current game state.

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


<!-- auto-summary:methods:OnStateStarted -->

> **Summary.** Handles the state started event.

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


<!-- auto-summary:methods:OnStateEnded -->

> **Summary.** Handles the state ended event.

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


<!-- auto-summary:methods:OnNockedArrow -->

> **Summary.** Handles the nocked arrow event.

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


<!-- auto-summary:methods:OnActionAimStart_End -->

> **Summary.** Handles the action aim start end event.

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


<!-- auto-summary:methods:OnActionAimEnd_End -->

> **Summary.** Handles the action aim end end event.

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


<!-- auto-summary:methods:Firing -->

> **Summary.** Performs firing using supplied game state.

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


<!-- auto-summary:methods:BP_SetCrosshairPredictHit -->

> **Summary.** Performs Blueprint set crosshair predict hit using supplied game state.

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


<!-- auto-summary:methods:BP_PlayFireMotion -->

> **Summary.** Performs Blueprint play fire motion using supplied game state.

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


<!-- auto-summary:methods:BP_OnTick -->

> **Summary.** Performs Blueprint on tick using supplied game state.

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


<!-- auto-summary:methods:BP_OnReloadStart -->

> **Summary.** Performs Blueprint on reload start using supplied game state.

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


<!-- auto-summary:methods:BP_OnReloadEnd -->

> **Summary.** Performs Blueprint on reload end using supplied game state.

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


<!-- auto-summary:methods:BP_OnCrosshairStopped -->

> **Summary.** Performs Blueprint on crosshair stopped using supplied game state.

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


<!-- auto-summary:methods:BP_OnCrosshairMoved -->

> **Summary.** Performs Blueprint on crosshair moved using supplied game state.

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


<!-- auto-summary:methods:BP_OnActionAimStart_End -->

> **Summary.** Performs Blueprint on action aim start end using supplied game state.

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


<!-- auto-summary:methods:BP_OnActionAimEnd_End -->

> **Summary.** Performs Blueprint on action aim end end using supplied game state.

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


<!-- auto-summary:methods:BP_GetCrosshairSpreadRate -->

> **Summary.** Performs Blueprint get crosshair spread rate using supplied game state.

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


<!-- auto-summary:methods:BP_CallCrosshairIncreaseSpread -->

> **Summary.** Performs Blueprint call crosshair increase spread using supplied game state.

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


<!-- auto-summary:fields:RefWeapon -->

> **Summary.** Reference to the ref weapon object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAHoldingItem_RangedWeaponBase* RefWeapon;
```

Connected types: [AMIAHoldingItem_RangedWeaponBase](MIAHoldingItem_RangedWeaponBase.md).

### InitialSpeed


<!-- auto-summary:fields:InitialSpeed -->

> **Summary.** Rate or multiplier for initial speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float InitialSpeed;
```

### MinSpreadDegree


<!-- auto-summary:fields:MinSpreadDegree -->

> **Summary.** Numeric value for min spread degree.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MinSpreadDegree;
```

### MaxSpreadDegree


<!-- auto-summary:fields:MaxSpreadDegree -->

> **Summary.** Numeric value for max spread degree.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxSpreadDegree;
```

### Crosshair_MaxSpreadUnit


<!-- auto-summary:fields:Crosshair_MaxSpreadUnit -->

> **Summary.** Numeric value for crosshair max spread unit.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Crosshair_MaxSpreadUnit;
```

### Crosshair_DecreaseSpreadTime


<!-- auto-summary:fields:Crosshair_DecreaseSpreadTime -->

> **Summary.** Timing value for crosshair decrease spread time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Crosshair_DecreaseSpreadTime;
```

### CrosshairModifier_InputMove


<!-- auto-summary:fields:CrosshairModifier_InputMove -->

> **Summary.** Numeric value for crosshair modifier input move.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CrosshairModifier_InputMove;
```

### CrosshairModifier_TurnAxis


<!-- auto-summary:fields:CrosshairModifier_TurnAxis -->

> **Summary.** Numeric value for crosshair modifier turn axis.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CrosshairModifier_TurnAxis;
```

### CrosshairModifier_MouseAxis


<!-- auto-summary:fields:CrosshairModifier_MouseAxis -->

> **Summary.** Numeric value for crosshair modifier mouse axis.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CrosshairModifier_MouseAxis;
```

### bAimDownSight


<!-- auto-summary:fields:bAimDownSight -->

> **Summary.** Boolean flag for aim down sight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bAimDownSight;
```

### bEnableCrosshairSpread


<!-- auto-summary:fields:bEnableCrosshairSpread -->

> **Summary.** Controls whether crosshair spread is enabled.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEnableCrosshairSpread;
```

### TargetLocation


<!-- auto-summary:fields:TargetLocation -->

> **Summary.** Spatial value for target location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector TargetLocation;
```

### ActualTargetLocation


<!-- auto-summary:fields:ActualTargetLocation -->

> **Summary.** Spatial value for actual target location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector ActualTargetLocation;
```

### PredictHitEnemy


<!-- auto-summary:fields:PredictHitEnemy -->

> **Summary.** Boolean value for predict hit enemy.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool PredictHitEnemy;
```

### ParabolicHeightOffset


<!-- auto-summary:fields:ParabolicHeightOffset -->

> **Summary.** Spatial value for parabolic height offset.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ParabolicHeightOffset;
```

### DefaultBulletClass


<!-- auto-summary:fields:DefaultBulletClass -->

> **Summary.** Stored default bullet class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AMIAProjectileBase> DefaultBulletClass;
```

Connected types: [AMIAProjectileBase](MIAProjectileBase.md).

### AimOffsetCenterLoc


<!-- auto-summary:fields:AimOffsetCenterLoc -->

> **Summary.** Vector value for aim offset center loc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector AimOffsetCenterLoc;
```

### AimOffsetCenterRot


<!-- auto-summary:fields:AimOffsetCenterRot -->

> **Summary.** Rotation value for aim offset center rot.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetCenterRot;
```

### AimOffsetPitchMinRot


<!-- auto-summary:fields:AimOffsetPitchMinRot -->

> **Summary.** Rotation value for aim offset pitch min rot.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetPitchMinRot;
```

### AimOffsetPitchMaxRot


<!-- auto-summary:fields:AimOffsetPitchMaxRot -->

> **Summary.** Rotation value for aim offset pitch max rot.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AimOffsetPitchMaxRot;
```

### bWeaponBrokenEnd


<!-- auto-summary:fields:bWeaponBrokenEnd -->

> **Summary.** Boolean flag for weapon broken end.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bWeaponBrokenEnd;
```

### BulletClass


<!-- auto-summary:fields:BulletClass -->

> **Summary.** Stored bullet class value.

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
