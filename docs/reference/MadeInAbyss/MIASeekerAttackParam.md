# FMIASeekerAttackParam

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerAttackParam">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerAttackParam
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### AttackDamage

Header line 10 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttackDamage;
```

### AttackRange

Header line 13 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttackRange;
```

### ForwardChargeRange

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForwardChargeRange;
```

### ForwardChargeSpeed

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ForwardChargeSpeed;
```

### KnockbackDirV

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float KnockbackDirV;
```

### KnockbackDirH

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float KnockbackDirH;
```

### KnockbackScale

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float KnockbackScale;
```

### TargetSearchRange

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TargetSearchRange;
```

### TargetPriorityRange

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TargetPriorityRange;
```

### TargetFOV

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TargetFOV;
```

### HitStopParam

Header line 40 · C++ `public` · read/write in Blueprint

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
