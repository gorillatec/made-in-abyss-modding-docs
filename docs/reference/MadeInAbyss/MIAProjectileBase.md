# AMIAProjectileBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 13 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ID;
```

### OwnerId

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 OwnerId;
```

### bNeedCopyMesh

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNeedCopyMesh;
```

### bCanDoDamage

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCanDoDamage;
```

### bShotgun

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShotgun;
```

### SpawnGimmickClass

Header line 28 · C++ `public` · read/write in Blueprint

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
