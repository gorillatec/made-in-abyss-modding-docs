# FMIARisingLoadSetting

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured rising load setting data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIARisingLoadSetting">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIARisingLoadSetting : public FTableRowBase
```

## Inheritance and interfaces

- `FTableRowBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RisingLoadValue


<!-- auto-summary:fields:RisingLoadValue -->

> **Summary.** Numeric value for rising load value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RisingLoadValue;
```

### RisingLoadGaugeMax


<!-- auto-summary:fields:RisingLoadGaugeMax -->

> **Summary.** Numeric value for rising load gauge max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RisingLoadGaugeMax;
```

### RisingLoadResistanceFctor


<!-- auto-summary:fields:RisingLoadResistanceFctor -->

> **Summary.** Numeric value for rising load resistance fctor.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RisingLoadResistanceFctor;
```

### LifeSubtraction


<!-- auto-summary:fields:LifeSubtraction -->

> **Summary.** Numeric value for life subtraction.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LifeSubtraction;
```

### SatietySubtraction


<!-- auto-summary:fields:SatietySubtraction -->

> **Summary.** Numeric value for satiety subtraction.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SatietySubtraction;
```

### LifeReductionLimiter


<!-- auto-summary:fields:LifeReductionLimiter -->

> **Summary.** Numeric value for life reduction limiter.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LifeReductionLimiter;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIACharaStatusSetting](MIACharaStatusSetting.md) | property | `RisingLoadSettings` |
