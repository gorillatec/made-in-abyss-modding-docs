# UMIAAnimSeekerBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared anim seeker behavior and data; extends anim human base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAnimSeekerBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAnimSeekerBase : public UMIAAnimHumanBase, public IMIAAnimSeekerInterface
```

## Inheritance and interfaces

- [UMIAAnimHumanBase](MIAAnimHumanBase.md)
- [IMIAAnimSeekerInterface](MIAAnimSeekerInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetOverrideLayeredBlendTargetWeight](#fn-setoverridelayeredblendtargetweight) | callable |
| [OnUpdatedMaxWalkSpeed](#fn-onupdatedmaxwalkspeed) | callable |
| [OnStateStart](#fn-onstatestart) | callable |
| [OnStateEnd](#fn-onstateend) | callable |
| [OnSkillStateChanged](#fn-onskillstatechanged) | callable |
| [OnPostBeginPlay](#fn-onpostbeginplay) | callable |
| [OnDetrimentalEffectChangeState](#fn-ondetrimentaleffectchangestate) | callable |
| [OnChangeEquippingBackpack](#fn-onchangeequippingbackpack) | callable |
| [OnAttachedHoldingItem](#fn-onattachedholdingitem) | callable |
| [OnAilmentChangeState](#fn-onailmentchangestate) | callable |

<a id="fn-setoverridelayeredblendtargetweight"></a>
### SetOverrideLayeredBlendTargetWeight


<!-- auto-summary:methods:SetOverrideLayeredBlendTargetWeight -->

> **Summary.** Sets or updates override layered blend target weight.

```cpp
UFUNCTION(BlueprintCallable)
void SetOverrideLayeredBlendTargetWeight(EMIASeekerLayeredBlendType BlendType, float Weight);
```

**Target:** a live `UMIAAnimSeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BlendType` | Input | `EMIASeekerLayeredBlendType` | [EMIASeekerLayeredBlendType](EMIASeekerLayeredBlendType.md) |
| `Weight` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onupdatedmaxwalkspeed"></a>
### OnUpdatedMaxWalkSpeed


<!-- auto-summary:methods:OnUpdatedMaxWalkSpeed -->

> **Summary.** Handles the updated max walk speed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnUpdatedMaxWalkSpeed();
```

**Target:** a live `UMIAAnimSeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstatestart"></a>
### OnStateStart


<!-- auto-summary:methods:OnStateStart -->

> **Summary.** Handles the state start event.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateStart(FGameplayTagContainer inTags, FGameplayTagContainer inAddedTags);
```

**Target:** a live `UMIAAnimSeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inTags` | Input | `FGameplayTagContainer` | — |
| `inAddedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstateend"></a>
### OnStateEnd


<!-- auto-summary:methods:OnStateEnd -->

> **Summary.** Handles the state end event.

```cpp
UFUNCTION(BlueprintCallable)
void OnStateEnd(FGameplayTagContainer inTags, FGameplayTagContainer inRemovedTags);
```

**Target:** a live `UMIAAnimSeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inTags` | Input | `FGameplayTagContainer` | — |
| `inRemovedTags` | Input | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onskillstatechanged"></a>
### OnSkillStateChanged


<!-- auto-summary:methods:OnSkillStateChanged -->

> **Summary.** Handles the skill state changed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnSkillStateChanged(int32 skillId, bool bUnlocked);
```

**Target:** a live `UMIAAnimSeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `skillId` | Input | `int32` | — |
| `bUnlocked` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpostbeginplay"></a>
### OnPostBeginPlay


<!-- auto-summary:methods:OnPostBeginPlay -->

> **Summary.** Handles the post begin play event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPostBeginPlay();
```

**Target:** a live `UMIAAnimSeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ondetrimentaleffectchangestate"></a>
### OnDetrimentalEffectChangeState


<!-- auto-summary:methods:OnDetrimentalEffectChangeState -->

> **Summary.** Handles the detrimental effect change state event.

```cpp
UFUNCTION(BlueprintCallable)
void OnDetrimentalEffectChangeState();
```

**Target:** a live `UMIAAnimSeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onchangeequippingbackpack"></a>
### OnChangeEquippingBackpack


<!-- auto-summary:methods:OnChangeEquippingBackpack -->

> **Summary.** Handles the change equipping backpack event.

```cpp
UFUNCTION(BlueprintCallable)
void OnChangeEquippingBackpack(bool bEquippingBackpack);
```

**Target:** a live `UMIAAnimSeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bEquippingBackpack` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onattachedholdingitem"></a>
### OnAttachedHoldingItem


<!-- auto-summary:methods:OnAttachedHoldingItem -->

> **Summary.** Handles the attached holding item event.

```cpp
UFUNCTION(BlueprintCallable)
void OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo);
```

