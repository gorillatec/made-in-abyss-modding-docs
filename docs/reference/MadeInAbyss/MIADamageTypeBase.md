# UMIADamageTypeBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared damage type behavior and data; extends damage type.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIADamageTypeBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIADamageTypeBase : public UDamageType
```

## Inheritance and interfaces

- `UDamageType` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bDoT


<!-- auto-summary:fields:bDoT -->

> **Summary.** Boolean flag for do t.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bDoT: 1;
```

### bCurse


<!-- auto-summary:fields:bCurse -->

> **Summary.** Boolean flag for curse.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bCurse: 1;
```

### bFatigue


<!-- auto-summary:fields:bFatigue -->

> **Summary.** Boolean flag for fatigue.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bFatigue: 1;
```

### bArmInjury


<!-- auto-summary:fields:bArmInjury -->

> **Summary.** Boolean flag for arm injury.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bArmInjury: 1;
```

### bFootInjury


<!-- auto-summary:fields:bFootInjury -->

> **Summary.** Boolean flag for foot injury.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bFootInjury: 1;
```

### bBluePoison


<!-- auto-summary:fields:bBluePoison -->

> **Summary.** Boolean flag for blue poison.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bBluePoison: 1;
```

### bRedPoison


<!-- auto-summary:fields:bRedPoison -->

> **Summary.** Boolean flag for red poison.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bRedPoison: 1;
```

### bTamaPoison


<!-- auto-summary:fields:bTamaPoison -->

> **Summary.** Boolean flag for tama poison.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bTamaPoison: 1;
```

### bNumbness


<!-- auto-summary:fields:bNumbness -->

> **Summary.** Boolean flag for numbness.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bNumbness: 1;
```

### bFall


<!-- auto-summary:fields:bFall -->

> **Summary.** Boolean flag for fall.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bFall: 1;
```

### bPhysiology


<!-- auto-summary:fields:bPhysiology -->

> **Summary.** Boolean flag for physiology.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bPhysiology: 1;
```

### bWeak


<!-- auto-summary:fields:bWeak -->

> **Summary.** Boolean flag for weak.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bWeak: 1;
```

### bCritical


<!-- auto-summary:fields:bCritical -->

> **Summary.** Boolean flag for critical.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bCritical: 1;
```

### bQTE


<!-- auto-summary:fields:bQTE -->

> **Summary.** Boolean flag for Quick Time Event.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bQTE: 1;
```

### bOzenCatchPC


<!-- auto-summary:fields:bOzenCatchPC -->

> **Summary.** Boolean flag for ozen catch pc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bOzenCatchPC: 1;
```

### bOzenThrewPC


<!-- auto-summary:fields:bOzenThrewPC -->

> **Summary.** Boolean flag for ozen threw pc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bOzenThrewPC: 1;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAEnemyBase](MIAEnemyBase.md) | Input | [EventSendDamage / DamageTypeClass](MIAEnemyBase.md#fn-eventsenddamage) |
| [AMIAEnemyBase](MIAEnemyBase.md) | Output reference | [GetCalcedAttackValue / DamageType](MIAEnemyBase.md#fn-getcalcedattackvalue) |
| [AMIAEnemyBase](MIAEnemyBase.md) | returns | [GetDamageType](MIAEnemyBase.md#fn-getdamagetype) |
| [AMIASeekerBase](MIASeekerBase.md) | Input | [BP_OnPostTakeDamage / DamageType](MIASeekerBase.md#fn-bp_onposttakedamage) |
| [ULibUtilities](LibUtilities.md) | returns | [GetDamageType](LibUtilities.md#fn-getdamagetype) |
| [UMIADamageType_AbyssCurse](MIADamageType_AbyssCurse.md) | inherits | parent / interface |
| [UMIADamageType_AoE](MIADamageType_AoE.md) | inherits | parent / interface |
| [UMIADamageType_ArmInjury](MIADamageType_ArmInjury.md) | inherits | parent / interface |
| [UMIADamageType_BluePoison](MIADamageType_BluePoison.md) | inherits | parent / interface |
| [UMIADamageType_BluePoisonAndArmInjury](MIADamageType_BluePoisonAndArmInjury.md) | inherits | parent / interface |
| [UMIADamageType_BluePoisonAndFootInjury](MIADamageType_BluePoisonAndFootInjury.md) | inherits | parent / interface |
| [UMIADamageType_Critical](MIADamageType_Critical.md) | inherits | parent / interface |
| [UMIADamageType_Fall](MIADamageType_Fall.md) | inherits | parent / interface |
| [UMIADamageType_Fatigue](MIADamageType_Fatigue.md) | inherits | parent / interface |
| [UMIADamageType_FootInjury](MIADamageType_FootInjury.md) | inherits | parent / interface |
| [UMIADamageType_Normal](MIADamageType_Normal.md) | inherits | parent / interface |
| [UMIADamageType_Numbness](MIADamageType_Numbness.md) | inherits | parent / interface |
| [UMIADamageType_NumbnessAndArmInjury](MIADamageType_NumbnessAndArmInjury.md) | inherits | parent / interface |
| [UMIADamageType_NumbnessAndFootInjury](MIADamageType_NumbnessAndFootInjury.md) | inherits | parent / interface |
| [UMIADamageType_Physiology](MIADamageType_Physiology.md) | inherits | parent / interface |
| [UMIADamageType_QTE](MIADamageType_QTE.md) | inherits | parent / interface |
| [UMIADamageType_RedPoison](MIADamageType_RedPoison.md) | inherits | parent / interface |
| [UMIADamageType_RedPoisonAndArmInjury](MIADamageType_RedPoisonAndArmInjury.md) | inherits | parent / interface |
| [UMIADamageType_RedPoisonAndFootInjury](MIADamageType_RedPoisonAndFootInjury.md) | inherits | parent / interface |
| [UMIADamageType_TamaPoison](MIADamageType_TamaPoison.md) | inherits | parent / interface |
| [UMIADamageType_TamaPoisonAndArmInjury](MIADamageType_TamaPoisonAndArmInjury.md) | inherits | parent / interface |
| [UMIADamageType_TamaPoisonAndFootInjury](MIADamageType_TamaPoisonAndFootInjury.md) | inherits | parent / interface |
| [UMIADamageType_Weak](MIADamageType_Weak.md) | inherits | parent / interface |
| [UMIADamageType_WeakCritical](MIADamageType_WeakCritical.md) | inherits | parent / interface |
| [UMIASeekerAbilityInterface](MIASeekerAbilityInterface.md) | Input | [OnPostTakeDamage / DamageType](MIASeekerAbilityInterface.md#fn-onposttakedamage) |
