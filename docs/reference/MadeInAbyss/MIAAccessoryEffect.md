# FMIAAccessoryEffect

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups accessory effect fields including effect, effect2 into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAccessoryEffect">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAAccessoryEffect : public FTableRowBase
```

## Inheritance and interfaces

- `FTableRowBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ID


<!-- auto-summary:fields:ID -->

> **Summary.** Identifier for the associated record.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ID;
```

### Effect


<!-- auto-summary:fields:Effect -->

> **Summary.** Category or mode used for effect.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EAccEffectKind Effect;
```

Connected types: [EAccEffectKind](EAccEffectKind.md).

### Value


<!-- auto-summary:fields:Value -->

> **Summary.** Numeric value for value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Value;
```

### Effect2


<!-- auto-summary:fields:Effect2 -->

> **Summary.** Category or mode used for effect2.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EAccEffectKind Effect2;
```

Connected types: [EAccEffectKind](EAccEffectKind.md).

### Value2


<!-- auto-summary:fields:Value2 -->

> **Summary.** Numeric value for value2.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Value2;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetMIAAccessoryEffect](MIADatabaseFunctionLibrary.md#fn-getmiaaccessoryeffect) |