**Target:** a live `UMIAAnimSeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `currentItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |
| `prevItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onailmentchangestate"></a>
### OnAilmentChangeState


<!-- auto-summary:methods:OnAilmentChangeState -->

> **Summary.** Handles the ailment change state event.

```cpp
UFUNCTION(BlueprintCallable)
void OnAilmentChangeState();
```

**Target:** a live `UMIAAnimSeekerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Normal_IdleWalk_A


<!-- auto-summary:fields:Normal_IdleWalk_A -->

> **Summary.** Reference to the normal idle walk a object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* Normal_IdleWalk_A;
```

### Normal_IdleWalk_B


<!-- auto-summary:fields:Normal_IdleWalk_B -->

> **Summary.** Reference to the normal idle walk b object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* Normal_IdleWalk_B;
```

### Dash_IdleRun


<!-- auto-summary:fields:Dash_IdleRun -->

> **Summary.** Reference to the dash idle run object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* Dash_IdleRun;
```

### Overweight_IdleWalk


<!-- auto-summary:fields:Overweight_IdleWalk -->

> **Summary.** Reference to the overweight idle walk object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* Overweight_IdleWalk;
```

### DetrimentalEffect_IdleWalkRun


<!-- auto-summary:fields:DetrimentalEffect_IdleWalkRun -->

> **Summary.** Reference to the detrimental effect idle walk run object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* DetrimentalEffect_IdleWalkRun;
```

### AbyssCursing_IdleWalkRun


<!-- auto-summary:fields:AbyssCursing_IdleWalkRun -->

> **Summary.** Reference to the abyss cursing idle walk run object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* AbyssCursing_IdleWalkRun;
```

### LockOnBlendSpace


<!-- auto-summary:fields:LockOnBlendSpace -->

> **Summary.** Reference to the lock on blend space object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* LockOnBlendSpace;
```

### LockOnBlendSpace_ChargeA


<!-- auto-summary:fields:LockOnBlendSpace_ChargeA -->

> **Summary.** Reference to the lock on blend space charge a object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* LockOnBlendSpace_ChargeA;
```

### LockOnBlendSpace_ChargeB


<!-- auto-summary:fields:LockOnBlendSpace_ChargeB -->

> **Summary.** Reference to the lock on blend space charge b object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* LockOnBlendSpace_ChargeB;
```

### MiddleWaist_IdleWalk


<!-- auto-summary:fields:MiddleWaist_IdleWalk -->

> **Summary.** Reference to the middle waist idle walk object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* MiddleWaist_IdleWalk;
```

### RegRope_IdleMove


<!-- auto-summary:fields:RegRope_IdleMove -->

> **Summary.** Reference to the reg rope idle move object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* RegRope_IdleMove;
```

### GameplayTags


<!-- auto-summary:fields:GameplayTags -->

> **Summary.** Gameplay tag for gameplay tags.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTagContainer GameplayTags;
```

### MoveVector


<!-- auto-summary:fields:MoveVector -->

> **Summary.** Vector value for move vector.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector MoveVector;
```

### CrouchMoveAxis


<!-- auto-summary:fields:CrouchMoveAxis -->

> **Summary.** Vector value for crouch move axis.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector CrouchMoveAxis;
```

### InputMoveAxis


<!-- auto-summary:fields:InputMoveAxis -->

> **Summary.** Vector value for input move axis.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D InputMoveAxis;
```

### GenericPurposVector


<!-- auto-summary:fields:GenericPurposVector -->

> **Summary.** Vector value for generic purpos vector.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector GenericPurposVector;
```

### UpperBodyLayeredBlendWeight


<!-- auto-summary:fields:UpperBodyLayeredBlendWeight -->

> **Summary.** Numeric value for upper body layered blend weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float UpperBodyLayeredBlendWeight;
```

### PostUpperBodyLayeredBlendWeight


<!-- auto-summary:fields:PostUpperBodyLayeredBlendWeight -->

> **Summary.** Numeric value for post upper body layered blend weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PostUpperBodyLayeredBlendWeight;
```

### LowerBodyLayeredBlendWeight


<!-- auto-summary:fields:LowerBodyLayeredBlendWeight -->

> **Summary.** Numeric value for lower body layered blend weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LowerBodyLayeredBlendWeight;
```

### LeftArmLayeredBlendWeight


<!-- auto-summary:fields:LeftArmLayeredBlendWeight -->

> **Summary.** Numeric value for left arm layered blend weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LeftArmLayeredBlendWeight;
```

### RightArmLayeredBlendWeight


<!-- auto-summary:fields:RightArmLayeredBlendWeight -->

> **Summary.** Numeric value for right arm layered blend weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RightArmLayeredBlendWeight;
```

### LowerBodyBlendWeightAB


<!-- auto-summary:fields:LowerBodyBlendWeightAB -->

> **Summary.** Numeric value for lower body blend weight ab.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LowerBodyBlendWeightAB;
```

