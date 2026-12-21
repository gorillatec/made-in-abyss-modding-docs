# UMIACompositeSettingInfoSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines composite setting information set gameplay or editor data and behavior; extends data asset.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACompositeSettingInfoSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIACompositeSettingInfoSet : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MeleeAttackInfoSet


<!-- auto-summary:fields:MeleeAttackInfoSet -->

> **Summary.** Reference to the melee attack information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerMeleeAttackInfoSet* MeleeAttackInfoSet;
```

Connected types: [UMIASeekerMeleeAttackInfoSet](MIASeekerMeleeAttackInfoSet.md).

### MeleeAttackMontageInfoSet


<!-- auto-summary:fields:MeleeAttackMontageInfoSet -->

> **Summary.** Reference to the melee attack montage information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerMeleeAttackMontageInfoSet* MeleeAttackMontageInfoSet;
```

Connected types: [UMIASeekerMeleeAttackMontageInfoSet](MIASeekerMeleeAttackMontageInfoSet.md).

### RangedAttackInfoSet


<!-- auto-summary:fields:RangedAttackInfoSet -->

> **Summary.** Reference to the ranged attack information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerRangedAttackInfoSet* RangedAttackInfoSet;
```

Connected types: [UMIASeekerRangedAttackInfoSet](MIASeekerRangedAttackInfoSet.md).

### ComboInfoSet


<!-- auto-summary:fields:ComboInfoSet -->

> **Summary.** Reference to the combo information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerComboInfoSet* ComboInfoSet;
```

Connected types: [UMIASeekerComboInfoSet](MIASeekerComboInfoSet.md).

### DamageReactInfoSet


<!-- auto-summary:fields:DamageReactInfoSet -->

> **Summary.** Reference to the damage react information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerDamageReactInfoSet* DamageReactInfoSet;
```

Connected types: [UMIASeekerDamageReactInfoSet](MIASeekerDamageReactInfoSet.md).

### DyingAndDeathInfoSet


<!-- auto-summary:fields:DyingAndDeathInfoSet -->

> **Summary.** Reference to the dying and death information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerDyingAndDeathInfoSet* DyingAndDeathInfoSet;
```

Connected types: [UMIASeekerDyingAndDeathInfoSet](MIASeekerDyingAndDeathInfoSet.md).

### EvadeInfoSet


<!-- auto-summary:fields:EvadeInfoSet -->

> **Summary.** Reference to the evade information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerEvadeInfoSet* EvadeInfoSet;
```

Connected types: [UMIASeekerEvadeInfoSet](MIASeekerEvadeInfoSet.md).

### LayeredBlendInfoSet


<!-- auto-summary:fields:LayeredBlendInfoSet -->

> **Summary.** Reference to the layered blend information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerLayeredBlendInfoSet* LayeredBlendInfoSet;
```

Connected types: [UMIASeekerLayeredBlendInfoSet](MIASeekerLayeredBlendInfoSet.md).

### JumpInfoSet


<!-- auto-summary:fields:JumpInfoSet -->

> **Summary.** Reference to the jump information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerJumpInfoSet* JumpInfoSet;
```

Connected types: [UMIASeekerJumpInfoSet](MIASeekerJumpInfoSet.md).

### LockOnInfoSet


<!-- auto-summary:fields:LockOnInfoSet -->

> **Summary.** Reference to the lock on information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerLockOnInfoSet* LockOnInfoSet;
```

Connected types: [UMIASeekerLockOnInfoSet](MIASeekerLockOnInfoSet.md).

### MiddleWaistInfoSet


<!-- auto-summary:fields:MiddleWaistInfoSet -->

> **Summary.** Reference to the middle waist information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASeekerMiddleWaistInfoSet* MiddleWaistInfoSet;
```

Connected types: [UMIASeekerMiddleWaistInfoSet](MIASeekerMiddleWaistInfoSet.md).

### ClimbInfoSet


<!-- auto-summary:fields:ClimbInfoSet -->

> **Summary.** Reference to the climb information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerClimbInfoSet* ClimbInfoSet;
```

Connected types: [UMIAPlayerClimbInfoSet](MIAPlayerClimbInfoSet.md).

### RopeInfoSet


<!-- auto-summary:fields:RopeInfoSet -->

> **Summary.** Reference to the rope information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerRopeInfoSet* RopeInfoSet;
```

Connected types: [UMIAPlayerRopeInfoSet](MIAPlayerRopeInfoSet.md).

### CliffStaggerBackInfoSet


<!-- auto-summary:fields:CliffStaggerBackInfoSet -->

> **Summary.** Reference to the cliff stagger back information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerCliffStaggerBackInfoSet* CliffStaggerBackInfoSet;
```

Connected types: [UMIAPlayerCliffStaggerBackInfoSet](MIAPlayerCliffStaggerBackInfoSet.md).

### StumbleInfoSet


<!-- auto-summary:fields:StumbleInfoSet -->

> **Summary.** Reference to the stumble information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerStumbleInfoSet* StumbleInfoSet;
```

Connected types: [UMIAPlayerStumbleInfoSet](MIAPlayerStumbleInfoSet.md).

### AbyssCursingMontageInfoSet


<!-- auto-summary:fields:AbyssCursingMontageInfoSet -->

> **Summary.** Reference to the abyss cursing montage information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerAbyssCursingMontageInfoSet* AbyssCursingMontageInfoSet;
```

Connected types: [UMIAPlayerAbyssCursingMontageInfoSet](MIAPlayerAbyssCursingMontageInfoSet.md).

### MiscMontageInfoSet


<!-- auto-summary:fields:MiscMontageInfoSet -->

> **Summary.** Reference to the misc montage information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerMiscMontageInfoSet* MiscMontageInfoSet;
```

Connected types: [UMIAPlayerMiscMontageInfoSet](MIAPlayerMiscMontageInfoSet.md).

### DetrimentalEffectInfoSet


<!-- auto-summary:fields:DetrimentalEffectInfoSet -->

> **Summary.** Reference to the detrimental effect information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPlayerDetrimentalEffectInfoSet* DetrimentalEffectInfoSet;
```

Connected types: [UMIAPlayerDetrimentalEffectInfoSet](MIAPlayerDetrimentalEffectInfoSet.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIASeekerBase](MIASeekerBase.md) | property | `SettingInfoSet` |
