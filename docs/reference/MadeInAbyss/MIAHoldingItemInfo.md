# FMIAHoldingItemInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured holding item info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItemInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAHoldingItemInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ItemId


<!-- auto-summary:fields:ItemId -->

> **Summary.** Identifier for item.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ItemId;
```

### HoldingItemClass


<!-- auto-summary:fields:HoldingItemClass -->

> **Summary.** Stored holding item class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftClassPtr<AMIAHoldingItemBase> HoldingItemClass;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### ItemTag


<!-- auto-summary:fields:ItemTag -->

> **Summary.** Gameplay tag for item tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag ItemTag;
```

### AttachSocketName


<!-- auto-summary:fields:AttachSocketName -->

> **Summary.** Stored attach socket name value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName AttachSocketName;
```

### AttachOffsetLocation


<!-- auto-summary:fields:AttachOffsetLocation -->

> **Summary.** Spatial value for attach offset location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector AttachOffsetLocation;
```

### AttachOffsetRotation


<!-- auto-summary:fields:AttachOffsetRotation -->

> **Summary.** Spatial value for attach offset rotation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AttachOffsetRotation;
```

### bAttachDetach


<!-- auto-summary:fields:bAttachDetach -->

> **Summary.** Boolean flag for attach detach.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bAttachDetach;
```

### bInitialHide


<!-- auto-summary:fields:bInitialHide -->

> **Summary.** Boolean flag for initial hide.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInitialHide;
```

### ProjectileInfo


<!-- auto-summary:fields:ProjectileInfo -->

> **Summary.** Stored projectile information value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHoldingItemProjectileInfo ProjectileInfo;
```

Connected types: [FMIAHoldingItemProjectileInfo](MIAHoldingItemProjectileInfo.md).

### PutInfo


<!-- auto-summary:fields:PutInfo -->

> **Summary.** Stored put information value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHoldingItemPutInfo PutInfo;
```

Connected types: [FMIAHoldingItemPutInfo](MIAHoldingItemPutInfo.md).

### ButtonInfo


<!-- auto-summary:fields:ButtonInfo -->

> **Summary.** Stored button information value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHoldingItemButtonActionInfo ButtonInfo;
```