### IsEquippingRangedWeapon


<!-- auto-summary:fields:IsEquippingRangedWeapon -->

> **Summary.** Boolean value for is equipping ranged weapon.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsEquippingRangedWeapon;
```

### AimBlendSpace


<!-- auto-summary:fields:AimBlendSpace -->

> **Summary.** Reference to the aim blend space object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* AimBlendSpace;
```

### AimBaseAnim


<!-- auto-summary:fields:AimBaseAnim -->

> **Summary.** Reference to the aim base anim object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* AimBaseAnim;
```

### bUseAimOffset


<!-- auto-summary:fields:bUseAimOffset -->

> **Summary.** Controls whether aim offset is used.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseAimOffset;
```

### AimYaw


<!-- auto-summary:fields:AimYaw -->

> **Summary.** Numeric value for aim yaw.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AimYaw;
```

### AimPitch


<!-- auto-summary:fields:AimPitch -->

> **Summary.** Numeric value for aim pitch.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AimPitch;
```

### AnimPlayRate


<!-- auto-summary:fields:AnimPlayRate -->

> **Summary.** Rate or multiplier for anim play rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AnimPlayRate;
```

### AnimPlayRateRoping


<!-- auto-summary:fields:AnimPlayRateRoping -->

> **Summary.** Numeric value for anim play rate roping.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AnimPlayRateRoping;
```

### AnimPlayRateWallClimbing


<!-- auto-summary:fields:AnimPlayRateWallClimbing -->

> **Summary.** Numeric value for anim play rate wall climbing.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AnimPlayRateWallClimbing;
```

### MoveVectorScale_LockOn


<!-- auto-summary:fields:MoveVectorScale_LockOn -->

> **Summary.** Numeric value for move vector scale lock on.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MoveVectorScale_LockOn;
```

### MoveVectorScale_RopingLR


<!-- auto-summary:fields:MoveVectorScale_RopingLR -->

> **Summary.** Numeric value for move vector scale roping lr.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MoveVectorScale_RopingLR;
```

### MoveVectorScale_Other


<!-- auto-summary:fields:MoveVectorScale_Other -->

> **Summary.** Numeric value for move vector scale other.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MoveVectorScale_Other;
```

### WeightRate


<!-- auto-summary:fields:WeightRate -->

> **Summary.** Rate or multiplier for weight rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WeightRate;
```

### DetrimentalEffect_IdleWalkRunWeight


<!-- auto-summary:fields:DetrimentalEffect_IdleWalkRunWeight -->

> **Summary.** Numeric value for detrimental effect idle walk run weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetrimentalEffect_IdleWalkRunWeight;
```

### AbyssCursing_IdleWalkRunWeight


<!-- auto-summary:fields:AbyssCursing_IdleWalkRunWeight -->

> **Summary.** Numeric value for abyss cursing idle walk run weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AbyssCursing_IdleWalkRunWeight;
```

### Normal_IdleWalkRunWeight


<!-- auto-summary:fields:Normal_IdleWalkRunWeight -->

> **Summary.** Numeric value for normal idle walk run weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Normal_IdleWalkRunWeight;
```

### FullChargeWeight


<!-- auto-summary:fields:FullChargeWeight -->

> **Summary.** Numeric value for full charge weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FullChargeWeight;
```

### bDisableLockOnTransition


<!-- auto-summary:fields:bDisableLockOnTransition -->

> **Summary.** Boolean flag for disable lock on transition.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDisableLockOnTransition;
```

### AimingOffsetYaws


<!-- auto-summary:fields:AimingOffsetYaws -->

> **Summary.** Lookup table for aiming offset yaws.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FGameplayTag, float> AimingOffsetYaws;
```

### Climb_Wall_MoveBS


<!-- auto-summary:fields:Climb_Wall_MoveBS -->

> **Summary.** Reference to the climb wall move bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* Climb_Wall_MoveBS;
```

### Climb_Roping_MoveBS


<!-- auto-summary:fields:Climb_Roping_MoveBS -->

> **Summary.** Reference to the climb roping move bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* Climb_Roping_MoveBS;
```

### Climb_Roping_AirBS


<!-- auto-summary:fields:Climb_Roping_AirBS -->

> **Summary.** Reference to the climb roping air bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* Climb_Roping_AirBS;
```

### SlidingRoll


<!-- auto-summary:fields:SlidingRoll -->

> **Summary.** Numeric value for sliding roll.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SlidingRoll;
```

### RopeAirRatio


<!-- auto-summary:fields:RopeAirRatio -->

> **Summary.** Rate or multiplier for rope air ratio.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RopeAirRatio;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_AbyssCursing](MIAGA_Player_AbyssCursing.md) | property | `RefAnimInst` |
| [UMIAGA_Player_ChargeAttack](MIAGA_Player_ChargeAttack.md) | property | `RefAnimInst` |
