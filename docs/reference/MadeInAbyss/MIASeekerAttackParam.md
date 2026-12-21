# FMIASeekerAttackParam

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups seeker attack param fields including attack damage, attack range into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerAttackParam">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerAttackParam
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### AttackDamage


<!-- auto-summary:fields:AttackDamage -->

> **Summary.** Numeric value for attack damage.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttackDamage;
```

### AttackRange


<!-- auto-summary:fields:AttackRange -->

> **Summary.** Spatial limit or size for attack range.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttackRange;
```

### ForwardChargeRange


<!-- auto-summary:fields:ForwardChargeRange -->

> **Summary.** Spatial limit or size for forward charge range.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForwardChargeRange;
```

### ForwardChargeSpeed


<!-- auto-summary:fields:ForwardChargeSpeed -->

> **Summary.** Rate or multiplier for forward charge speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForwardChargeSpeed;
```

### KnockbackDirV


<!-- auto-summary:fields:KnockbackDirV -->

> **Summary.** Numeric value for knockback dir v.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float KnockbackDirV;
```

### KnockbackDirH


<!-- auto-summary:fields:KnockbackDirH -->

> **Summary.** Numeric value for knockback dir h.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float KnockbackDirH;
```

### KnockbackScale


<!-- auto-summary:fields:KnockbackScale -->

> **Summary.** Rate or multiplier for knockback scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float KnockbackScale;
```

### TargetSearchRange


<!-- auto-summary:fields:TargetSearchRange -->

> **Summary.** Spatial limit or size for target search range.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TargetSearchRange;
```

### TargetPriorityRange


<!-- auto-summary:fields:TargetPriorityRange -->

> **Summary.** Spatial limit or size for target priority range.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TargetPriorityRange;
```

### TargetFOV


<!-- auto-summary:fields:TargetFOV -->

> **Summary.** Numeric value for target field of view.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TargetFOV;
```

### HitStopParam


<!-- auto-summary:fields:HitStopParam -->

> **Summary.** Stored hit stop param value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHitStopParam HitStopParam;
```

Connected types: [FMIAHitStopParam](MIAHitStopParam.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIASeekerBase](MIASeekerBase.md) | returns | [GetNextMeleeAttackParam](MIASeekerBase.md#fn-getnextmeleeattackparam) |
| [FMIASeekerMeleeAttackInfo](MIASeekerMeleeAttackInfo.md) | property | `Param` |
| [UMIAGA_Player_Combo](MIAGA_Player_Combo.md) | property | `AttackParam` |
| [UMIASeekerInterface](MIASeekerInterface.md) | returns | [GetCurrentMeleeAttackParam](MIASeekerInterface.md#fn-getcurrentmeleeattackparam) |
| [UMIASeekerInterface](MIASeekerInterface.md) | returns | [GetMeleeAttackParamFromTag](MIASeekerInterface.md#fn-getmeleeattackparamfromtag) |
