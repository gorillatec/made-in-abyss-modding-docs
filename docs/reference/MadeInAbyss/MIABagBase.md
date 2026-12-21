# FMIABagBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups bag base fields including add max weight, items into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABagBase">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIABagBase
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Items


<!-- auto-summary:fields:Items -->

> **Summary.** Collection of items values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAItem> Items;
```

Connected types: [FMIAItem](MIAItem.md).

### AddMaxWeight


<!-- auto-summary:fields:AddMaxWeight -->

> **Summary.** Numeric value for add max weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AddMaxWeight;
```

### WeightIncreaseRate


<!-- auto-summary:fields:WeightIncreaseRate -->

> **Summary.** Rate or multiplier for weight increase rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float WeightIncreaseRate;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIABackPack](MIABackPack.md) | inherits | parent / interface |
| [FMIAImportantBag](MIAImportantBag.md) | inherits | parent / interface |
| [FMIAItemBox](MIAItemBox.md) | inherits | parent / interface |
| [FMIASubPack](MIASubPack.md) | inherits | parent / interface |
