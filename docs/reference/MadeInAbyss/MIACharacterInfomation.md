# FMIACharacterInfomation

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups character infomation fields including icon identifier, identifier into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACharacterInfomation">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIACharacterInfomation : public FTableRowBase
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

### Index


<!-- auto-summary:fields:Index -->

> **Summary.** Position of the selected entry in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Index;
```

### SortId


<!-- auto-summary:fields:SortId -->

> **Summary.** Identifier for sort.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SortId;
```

### IconId


<!-- auto-summary:fields:IconId -->

> **Summary.** Identifier for icon.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 IconId;
```

### Name


<!-- auto-summary:fields:Name -->

> **Summary.** Text used for name.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText Name;
```

### Whistle


<!-- auto-summary:fields:Whistle -->

> **Summary.** Category or mode used for whistle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWhistleRank Whistle;
```

Connected types: [EWhistleRank](EWhistleRank.md).

### PreferTaste


<!-- auto-summary:fields:PreferTaste -->

> **Summary.** Category or mode used for prefer taste.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EPreferTaste PreferTaste;
```

Connected types: [EPreferTaste](EPreferTaste.md).

### PreferMaterial


<!-- auto-summary:fields:PreferMaterial -->

> **Summary.** Category or mode used for prefer material.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EPreferMaterial PreferMaterial;
```

Connected types: [EPreferMaterial](EPreferMaterial.md).

### PreferMethod


<!-- auto-summary:fields:PreferMethod -->

> **Summary.** Category or mode used for prefer method.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EPreferMethod PreferMethod;
```

Connected types: [EPreferMethod](EPreferMethod.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetMIACharacterInfomation](MIADatabaseFunctionLibrary.md#fn-getmiacharacterinfomation) |
