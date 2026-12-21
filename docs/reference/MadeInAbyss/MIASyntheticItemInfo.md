# FMIASyntheticItemInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups synthetic item information fields including category, identifier into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASyntheticItemInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIASyntheticItemInfo : public FTableRowBase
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

### SortId


<!-- auto-summary:fields:SortId -->

> **Summary.** Identifier for sort.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SortId;
```

### Index


<!-- auto-summary:fields:Index -->

> **Summary.** Position of the selected entry in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Index;
```

### Category


<!-- auto-summary:fields:Category -->

> **Summary.** Category or mode used for category.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ESyntheticCategory Category;
```

Connected types: [ESyntheticCategory](ESyntheticCategory.md).

### Synthesis


<!-- auto-summary:fields:Synthesis -->

> **Summary.** Numeric value for synthesis.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Synthesis;
```

### Materials


<!-- auto-summary:fields:Materials -->

> **Summary.** Collection of materials values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIANumItem> Materials;
```

Connected types: [FMIANumItem](MIANumItem.md).

### skillId


<!-- auto-summary:fields:skillId -->

> **Summary.** Identifier for skill.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 skillId;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetMIASyntheticItemInfo](MIADatabaseFunctionLibrary.md#fn-getmiasyntheticiteminfo) |
