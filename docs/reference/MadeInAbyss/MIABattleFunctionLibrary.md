# UMIABattleFunctionLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides reusable battle helper functions; extends blueprint function library.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABattleFunctionLibrary">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIABattleFunctionLibrary : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [GetOwnerCauserFromDamageCauser](#fn-getownercauserfromdamagecauser) | pure; static |
| [GetDamageTypeFromAttackResult](#fn-getdamagetypefromattackresult) | pure; static |
| [GetDamageTypeClassFromAttackResult](#fn-getdamagetypeclassfromattackresult) | pure; static |
| [CalcDamageFromEnemy](#fn-calcdamagefromenemy) | pure; static |
| [CalcAttackResultFromProjectile](#fn-calcattackresultfromprojectile) | pure; static |
| [CalcAttackResultFromMeleeWeapon](#fn-calcattackresultfrommeleeweapon) | pure; static |

<a id="fn-getownercauserfromdamagecauser"></a>
### GetOwnerCauserFromDamageCauser


<!-- auto-summary:methods:GetOwnerCauserFromDamageCauser -->

> **Summary.** Returns nullptr.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static AActor* GetOwnerCauserFromDamageCauser(const AActor* DamageCauser);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `DamageCauser` | Input | `const AActor*` | — |
| Return value | Output | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdamagetypefromattackresult"></a>
### GetDamageTypeFromAttackResult


<!-- auto-summary:methods:GetDamageTypeFromAttackResult -->

> **Summary.** Returns damage type from attack result.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FMIADamageType GetDamageTypeFromAttackResult(const FAttackResult& AttackResult, const TSubclassOf<UDamageType> ExtraDamageTypeClass);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AttackResult` | Input | `const FAttackResult&` | [FAttackResult](AttackResult.md) |
| `ExtraDamageTypeClass` | Input | `const TSubclassOf<UDamageType>` | — |
| Return value | Output | `FMIADamageType` | [FMIADamageType](MIADamageType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdamagetypeclassfromattackresult"></a>
### GetDamageTypeClassFromAttackResult


<!-- auto-summary:methods:GetDamageTypeClassFromAttackResult -->

> **Summary.** The two flags select one of four class getters.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static TSubclassOf<UDamageType> GetDamageTypeClassFromAttackResult(const FAttackResult& AttackResult);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AttackResult` | Input | `const FAttackResult&` | [FAttackResult](AttackResult.md) |
| Return value | Output | `TSubclassOf<UDamageType>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcdamagefromenemy"></a>
### CalcDamageFromEnemy


<!-- auto-summary:methods:CalcDamageFromEnemy -->

> **Summary.** Calculates damage from enemy.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static float CalcDamageFromEnemy(const AMIAEnemyBase* Attacker, const AActor* DamagedActor);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Attacker` | Input | `const AMIAEnemyBase*` | [AMIAEnemyBase](MIAEnemyBase.md) |
| `DamagedActor` | Input | `const AActor*` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcattackresultfromprojectile"></a>
### CalcAttackResultFromProjectile


<!-- auto-summary:methods:CalcAttackResultFromProjectile -->

> **Summary.** Calculates attack result from projectile.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static void CalcAttackResultFromProjectile(FAttackResult& AttackResult, const AMIAProjectileBase* Projectile, const AActor* DamagedActor, const UPrimitiveComponent* Collision, const float OffensiveScale);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AttackResult` | Output reference | `FAttackResult&` | [FAttackResult](AttackResult.md) |
| `Projectile` | Input | `const AMIAProjectileBase*` | [AMIAProjectileBase](MIAProjectileBase.md) |
| `DamagedActor` | Input | `const AActor*` | — |
| `Collision` | Input | `const UPrimitiveComponent*` | — |
| `OffensiveScale` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcattackresultfrommeleeweapon"></a>
### CalcAttackResultFromMeleeWeapon


<!-- auto-summary:methods:CalcAttackResultFromMeleeWeapon -->

> **Summary.** Calculates melee attack outcome from the attack and defender data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static void CalcAttackResultFromMeleeWeapon(FAttackResult& AttackResult, const AActor* Attacker, const AActor* Target, const UPrimitiveComponent* Collision);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AttackResult` | Output reference | `FAttackResult&` | [FAttackResult](AttackResult.md) |
| `Attacker` | Input | `const AActor*` | — |
| `Target` | Input | `const AActor*` | — |
| `Collision` | Input | `const UPrimitiveComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
