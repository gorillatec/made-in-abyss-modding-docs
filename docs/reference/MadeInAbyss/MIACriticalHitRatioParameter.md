# FMIACriticalHitRatioParameter

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
struct FMIACriticalHitRatioParameter
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Ratio

Header line 9 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Ratio;
```

### DamageRatio

Header line 12 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DamageRatio;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIABattleCalcSettings](MIABattleCalcSettings.md) | property | `CriticalHitRatioTable1` |
| [UMIABattleCalcSettings](MIABattleCalcSettings.md) | property | `CriticalHitRatioTable2` |
| [UMIABattleCalcSettings](MIABattleCalcSettings.md) | property | `CriticalHitRatioTable3` |
| [UMIABattleCalcSettings](MIABattleCalcSettings.md) | property | `CriticalHitRatioTable4` |
| [UMIABattleCalcSettings](MIABattleCalcSettings.md) | property | `CriticalHitRatioTable5` |
