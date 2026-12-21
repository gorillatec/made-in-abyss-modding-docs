# AMIAProjectileBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared projectile behavior and data; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAProjectileBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAProjectileBase : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ID


<!-- auto-summary:fields:ID -->

> **Summary.** Identifier for the associated record.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ID;
```

### OwnerId


<!-- auto-summary:fields:OwnerId -->

> **Summary.** Identifier for owner.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 OwnerId;
```

### bNeedCopyMesh


<!-- auto-summary:fields:bNeedCopyMesh -->

> **Summary.** Boolean flag for need copy mesh.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNeedCopyMesh;
```

### bCanDoDamage


<!-- auto-summary:fields:bCanDoDamage -->

> **Summary.** Indicates whether do damage is allowed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCanDoDamage;
```

### bShotgun


<!-- auto-summary:fields:bShotgun -->

> **Summary.** Boolean flag for shotgun.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShotgun;
```

### SpawnGimmickClass


<!-- auto-summary:fields:SpawnGimmickClass -->

> **Summary.** Stored spawn gimmick class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AMIAGimmickBase> SpawnGimmickClass;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAHoldingItemBase](MIAHoldingItemBase.md) | Input | [BP_OnThrew / threwActor](MIAHoldingItemBase.md#fn-bp_onthrew) |
| [AMIAHoldingItem_RangedWeaponBase](MIAHoldingItem_RangedWeaponBase.md) | property | `BulletClasses` |
| [AMIAHoldingItem_RangedWeaponBase](MIAHoldingItem_RangedWeaponBase.md) | returns | [GetBulletClass](MIAHoldingItem_RangedWeaponBase.md#fn-getbulletclass) |
| [AMIAProjectileAoEBase](MIAProjectileAoEBase.md) | inherits | parent / interface |
| [FMIAHoldingItemProjectileInfo](MIAHoldingItemProjectileInfo.md) | property | `ProjectileClass` |
| [UMIABattleFunctionLibrary](MIABattleFunctionLibrary.md) | Input | [CalcAttackResultFromProjectile / Projectile](MIABattleFunctionLibrary.md#fn-calcattackresultfromprojectile) |
| [UMIAGA_Player_AimBase](MIAGA_Player_AimBase.md) | property | `BulletClass` |
| [UMIAGA_Player_AimBase](MIAGA_Player_AimBase.md) | property | `DefaultBulletClass` |
