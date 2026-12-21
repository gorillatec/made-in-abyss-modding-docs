# UMIAAnimAIBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared anim artificial intelligence behavior and data; extends anim instance base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAnimAIBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAnimAIBase : public UMIAAnimInstanceBase
```

## Inheritance and interfaces

- [UMIAAnimInstanceBase](MIAAnimInstanceBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [WeaponEquip](#fn-weaponequip) | callable |
| [SetZWalk](#fn-setzwalk) | callable |
| [SetWalkAim](#fn-setwalkaim) | callable |
| [SetAimingMode](#fn-setaimingmode) | callable |
| [ResetAimingMode](#fn-resetaimingmode) | callable |
| [GetAimOffsetMax](#fn-getaimoffsetmax) | callable |
| [AimingToTarget](#fn-aimingtotarget) | callable |

<a id="fn-weaponequip"></a>
### WeaponEquip


<!-- auto-summary:methods:WeaponEquip -->

> **Summary.** Two private float slots flank the upper body blend state.

```cpp
UFUNCTION(BlueprintCallable)
void WeaponEquip(bool bEquip, bool bWithMotion);
```

**Target:** a live `UMIAAnimAIBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bEquip` | Input | `bool` | — |
| `bWithMotion` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setzwalk"></a>
### SetZWalk


<!-- auto-summary:methods:SetZWalk -->

> **Summary.** Sets z walk.

```cpp
UFUNCTION(BlueprintCallable)
void SetZWalk(bool flag);
```

**Target:** a live `UMIAAnimAIBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `flag` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setwalkaim"></a>
### SetWalkAim


<!-- auto-summary:methods:SetWalkAim -->

> **Summary.** Sets walk aim.

```cpp
UFUNCTION(BlueprintCallable)
void SetWalkAim(float InAimTarget, bool bForce);
```

**Target:** a live `UMIAAnimAIBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAimTarget` | Input | `float` | — |
| `bForce` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setaimingmode"></a>
### SetAimingMode


<!-- auto-summary:methods:SetAimingMode -->

> **Summary.** Sets aiming mode.

```cpp
UFUNCTION(BlueprintCallable)
void SetAimingMode(UBlendSpaceBase* Asset, UAnimMontage* Montage);
```

**Target:** a live `UMIAAnimAIBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Asset` | Input | `UBlendSpaceBase*` | — |
| `Montage` | Input | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-resetaimingmode"></a>
### ResetAimingMode


<!-- auto-summary:methods:ResetAimingMode -->

> **Summary.** Resets aiming mode.

```cpp
UFUNCTION(BlueprintCallable)
void ResetAimingMode();
```

**Target:** a live `UMIAAnimAIBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getaimoffsetmax"></a>
### GetAimOffsetMax


<!-- auto-summary:methods:GetAimOffsetMax -->

> **Summary.** Returns aim offset max.

```cpp
UFUNCTION(BlueprintCallable)
void GetAimOffsetMax(float& Up, float& Down, float& Right, float& Left);
```

**Target:** a live `UMIAAnimAIBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Up` | Output reference | `float&` | — |
| `Down` | Output reference | `float&` | — |
| `Right` | Output reference | `float&` | — |
| `Left` | Output reference | `float&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-aimingtotarget"></a>
### AimingToTarget


<!-- auto-summary:methods:AimingToTarget -->

> **Summary.** Handles aiming to target.

```cpp
UFUNCTION(BlueprintCallable)
void AimingToTarget(const FVector Muzzle, const FVector Target, float InterpSpeed);
```

**Target:** a live `UMIAAnimAIBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Muzzle` | Input | `const FVector` | — |
| `Target` | Input | `const FVector` | — |
| `InterpSpeed` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OwningCharacter


<!-- auto-summary:fields:OwningCharacter -->

> **Summary.** Reference to the owning character object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAAICharacterBase* OwningCharacter;
```

Connected types: [AMIAAICharacterBase](MIAAICharacterBase.md).

### IdleWalkRun


<!-- auto-summary:fields:IdleWalkRun -->

> **Summary.** Reference to the idle walk run object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* IdleWalkRun;
```

