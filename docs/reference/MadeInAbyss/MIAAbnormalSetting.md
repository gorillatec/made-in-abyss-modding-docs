# FMIAAbnormalSetting

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups abnormal setting fields including effect time, life decrease interval into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAbnormalSetting">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAAbnormalSetting : public FTableRowBase
```

## Inheritance and interfaces

- `FTableRowBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Name


<!-- auto-summary:fields:Name -->

> **Summary.** Text used for name.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FString Name;
```

### LifeDecreaseRatio


<!-- auto-summary:fields:LifeDecreaseRatio -->

> **Summary.** Rate or multiplier for life decrease ratio.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LifeDecreaseRatio;
```

### LifeDecreaseInterval


<!-- auto-summary:fields:LifeDecreaseInterval -->

> **Summary.** Numeric value for life decrease interval.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LifeDecreaseInterval;
```

### EffectTime


<!-- auto-summary:fields:EffectTime -->

> **Summary.** Timing value for effect time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float EffectTime;
```

### SpeedReductionRate


<!-- auto-summary:fields:SpeedReductionRate -->

> **Summary.** Rate or multiplier for speed reduction rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SpeedReductionRate;
```

### SatietyDecreaseMag


<!-- auto-summary:fields:SatietyDecreaseMag -->

> **Summary.** Numeric value for satiety decrease mag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SatietyDecreaseMag;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAAbnormalInfomation](MIAAbnormalInfomation.md) | property | `EnemySettings` |
| [UMIAAbnormalInfomation](MIAAbnormalInfomation.md) | property | `Settings` |
