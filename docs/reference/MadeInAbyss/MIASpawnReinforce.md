# AMIASpawnReinforce

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines spawn reinforce gameplay or editor data and behavior; extends spawn base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASpawnReinforce">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIASpawnReinforce : public AMIASpawnBase
```

## Inheritance and interfaces

- [AMIASpawnBase](MIASpawnBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### StartInhabitNum


<!-- auto-summary:fields:StartInhabitNum -->

> **Summary.** Number or size of start inhabit num.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 StartInhabitNum;
```

### SpawnMax


<!-- auto-summary:fields:SpawnMax -->

> **Summary.** Numeric value for spawn max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SpawnMax;
```

### RefillConditions


<!-- auto-summary:fields:RefillConditions -->

> **Summary.** Numeric value for refill conditions.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 RefillConditions;
```

### RefillNum


<!-- auto-summary:fields:RefillNum -->

> **Summary.** Number or size of refill num.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 RefillNum;
```

### RareEnemy


<!-- auto-summary:fields:RareEnemy -->

> **Summary.** Stored rare enemy value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AMIAEnemyBase> RareEnemy;
```

Connected types: [AMIAEnemyBase](MIAEnemyBase.md).

### RareEnemyRate


<!-- auto-summary:fields:RareEnemyRate -->

> **Summary.** Rate or multiplier for rare enemy rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RareEnemyRate;
```
