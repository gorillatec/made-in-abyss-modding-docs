# FMIAHitStopParam

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured hit stop param data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHitStopParam">Open this type in the interactive class reference</a>

```cpp
struct FMIAHitStopParam
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### HitStopTimeDilation


<!-- auto-summary:fields:HitStopTimeDilation -->

> **Summary.** Numeric value for hit stop time dilation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float HitStopTimeDilation;
```

### HitStopDuration


<!-- auto-summary:fields:HitStopDuration -->

> **Summary.** Timing value for hit stop duration.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float HitStopDuration;
```

### bGlobalHitStop


<!-- auto-summary:fields:bGlobalHitStop -->

> **Summary.** Boolean flag for global hit stop.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bGlobalHitStop;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASeekerAttackParam](MIASeekerAttackParam.md) | property | `HitStopParam` |
| [UMIASeekerInterface](MIASeekerInterface.md) | returns | [GetCurrentHitStopParam](MIASeekerInterface.md#fn-getcurrenthitstopparam) |