### IdleDash


<!-- auto-summary:fields:IdleDash -->

> **Summary.** Reference to the idle dash object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* IdleDash;
```

### IdleWalkRunWeapon


<!-- auto-summary:fields:IdleWalkRunWeapon -->

> **Summary.** Reference to the idle walk run weapon object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* IdleWalkRunWeapon;
```

### IdleWalkRunAiming


<!-- auto-summary:fields:IdleWalkRunAiming -->

> **Summary.** Reference to the idle walk run aiming object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* IdleWalkRunAiming;
```

### NumbnessAsset


<!-- auto-summary:fields:NumbnessAsset -->

> **Summary.** Reference to the numbness asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* NumbnessAsset;
```

### BindAsset


<!-- auto-summary:fields:BindAsset -->

> **Summary.** Reference to the bind asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* BindAsset;
```

### IdleStartPosition


<!-- auto-summary:fields:IdleStartPosition -->

> **Summary.** Spatial value for idle start position.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float IdleStartPosition;
```

### WalkSpeed


<!-- auto-summary:fields:WalkSpeed -->

> **Summary.** Rate or multiplier for walk speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WalkSpeed;
```

### ForwardSpeed


<!-- auto-summary:fields:ForwardSpeed -->

> **Summary.** Rate or multiplier for forward speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForwardSpeed;
```

### RightSpeed


<!-- auto-summary:fields:RightSpeed -->

> **Summary.** Rate or multiplier for right speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RightSpeed;
```

### WalkAimAngle


<!-- auto-summary:fields:WalkAimAngle -->

> **Summary.** Numeric value for walk aim angle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WalkAimAngle;
```

### FlySpeed


<!-- auto-summary:fields:FlySpeed -->

> **Summary.** Rate or multiplier for fly speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FlySpeed;
```

### AimType


<!-- auto-summary:fields:AimType -->

> **Summary.** Numeric value for aim type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 AimType;
```

### AimOffsetAsset


<!-- auto-summary:fields:AimOffsetAsset -->

> **Summary.** Reference to the aim offset asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* AimOffsetAsset;
```

### AimOffset


<!-- auto-summary:fields:AimOffset -->

> **Summary.** Spatial value for aim offset.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector2D AimOffset;
```

### BlendSpaceAsset


<!-- auto-summary:fields:BlendSpaceAsset -->

> **Summary.** Reference to the blend space asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* BlendSpaceAsset;
```

### bIsDash


<!-- auto-summary:fields:bIsDash -->

> **Summary.** Indicates whether the object is marked dash.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsDash;
```

### bIsNumbness


<!-- auto-summary:fields:bIsNumbness -->

> **Summary.** Indicates whether the object is marked numbness.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsNumbness;
```

### bIsBind


<!-- auto-summary:fields:bIsBind -->

> **Summary.** Indicates whether the object is marked bind.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsBind;
```

### bIsBack


<!-- auto-summary:fields:bIsBack -->

> **Summary.** Indicates whether the object is marked back.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsBack;
```

### MoveBlendWeight


<!-- auto-summary:fields:MoveBlendWeight -->

> **Summary.** Numeric value for move blend weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MoveBlendWeight;
```

### ZAimBlendWeight


<!-- auto-summary:fields:ZAimBlendWeight -->

> **Summary.** Numeric value for z aim blend weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ZAimBlendWeight;
```

### UpperBlendWeight


<!-- auto-summary:fields:UpperBlendWeight -->

> **Summary.** Numeric value for upper blend weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float UpperBlendWeight;
```

### bZWalk


<!-- auto-summary:fields:bZWalk -->

> **Summary.** Boolean flag for z walk.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bZWalk;
```

### SnapshotAlpha


<!-- auto-summary:fields:SnapshotAlpha -->

> **Summary.** Numeric value for snapshot alpha.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SnapshotAlpha;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | property | `RefAnimAI` |
