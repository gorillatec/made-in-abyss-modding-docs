# FMIASeekerAttackParamForImport

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured seeker attack param for import data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerAttackParamForImport">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerAttackParamForImport : public FTableRowBase
```

## Inheritance and interfaces

- `FTableRowBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SkillLevel


<!-- auto-summary:fields:SkillLevel -->

> **Summary.** Numeric value for skill level.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SkillLevel;
```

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

### HitStopTimeDilation


<!-- auto-summary:fields:HitStopTimeDilation -->

> **Summary.** Numeric value for hit stop time dilation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float HitStopTimeDilation;
```

### HitStopDuration


<!-- auto-summary:fields:HitStopDuration -->

> **Summary.** Timing value for hit stop duration.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float HitStopDuration;
```

### bGlobalHitStop


<!-- auto-summary:fields:bGlobalHitStop -->

> **Summary.** Boolean flag for global hit stop.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bGlobalHitStop;
```

### CutInCameraName


<!-- auto-summary:fields:CutInCameraName -->

> **Summary.** Text used for cut in camera name.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FString CutInCameraName;
```

### CutInCameraChance


<!-- auto-summary:fields:CutInCameraChance -->

> **Summary.** Numeric value for cut in camera chance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CutInCameraChance;
```
