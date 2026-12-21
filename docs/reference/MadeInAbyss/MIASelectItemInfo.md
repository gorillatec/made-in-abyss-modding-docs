# FMIASelectItemInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups select item information fields including index, item into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASelectItemInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIASelectItemInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Kind


<!-- auto-summary:fields:Kind -->

> **Summary.** Category or mode used for kind.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ESelectItemKind Kind;
```

Connected types: [ESelectItemKind](ESelectItemKind.md).

### Item


<!-- auto-summary:fields:Item -->

> **Summary.** Stored item value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAItem Item;
```

Connected types: [FMIAItem](MIAItem.md).

### Index


<!-- auto-summary:fields:Index -->

> **Summary.** Position of the selected entry in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Index;
```

### Work


<!-- auto-summary:fields:Work -->

> **Summary.** Numeric value for work.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Work;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [EquipItem / SelInfo](MIAMenuItemListInfomation.md#fn-equipitem) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [IsEquipItem / SelInfo](MIAMenuItemListInfomation.md#fn-isequipitem) |
