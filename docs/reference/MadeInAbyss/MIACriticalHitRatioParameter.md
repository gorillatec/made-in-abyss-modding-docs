# FMIACriticalHitRatioParameter

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups critical hit ratio parameter fields including damage ratio, ratio into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACriticalHitRatioParameter">Open this type in the interactive class reference</a>

```cpp
struct FMIACriticalHitRatioParameter
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Ratio


<!-- auto-summary:fields:Ratio -->

> **Summary.** Rate or multiplier for ratio.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Ratio;
```

### DamageRatio


<!-- auto-summary:fields:DamageRatio -->

> **Summary.** Rate or multiplier for damage ratio.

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
