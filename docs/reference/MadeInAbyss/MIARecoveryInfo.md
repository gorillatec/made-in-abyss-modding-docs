# FMIARecoveryInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups recovery information fields including detoxification, life into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIARecoveryInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIARecoveryInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Life


<!-- auto-summary:fields:Life -->

> **Summary.** Numeric value for life.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Life;
```

### Satiety


<!-- auto-summary:fields:Satiety -->

> **Summary.** Numeric value for satiety.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Satiety;
```

### Stamina


<!-- auto-summary:fields:Stamina -->

> **Summary.** Numeric value for stamina.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Stamina;
```

### Detoxification


<!-- auto-summary:fields:Detoxification -->

> **Summary.** Numeric value for detoxification.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Detoxification;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetItemRecoveryInfo](MIADatabaseFunctionLibrary.md#fn-getitemrecoveryinfo) |
