# UMIAAttributeSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines attribute set gameplay or editor data and behavior; extends attribute set.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAttributeSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAttributeSet : public UAttributeSet
```

## Inheritance and interfaces

- `UAttributeSet` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MaxHealth


<!-- auto-summary:fields:MaxHealth -->

> **Summary.** Stored max health value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayAttributeData MaxHealth;
```

### Health


<!-- auto-summary:fields:Health -->

> **Summary.** Stored health value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayAttributeData Health;
```

### MoveSpeed


<!-- auto-summary:fields:MoveSpeed -->

> **Summary.** Rate or multiplier for move speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayAttributeData MoveSpeed;
```

### AttackPower


<!-- auto-summary:fields:AttackPower -->

> **Summary.** Stored attack power value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayAttributeData AttackPower;
```

### DefensePower


<!-- auto-summary:fields:DefensePower -->

> **Summary.** Stored defense power value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayAttributeData DefensePower;
```

### Damage


<!-- auto-summary:fields:Damage -->

> **Summary.** Stored damage value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayAttributeData Damage;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACharacterBase](MIACharacterBase.md) | property | `AttributeSet` |
