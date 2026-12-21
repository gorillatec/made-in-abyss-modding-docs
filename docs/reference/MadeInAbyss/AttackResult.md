# FAttackResult

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups attack result fields including b blue poison, b critical into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.AttackResult">Open this type in the interactive class reference</a>

```cpp
struct FAttackResult
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Damage


<!-- auto-summary:fields:Damage -->

> **Summary.** Numeric value for damage.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Damage;
```

### bCritical


<!-- auto-summary:fields:bCritical -->

> **Summary.** Boolean flag for critical.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCritical;
```

### bWeak


<!-- auto-summary:fields:bWeak -->

> **Summary.** Boolean flag for weak.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bWeak;
```

### bBluePoison


<!-- auto-summary:fields:bBluePoison -->

> **Summary.** Boolean flag for blue poison.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bBluePoison;
```

### bRedPoison


<!-- auto-summary:fields:bRedPoison -->

> **Summary.** Boolean flag for red poison.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bRedPoison;
```

### bTamaPoison


<!-- auto-summary:fields:bTamaPoison -->

> **Summary.** Boolean flag for tama poison.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bTamaPoison;
```

### bNumbness


<!-- auto-summary:fields:bNumbness -->

> **Summary.** Boolean flag for numbness.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNumbness;
```

### WeaponKind


<!-- auto-summary:fields:WeaponKind -->

> **Summary.** Category or mode used for weapon kind.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWeaponKind WeaponKind;
```

Connected types: [EWeaponKind](EWeaponKind.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIADamageCauser](MIADamageCauser.md) | property | `AttackResult` |
| [AMIAHoldingItem_MeleeWeaponBase](MIAHoldingItem_MeleeWeaponBase.md) | Input | [BP_OnHit / inAttackResult](MIAHoldingItem_MeleeWeaponBase.md#fn-bp_onhit) |
| [UMIABattleFunctionLibrary](MIABattleFunctionLibrary.md) | Input | [GetDamageTypeClassFromAttackResult / AttackResult](MIABattleFunctionLibrary.md#fn-getdamagetypeclassfromattackresult) |
| [UMIABattleFunctionLibrary](MIABattleFunctionLibrary.md) | Input | [GetDamageTypeFromAttackResult / AttackResult](MIABattleFunctionLibrary.md#fn-getdamagetypefromattackresult) |
| [UMIABattleFunctionLibrary](MIABattleFunctionLibrary.md) | Output reference | [CalcAttackResultFromMeleeWeapon / AttackResult](MIABattleFunctionLibrary.md#fn-calcattackresultfrommeleeweapon) |
| [UMIABattleFunctionLibrary](MIABattleFunctionLibrary.md) | Output reference | [CalcAttackResultFromProjectile / AttackResult](MIABattleFunctionLibrary.md#fn-calcattackresultfromprojectile) |
