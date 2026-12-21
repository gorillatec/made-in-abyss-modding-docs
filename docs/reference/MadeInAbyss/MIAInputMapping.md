# FMIAInputMapping

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups input mapping fields including action mappings, axis mappings into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAInputMapping">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAInputMapping
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ActionMappings


<!-- auto-summary:fields:ActionMappings -->

> **Summary.** Collection of action mappings values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FInputActionKeyMapping> ActionMappings;
```

### AxisMappings


<!-- auto-summary:fields:AxisMappings -->

> **Summary.** Collection of axis mappings values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FInputAxisKeyMapping> AxisMappings;
```

### UIActionMappings


<!-- auto-summary:fields:UIActionMappings -->

> **Summary.** Collection of user interface action mappings values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FInputActionKeyMapping> UIActionMappings;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGameInstance](MIAGameInstance.md) | property | `InputMapping` |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [CheckKeyConfigValue / InputMapping](MIAOptionControl.md#fn-checkkeyconfigvalue) |
