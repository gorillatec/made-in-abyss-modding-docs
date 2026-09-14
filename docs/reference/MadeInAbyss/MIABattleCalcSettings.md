# UMIABattleCalcSettings

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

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

Header line 12 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EnemyBindModification;
```

### EnemyInattentionModification

Header line 15 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EnemyInattentionModification;
```

### EnemyRankModification

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEnemyRankModification EnemyRankModification;
```

Connected types: [FMIAEnemyRankModification](MIAEnemyRankModification.md).

### CriticalHitRatioTable1

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIACriticalHitRatioParameter> CriticalHitRatioTable1;
```

Connected types: [FMIACriticalHitRatioParameter](MIACriticalHitRatioParameter.md).

### CriticalHitRatioTable2

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIACriticalHitRatioParameter> CriticalHitRatioTable2;
```

Connected types: [FMIACriticalHitRatioParameter](MIACriticalHitRatioParameter.md).

### CriticalHitRatioTable3

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIACriticalHitRatioParameter> CriticalHitRatioTable3;
```

Connected types: [FMIACriticalHitRatioParameter](MIACriticalHitRatioParameter.md).

### CriticalHitRatioTable4

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIACriticalHitRatioParameter> CriticalHitRatioTable4;
```

Connected types: [FMIACriticalHitRatioParameter](MIACriticalHitRatioParameter.md).

### CriticalHitRatioTable5

Header line 33 · C++ `public` · read/write in Blueprint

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
