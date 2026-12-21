# UMIAGA_PlayerBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga player behavior and data; extends ga seeker base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_PlayerBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_PlayerBase : public UMIAGA_SeekerBase, public IMIAPlayerInterface
```

## Inheritance and interfaces

- [UMIAGA_SeekerBase](MIAGA_SeekerBase.md)
- [IMIAPlayerInterface](MIAPlayerInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTick_UpdateJumpVelocity](#fn-ontick_updatejumpvelocity) | callable |
| [OnSkillStateChanged](#fn-onskillstatechanged) | callable |
| [Internal_OnOpenedRingMenu](#fn-internal_onopenedringmenu) | callable |
| [Internal_OnClosedRingMenu](#fn-internal_onclosedringmenu) | callable |
| [GetSequenceTargetPointTransform](#fn-getsequencetargetpointtransform) | pure |
| [GetReloadMotionPlayRate](#fn-getreloadmotionplayrate) | pure |
| [CheckForwardChargeToTarget](#fn-checkforwardchargetotarget) | callable |

<a id="fn-ontick_updatejumpvelocity"></a>
### OnTick_UpdateJumpVelocity


<!-- auto-summary:methods:OnTick_UpdateJumpVelocity -->

> **Summary.** Airborne input preserves the launch vector XY magnitude.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick_UpdateJumpVelocity(float deltaTime);
```

**Target:** a live `UMIAGA_PlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onskillstatechanged"></a>
### OnSkillStateChanged


<!-- auto-summary:methods:OnSkillStateChanged -->

> **Summary.** Refreshes available ring-item actions after a skill changes.

```cpp
UFUNCTION(BlueprintCallable)
void OnSkillStateChanged(int32 skillId, bool bUnlocked);
```

**Target:** a live `UMIAGA_PlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `skillId` | Input | `int32` | — |
| `bUnlocked` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-internal_onopenedringmenu"></a>
### Internal_OnOpenedRingMenu


<!-- auto-summary:methods:Internal_OnOpenedRingMenu -->

> **Summary.** Refreshes available actions for the currently selected ring items.

```cpp
UFUNCTION(BlueprintCallable)
void Internal_OnOpenedRingMenu();
```

**Target:** a live `UMIAGA_PlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-internal_onclosedringmenu"></a>
### Internal_OnClosedRingMenu


<!-- auto-summary:methods:Internal_OnClosedRingMenu -->

> **Summary.** Set RingOpeningItemId from activation context.

```cpp
UFUNCTION(BlueprintCallable)
void Internal_OnClosedRingMenu();
```

**Target:** a live `UMIAGA_PlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsequencetargetpointtransform"></a>
### GetSequenceTargetPointTransform


<!-- auto-summary:methods:GetSequenceTargetPointTransform -->

> **Summary.** Returns sequence target point transform.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FTransform GetSequenceTargetPointTransform(const FString& targetPointName) const;
```

**Target:** a live `UMIAGA_PlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `targetPointName` | Input | `const FString&` | — |
| Return value | Output | `FTransform` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getreloadmotionplayrate"></a>
### GetReloadMotionPlayRate


<!-- auto-summary:methods:GetReloadMotionPlayRate -->

> **Summary.** Returns the bow reload rate.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetReloadMotionPlayRate() const;
```

**Target:** a live `UMIAGA_PlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkforwardchargetotarget"></a>
### CheckForwardChargeToTarget


<!-- auto-summary:methods:CheckForwardChargeToTarget -->

> **Summary.** Native distance, capsule minimum range, height and flying gates, then sphere obstruction.

```cpp
UFUNCTION(BlueprintCallable)
FMIAPlayerForwardChargeInfo CheckForwardChargeToTarget(AActor* TargetActor, const FMIASeekerMeleeAttackInfo& attackInfo, bool bOnlyRangeCheck);
```

