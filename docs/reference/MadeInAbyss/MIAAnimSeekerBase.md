# UMIAAnimSeekerBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 162 · C++ access: `public` · callable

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

Header line 165 · C++ access: `public` · callable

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

Header line 168 · C++ access: `public` · callable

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

Header line 171 · C++ access: `public` · callable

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

Header line 174 · C++ access: `public` · callable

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

Header line 177 · C++ access: `public` · callable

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

Header line 180 · C++ access: `public` · callable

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

Header line 183 · C++ access: `public` · callable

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

Header line 186 · C++ access: `public` · callable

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

Header line 189 · C++ access: `public` · callable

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

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* Normal_IdleWalk_A;
```

### Normal_IdleWalk_B

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* Normal_IdleWalk_B;
```

### Dash_IdleRun

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* Dash_IdleRun;
```

### Overweight_IdleWalk

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* Overweight_IdleWalk;
```

### DetrimentalEffect_IdleWalkRun

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* DetrimentalEffect_IdleWalkRun;
```

### AbyssCursing_IdleWalkRun

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* AbyssCursing_IdleWalkRun;
```

### LockOnBlendSpace

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* LockOnBlendSpace;
```

### LockOnBlendSpace_ChargeA

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* LockOnBlendSpace_ChargeA;
```

### LockOnBlendSpace_ChargeB

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* LockOnBlendSpace_ChargeB;
```

### MiddleWaist_IdleWalk

Header line 49 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* MiddleWaist_IdleWalk;
```

### RegRope_IdleMove

Header line 52 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* RegRope_IdleMove;
```

### GameplayTags

Header line 55 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTagContainer GameplayTags;
```

### MoveVector

Header line 58 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector MoveVector;
```

### CrouchMoveAxis

Header line 61 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector CrouchMoveAxis;
```

### InputMoveAxis

Header line 64 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D InputMoveAxis;
```

### GenericPurposVector

Header line 67 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector GenericPurposVector;
```

### UpperBodyLayeredBlendWeight

Header line 70 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float UpperBodyLayeredBlendWeight;
```

### PostUpperBodyLayeredBlendWeight

Header line 73 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PostUpperBodyLayeredBlendWeight;
```

### LowerBodyLayeredBlendWeight

Header line 76 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LowerBodyLayeredBlendWeight;
```

### LeftArmLayeredBlendWeight

Header line 79 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LeftArmLayeredBlendWeight;
```

### RightArmLayeredBlendWeight

Header line 82 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RightArmLayeredBlendWeight;
```

### LowerBodyBlendWeightAB

Header line 85 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LowerBodyBlendWeightAB;
```

### IsEquippingRangedWeapon

Header line 88 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsEquippingRangedWeapon;
```

### AimBlendSpace

Header line 91 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* AimBlendSpace;
```

### AimBaseAnim

Header line 94 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* AimBaseAnim;
```

### bUseAimOffset

Header line 97 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseAimOffset;
```

### AimYaw

Header line 100 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AimYaw;
```

### AimPitch

Header line 103 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AimPitch;
```

### AnimPlayRate

Header line 106 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AnimPlayRate;
```

### AnimPlayRateRoping

Header line 109 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AnimPlayRateRoping;
```

### AnimPlayRateWallClimbing

Header line 112 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AnimPlayRateWallClimbing;
```

### MoveVectorScale_LockOn

Header line 115 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MoveVectorScale_LockOn;
```

### MoveVectorScale_RopingLR

Header line 118 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MoveVectorScale_RopingLR;
```

### MoveVectorScale_Other

Header line 121 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MoveVectorScale_Other;
```

### WeightRate

Header line 124 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WeightRate;
```

### DetrimentalEffect_IdleWalkRunWeight

Header line 127 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DetrimentalEffect_IdleWalkRunWeight;
```

### AbyssCursing_IdleWalkRunWeight

Header line 130 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AbyssCursing_IdleWalkRunWeight;
```

### Normal_IdleWalkRunWeight

Header line 133 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Normal_IdleWalkRunWeight;
```

### FullChargeWeight

Header line 136 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FullChargeWeight;
```

### bDisableLockOnTransition

Header line 139 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDisableLockOnTransition;
```

### AimingOffsetYaws

Header line 142 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FGameplayTag, float> AimingOffsetYaws;
```

### Climb_Wall_MoveBS

Header line 145 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* Climb_Wall_MoveBS;
```

### Climb_Roping_MoveBS

Header line 148 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* Climb_Roping_MoveBS;
```

### Climb_Roping_AirBS

Header line 151 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* Climb_Roping_AirBS;
```

### SlidingRoll

Header line 154 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SlidingRoll;
```

### RopeAirRatio

Header line 157 · C++ `public` · read/write in Blueprint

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
