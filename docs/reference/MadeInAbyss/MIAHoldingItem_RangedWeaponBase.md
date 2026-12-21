# AMIAHoldingItem_RangedWeaponBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItem_RangedWeaponBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAHoldingItem_RangedWeaponBase : public AMIAHoldingItemWithAsyncLoadBase, public IMIARangedAttackInterface
```

## Inheritance and interfaces

- [AMIAHoldingItemWithAsyncLoadBase](MIAHoldingItemWithAsyncLoadBase.md)
- [IMIARangedAttackInterface](MIARangedAttackInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [GetBulletClass](#fn-getbulletclass) | pure |

<a id="fn-getbulletclass"></a>
### GetBulletClass

Header line 37 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
TSubclassOf<AMIAProjectileBase> GetBulletClass(int32 BulletID) const;
```

**Target:** a live `AMIAHoldingItem_RangedWeaponBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BulletID` | Input | `int32` | — |
| Return value | Output | `TSubclassOf<AMIAProjectileBase>` | [AMIAProjectileBase](MIAProjectileBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MaxRange

Header line 15 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxRange;
```

### Crosshair_MinSpreadDegree

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Crosshair_MinSpreadDegree;
```

### Crosshair_MaxSpreadDegree

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Crosshair_MaxSpreadDegree;
```

### BulletClasses

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, TSubclassOf<AMIAProjectileBase>> BulletClasses;
```

Connected types: [AMIAProjectileBase](MIAProjectileBase.md).

### RefCharaStatus

Header line 28 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIACharacterStatus* RefCharaStatus;
```

Connected types: [UMIACharacterStatus](MIACharacterStatus.md).

### LoadedBulletNum

Header line 31 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 LoadedBulletNum;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAHoldingItem_BowBase](MIAHoldingItem_BowBase.md) | inherits | parent / interface |
| [AMIAHoldingItem_GrenadeWeaponBase](MIAHoldingItem_GrenadeWeaponBase.md) | inherits | parent / interface |
| [AMIAHoldingItem_HandgunBase](MIAHoldingItem_HandgunBase.md) | inherits | parent / interface |
| [UMIAGA_Player_AimBase](MIAGA_Player_AimBase.md) | property | `RefWeapon` |
| [UMIAGA_Player_AimReloadBase](MIAGA_Player_AimReloadBase.md) | property | `RefWeapon` |
