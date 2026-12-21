# AMIADamageCauser

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines damage causer gameplay or editor data and behavior; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIADamageCauser">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIADamageCauser : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [GetDamageValue](#fn-getdamagevalue) | pure |
| [GetCauserWeaponKind](#fn-getcauserweaponkind) | pure |

<a id="fn-getdamagevalue"></a>
### GetDamageValue


<!-- auto-summary:methods:GetDamageValue -->

> **Summary.** Returns damage value.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetDamageValue() const;
```

**Target:** a live `AMIADamageCauser` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcauserweaponkind"></a>
### GetCauserWeaponKind


<!-- auto-summary:methods:GetCauserWeaponKind -->

> **Summary.** Returns causer weapon kind.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
EWeaponKind GetCauserWeaponKind() const;
```

**Target:** a live `AMIADamageCauser` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `EWeaponKind` | [EWeaponKind](EWeaponKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Causer


<!-- auto-summary:fields:Causer -->

> **Summary.** Reference to the causer object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* Causer;
```

### DamageType


<!-- auto-summary:fields:DamageType -->

> **Summary.** Stored damage type value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIADamageType DamageType;
```

Connected types: [FMIADamageType](MIADamageType.md).

### AttackResult


<!-- auto-summary:fields:AttackResult -->

> **Summary.** Stored attack result value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FAttackResult AttackResult;
```

Connected types: [FAttackResult](AttackResult.md).

### OverwriteDamageReactStrengthType


<!-- auto-summary:fields:OverwriteDamageReactStrengthType -->

> **Summary.** Category or mode used for overwrite damage react strength type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIADamageReactStrengthType OverwriteDamageReactStrengthType;
```

Connected types: [EMIADamageReactStrengthType](EMIADamageReactStrengthType.md).
