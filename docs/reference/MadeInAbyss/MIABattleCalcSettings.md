# UMIABattleCalcSettings

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores battle calc settings configuration values; extends data asset.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABattleCalcSettings">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIABattleCalcSettings : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### EnemyBindModification


<!-- auto-summary:fields:EnemyBindModification -->

> **Summary.** Numeric value for enemy bind modification.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EnemyBindModification;
```

### EnemyInattentionModification


<!-- auto-summary:fields:EnemyInattentionModification -->

> **Summary.** Numeric value for enemy inattention modification.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EnemyInattentionModification;
```

### EnemyRankModification


<!-- auto-summary:fields:EnemyRankModification -->

> **Summary.** Stored enemy rank modification value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEnemyRankModification EnemyRankModification;
```

Connected types: [FMIAEnemyRankModification](MIAEnemyRankModification.md).

### CriticalHitRatioTable1


<!-- auto-summary:fields:CriticalHitRatioTable1 -->

> **Summary.** Collection of critical hit ratio table1 values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIACriticalHitRatioParameter> CriticalHitRatioTable1;
```

Connected types: [FMIACriticalHitRatioParameter](MIACriticalHitRatioParameter.md).

### CriticalHitRatioTable2


<!-- auto-summary:fields:CriticalHitRatioTable2 -->

> **Summary.** Collection of critical hit ratio table2 values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIACriticalHitRatioParameter> CriticalHitRatioTable2;
```

Connected types: [FMIACriticalHitRatioParameter](MIACriticalHitRatioParameter.md).

### CriticalHitRatioTable3


<!-- auto-summary:fields:CriticalHitRatioTable3 -->

> **Summary.** Collection of critical hit ratio table3 values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIACriticalHitRatioParameter> CriticalHitRatioTable3;
```

Connected types: [FMIACriticalHitRatioParameter](MIACriticalHitRatioParameter.md).

### CriticalHitRatioTable4


<!-- auto-summary:fields:CriticalHitRatioTable4 -->

> **Summary.** Collection of critical hit ratio table4 values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIACriticalHitRatioParameter> CriticalHitRatioTable4;
```

Connected types: [FMIACriticalHitRatioParameter](MIACriticalHitRatioParameter.md).

### CriticalHitRatioTable5


<!-- auto-summary:fields:CriticalHitRatioTable5 -->

> **Summary.** Collection of critical hit ratio table5 values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIACriticalHitRatioParameter> CriticalHitRatioTable5;
```

Connected types: [FMIACriticalHitRatioParameter](MIACriticalHitRatioParameter.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAGameModeBase](MIAGameModeBase.md) | property | `BattleCalcSettings` |