Connected types: [FMIAHoldingItemButtonActionInfo](MIAHoldingItemButtonActionInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [OnAttachedHoldingItem / currentItemInfo](MIACaptureCharacter.md#fn-onattachedholdingitem) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [OnAttachedHoldingItem / prevItemInfo](MIACaptureCharacter.md#fn-onattachedholdingitem) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [OnDetachedHoldingItem / detachedItemInfo](MIACaptureCharacter.md#fn-ondetachedholdingitem) |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [OnAttachedHoldingItem / currentItemInfo](MIAPlayerBase.md#fn-onattachedholdingitem) |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [OnAttachedHoldingItem / prevItemInfo](MIAPlayerBase.md#fn-onattachedholdingitem) |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [OnDetachedHoldingItem / prevItemInfo](MIAPlayerBase.md#fn-ondetachedholdingitem) |
| [UMIAAnimSeekerBase](MIAAnimSeekerBase.md) | Input | [OnAttachedHoldingItem / currentItemInfo](MIAAnimSeekerBase.md#fn-onattachedholdingitem) |
| [UMIAAnimSeekerBase](MIAAnimSeekerBase.md) | Input | [OnAttachedHoldingItem / prevItemInfo](MIAAnimSeekerBase.md#fn-onattachedholdingitem) |
| [UMIAGA_Player_ClimbBattleBase](MIAGA_Player_ClimbBattleBase.md) | Input | [BP_OnDetachedHoldingItem / prevItemInfo](MIAGA_Player_ClimbBattleBase.md#fn-bp_ondetachedholdingitem) |
| [UMIAGA_Player_ClimbBattleBase](MIAGA_Player_ClimbBattleBase.md) | Input | [OnAttachedHoldingItem / currentItemInfo](MIAGA_Player_ClimbBattleBase.md#fn-onattachedholdingitem) |
| [UMIAGA_Player_ClimbBattleBase](MIAGA_Player_ClimbBattleBase.md) | Input | [OnAttachedHoldingItem / prevItemInfo](MIAGA_Player_ClimbBattleBase.md#fn-onattachedholdingitem) |
| [UMIAGA_Player_ClimbUsingItemBase](MIAGA_Player_ClimbUsingItemBase.md) | Input | [BP_OnDetachedHoldingItem / prevItemInfo](MIAGA_Player_ClimbUsingItemBase.md#fn-bp_ondetachedholdingitem) |
| [UMIAGA_Player_ClimbUsingItemBase](MIAGA_Player_ClimbUsingItemBase.md) | Input | [OnAttachedHoldingItem / currentItemInfo](MIAGA_Player_ClimbUsingItemBase.md#fn-onattachedholdingitem) |
| [UMIAGA_Player_ClimbUsingItemBase](MIAGA_Player_ClimbUsingItemBase.md) | Input | [OnAttachedHoldingItem / prevItemInfo](MIAGA_Player_ClimbUsingItemBase.md#fn-onattachedholdingitem) |
| [UMIAGA_Player_ClimbWall](MIAGA_Player_ClimbWall.md) | Input | [BP_OnAttachedHoldingItem / currentItemInfo](MIAGA_Player_ClimbWall.md#fn-bp_onattachedholdingitem) |
| [UMIAGA_Player_ClimbWall](MIAGA_Player_ClimbWall.md) | Input | [OnAttachedHoldingItem / currentItemInfo](MIAGA_Player_ClimbWall.md#fn-onattachedholdingitem) |
| [UMIAGA_Player_ClimbWall](MIAGA_Player_ClimbWall.md) | Input | [OnAttachedHoldingItem / prevItemInfo](MIAGA_Player_ClimbWall.md#fn-onattachedholdingitem) |
| [UMIAGA_Player_LockOn](MIAGA_Player_LockOn.md) | Input | [OnAttachedHoldingItem / currentItemInfo](MIAGA_Player_LockOn.md#fn-onattachedholdingitem) |
| [UMIAGA_Player_LockOn](MIAGA_Player_LockOn.md) | Input | [OnAttachedHoldingItem / prevItemInfo](MIAGA_Player_LockOn.md#fn-onattachedholdingitem) |
| [UMIAGA_Player_RopeClimbBase](MIAGA_Player_RopeClimbBase.md) | Input | [BP_OnAttachedHoldingItem / currentItemInfo](MIAGA_Player_RopeClimbBase.md#fn-bp_onattachedholdingitem) |
| [UMIAGA_Player_RopeClimbBase](MIAGA_Player_RopeClimbBase.md) | Input | [OnAttachedHoldingItem / currentItemInfo](MIAGA_Player_RopeClimbBase.md#fn-onattachedholdingitem) |
| [UMIAGA_Player_RopeClimbBase](MIAGA_Player_RopeClimbBase.md) | Input | [OnAttachedHoldingItem / prevItemInfo](MIAGA_Player_RopeClimbBase.md#fn-onattachedholdingitem) |
| [UMIAHoldingItemFoodInfoSet](MIAHoldingItemFoodInfoSet.md) | property | `BaseInfo` |
| [UMIAHoldingItemInfoSet](MIAHoldingItemInfoSet.md) | property | `Infos` |
| [UMIAHoldingItemInterface](MIAHoldingItemInterface.md) | returns | [GetCurrentHoldingItemInfo](MIAHoldingItemInterface.md#fn-getcurrentholdingiteminfo) |
| [UMIAHoldingItemInterface](MIAHoldingItemInterface.md) | returns | [GetHoldingItemInfo](MIAHoldingItemInterface.md#fn-getholdingiteminfo) |
| [UMIAHoldingItemWhistleInfoSet](MIAHoldingItemWhistleInfoSet.md) | property | `BaseInfo` |
