# UMIADamageTypeBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 10 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bDoT: 1;
```

### bCurse

Header line 13 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bCurse: 1;
```

### bFatigue

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bFatigue: 1;
```

### bArmInjury

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bArmInjury: 1;
```

### bFootInjury

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bFootInjury: 1;
```

### bBluePoison

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bBluePoison: 1;
```

### bRedPoison

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bRedPoison: 1;
```

### bTamaPoison

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bTamaPoison: 1;
```

### bNumbness

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bNumbness: 1;
```

### bFall

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bFall: 1;
```

### bPhysiology

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bPhysiology: 1;
```

### bWeak

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bWeak: 1;
```

### bCritical

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bCritical: 1;
```

### bQTE

Header line 49 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bQTE: 1;
```

### bOzenCatchPC

Header line 52 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bOzenCatchPC: 1;
```

### bOzenThrewPC

Header line 55 · C++ `public` · read/write in Blueprint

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
