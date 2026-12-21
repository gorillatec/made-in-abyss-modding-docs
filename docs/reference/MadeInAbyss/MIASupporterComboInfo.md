# FMIASupporterComboInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups supporter combo information fields including attack damage, attack range into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASupporterComboInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIASupporterComboInfo : public FTableRowBase
```

## Inheritance and interfaces

- `FTableRowBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MotionID


<!-- auto-summary:fields:MotionID -->

> **Summary.** Identifier for motion.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 MotionID;
```

### Montage


<!-- auto-summary:fields:Montage -->

> **Summary.** Reference to the montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Montage;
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