**Target:** a live `UMIAGA_PlayerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TargetActor` | Input | `AActor*` | — |
| `attackInfo` | Input | `const FMIASeekerMeleeAttackInfo&` | [FMIASeekerMeleeAttackInfo](MIASeekerMeleeAttackInfo.md) |
| `bOnlyRangeCheck` | Input | `bool` | — |
| Return value | Output | `FMIAPlayerForwardChargeInfo` | [FMIAPlayerForwardChargeInfo](MIAPlayerForwardChargeInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefPlayer


<!-- auto-summary:fields:RefPlayer -->

> **Summary.** Reference to the ref player object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AMIAPlayerBase* RefPlayer;
```

Connected types: [AMIAPlayerBase](MIAPlayerBase.md).

### bWantUnequipHoldingItem


<!-- auto-summary:fields:bWantUnequipHoldingItem -->

> **Summary.** Boolean flag for want unequip holding item.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bWantUnequipHoldingItem;
```

### bWantEquipHoldingItem


<!-- auto-summary:fields:bWantEquipHoldingItem -->

> **Summary.** Boolean flag for want equip holding item.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bWantEquipHoldingItem;
```

### bWantRestoreOthersItem


<!-- auto-summary:fields:bWantRestoreOthersItem -->

> **Summary.** Boolean flag for want restore others item.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bWantRestoreOthersItem;
```

### bDisableMove


<!-- auto-summary:fields:bDisableMove -->

> **Summary.** Boolean flag for disable move.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDisableMove;
```

### bForceCloseRingMenu


<!-- auto-summary:fields:bForceCloseRingMenu -->

> **Summary.** Boolean flag for force close ring menu.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bForceCloseRingMenu;
```

### bKeepButtonPressedR2


<!-- auto-summary:fields:bKeepButtonPressedR2 -->

> **Summary.** Boolean flag for keep button pressed r2.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bKeepButtonPressedR2;
```

### bEndAbilityWhenClosedRingMenu


<!-- auto-summary:fields:bEndAbilityWhenClosedRingMenu -->

> **Summary.** Boolean flag for end ability when closed ring menu.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEndAbilityWhenClosedRingMenu;
```

### ReEquipDelayTime


<!-- auto-summary:fields:ReEquipDelayTime -->

> **Summary.** Timing value for re equip delay time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ReEquipDelayTime;
```

### bDisableCancelAbilityDueToItemSwap


<!-- auto-summary:fields:bDisableCancelAbilityDueToItemSwap -->

> **Summary.** Boolean flag for disable cancel ability due to item swap.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDisableCancelAbilityDueToItemSwap;
```

### bNotAllowEquip


<!-- auto-summary:fields:bNotAllowEquip -->

> **Summary.** Boolean flag for not allow equip.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNotAllowEquip;
```

### bSatietyCheck


<!-- auto-summary:fields:bSatietyCheck -->

> **Summary.** Boolean flag for satiety check.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSatietyCheck;
```

### AllowEquipItemTags


<!-- auto-summary:fields:AllowEquipItemTags -->

> **Summary.** Gameplay tag for allow equip item tags.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTagContainer AllowEquipItemTags;
```

### AnimPlayRate


<!-- auto-summary:fields:AnimPlayRate -->

> **Summary.** Rate or multiplier for anim play rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AnimPlayRate;
```

### bKeepJumpVelocityInAir


<!-- auto-summary:fields:bKeepJumpVelocityInAir -->

> **Summary.** Boolean flag for keep jump velocity in air.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bKeepJumpVelocityInAir;
```

### KeepJumpVelocityInAirDeceleration


<!-- auto-summary:fields:KeepJumpVelocityInAirDeceleration -->

> **Summary.** Numeric value for keep jump velocity in air deceleration.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float KeepJumpVelocityInAirDeceleration;
```

### RefPostprocessCamera


<!-- auto-summary:fields:RefPostprocessCamera -->

> **Summary.** Reference to the ref postprocess camera object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AMIATPSCameraBase* RefPostprocessCamera;
```

Connected types: [AMIATPSCameraBase](MIATPSCameraBase.md).

### RefPostprocessMaterial


<!-- auto-summary:fields:RefPostprocessMaterial -->

> **Summary.** Reference to the ref postprocess material object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UMaterialInstanceDynamic* RefPostprocessMaterial;
```

### UpdateJumpVelocityTask


<!-- auto-summary:fields:UpdateJumpVelocityTask -->

> **Summary.** Reference to the update jump velocity task object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UGameplayTask* UpdateJumpVelocityTask;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_AbyssCurseWarning](MIAGA_Player_AbyssCurseWarning.md) | inherits | parent / interface |
| [UMIAGA_Player_AbyssCursing](MIAGA_Player_AbyssCursing.md) | inherits | parent / interface |
| [UMIAGA_Player_AbyssCursing_Anesthesia](MIAGA_Player_AbyssCursing_Anesthesia.md) | inherits | parent / interface |
| [UMIAGA_Player_AbyssCursing_Bleeding](MIAGA_Player_AbyssCursing_Bleeding.md) | inherits | parent / interface |
| [UMIAGA_Player_AbyssCursing_Hallucinations](MIAGA_Player_AbyssCursing_Hallucinations.md) | inherits | parent / interface |
| [UMIAGA_Player_AbyssCursing_LostBalance](MIAGA_Player_AbyssCursing_LostBalance.md) | inherits | parent / interface |
| [UMIAGA_Player_AbyssCursing_NauseaAndVomitBase](MIAGA_Player_AbyssCursing_NauseaAndVomitBase.md) | inherits | parent / interface |
| [UMIAGA_Player_AimBase](MIAGA_Player_AimBase.md) | inherits | parent / interface |
| [UMIAGA_Player_AimReloadBase](MIAGA_Player_AimReloadBase.md) | inherits | parent / interface |
| [UMIAGA_Player_AimStartEnd](MIAGA_Player_AimStartEnd.md) | inherits | parent / interface |
| [UMIAGA_Player_AttackBase](MIAGA_Player_AttackBase.md) | inherits | parent / interface |
| [UMIAGA_Player_BackpackPut](MIAGA_Player_BackpackPut.md) | inherits | parent / interface |
| [UMIAGA_Player_BackpackTake](MIAGA_Player_BackpackTake.md) | inherits | parent / interface |
| [UMIAGA_Player_Boring](MIAGA_Player_Boring.md) | inherits | parent / interface |
| [UMIAGA_Player_CliffStaggerBack](MIAGA_Player_CliffStaggerBack.md) | inherits | parent / interface |
| [UMIAGA_Player_ClimbAttackBase](MIAGA_Player_ClimbAttackBase.md) | inherits | parent / interface |
| [UMIAGA_Player_ClimbBase](MIAGA_Player_ClimbBase.md) | inherits | parent / interface |
| [UMIAGA_Player_ClimbBattleBase](MIAGA_Player_ClimbBattleBase.md) | inherits | parent / interface |
| [UMIAGA_Player_ClimbUsingItemBase](MIAGA_Player_ClimbUsingItemBase.md) | inherits | parent / interface |
| [UMIAGA_Player_ClimbWall_Dyno](MIAGA_Player_ClimbWall_Dyno.md) | inherits | parent / interface |
| [UMIAGA_Player_ClimbWall_Mantle](MIAGA_Player_ClimbWall_Mantle.md) | inherits | parent / interface |
| [UMIAGA_Player_Cooking](MIAGA_Player_Cooking.md) | inherits | parent / interface |
| [UMIAGA_Player_CrouchBase](MIAGA_Player_CrouchBase.md) | inherits | parent / interface |
| [UMIAGA_Player_DamageKnockdown](MIAGA_Player_DamageKnockdown.md) | inherits | parent / interface |
| [UMIAGA_Player_DamageReact](MIAGA_Player_DamageReact.md) | inherits | parent / interface |
| [UMIAGA_Player_Dash](MIAGA_Player_Dash.md) | inherits | parent / interface |
| [UMIAGA_Player_Death](MIAGA_Player_Death.md) | inherits | parent / interface |
| [UMIAGA_Player_DebuffBase](MIAGA_Player_DebuffBase.md) | inherits | parent / interface |
| [UMIAGA_Player_DetrimentalEffectBase](MIAGA_Player_DetrimentalEffectBase.md) | inherits | parent / interface |
| [UMIAGA_Player_EnemyWatchingBase](MIAGA_Player_EnemyWatchingBase.md) | inherits | parent / interface |
| [UMIAGA_Player_Equip_HoldingItem](MIAGA_Player_Equip_HoldingItem.md) | inherits | parent / interface |
| [UMIAGA_Player_Evade](MIAGA_Player_Evade.md) | inherits | parent / interface |
| [UMIAGA_Player_FishingBase](MIAGA_Player_FishingBase.md) | inherits | parent / interface |
| [UMIAGA_Player_HakenSet](MIAGA_Player_HakenSet.md) | inherits | parent / interface |
| [UMIAGA_Player_IgniteWildFire](MIAGA_Player_IgniteWildFire.md) | inherits | parent / interface |
| [UMIAGA_Player_InteractingGimmick](MIAGA_Player_InteractingGimmick.md) | inherits | parent / interface |
| [UMIAGA_Player_JumpEnd](MIAGA_Player_JumpEnd.md) | inherits | parent / interface |
| [UMIAGA_Player_JumpLoop](MIAGA_Player_JumpLoop.md) | inherits | parent / interface |
| [UMIAGA_Player_JumpStart](MIAGA_Player_JumpStart.md) | inherits | parent / interface |
| [UMIAGA_Player_KillZ](MIAGA_Player_KillZ.md) | inherits | parent / interface |
| [UMIAGA_Player_LeafJump](MIAGA_Player_LeafJump.md) | inherits | parent / interface |
| [UMIAGA_Player_LeapOffBase](MIAGA_Player_LeapOffBase.md) | inherits | parent / interface |
| [UMIAGA_Player_Light](MIAGA_Player_Light.md) | inherits | parent / interface |
| [UMIAGA_Player_LockOn](MIAGA_Player_LockOn.md) | inherits | parent / interface |
| [UMIAGA_Player_LookingDownCliff](MIAGA_Player_LookingDownCliff.md) | inherits | parent / interface |
| [UMIAGA_Player_MiddleWaistBase](MIAGA_Player_MiddleWaistBase.md) | inherits | parent / interface |
| [UMIAGA_Player_OpeningRingMenu](MIAGA_Player_OpeningRingMenu.md) | inherits | parent / interface |
| [UMIAGA_Player_OverWeight](MIAGA_Player_OverWeight.md) | inherits | parent / interface |
| [UMIAGA_Player_OzenCaught](MIAGA_Player_OzenCaught.md) | inherits | parent / interface |
| [UMIAGA_Player_PutBase](MIAGA_Player_PutBase.md) | inherits | parent / interface |
| [UMIAGA_Player_RegRopeActionBase](MIAGA_Player_RegRopeActionBase.md) | inherits | parent / interface |
| [UMIAGA_Player_RopeClimbActionBase](MIAGA_Player_RopeClimbActionBase.md) | inherits | parent / interface |
| [UMIAGA_Player_RopeClimbBase](MIAGA_Player_RopeClimbBase.md) | inherits | parent / interface |
| [UMIAGA_Player_RopeClimb_Jump](MIAGA_Player_RopeClimb_Jump.md) | inherits | parent / interface |
| [UMIAGA_Player_Sleep](MIAGA_Player_Sleep.md) | inherits | parent / interface |
| [UMIAGA_Player_Sliding](MIAGA_Player_Sliding.md) | inherits | parent / interface |
| [UMIAGA_Player_StaminaObserve](MIAGA_Player_StaminaObserve.md) | inherits | parent / interface |
| [UMIAGA_Player_StaminaPenalty](MIAGA_Player_StaminaPenalty.md) | inherits | parent / interface |
| [UMIAGA_Player_ThrowingItemBase](MIAGA_Player_ThrowingItemBase.md) | inherits | parent / interface |
| [UMIAGA_Player_UseItemBase](MIAGA_Player_UseItemBase.md) | inherits | parent / interface |
