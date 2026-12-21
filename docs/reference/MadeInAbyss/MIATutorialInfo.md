# FMIATutorialInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups tutorial information fields including b platform, flag no into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIATutorialInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIATutorialInfo : public FTableRowBase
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

### FlagNo


<!-- auto-summary:fields:FlagNo -->

> **Summary.** Numeric value for flag no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 FlagNo;
```

### SortId


<!-- auto-summary:fields:SortId -->

> **Summary.** Identifier for sort.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SortId;
```

### Name


<!-- auto-summary:fields:Name -->

> **Summary.** Text used for name.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText Name;
```

### Gid


<!-- auto-summary:fields:Gid -->

> **Summary.** Numeric value for gid.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Gid;
```

### bPlatform


<!-- auto-summary:fields:bPlatform -->

> **Summary.** Boolean flag for platform.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPlatform;
```

### Text


<!-- auto-summary:fields:Text -->

> **Summary.** Text used for text.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText Text;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetTutorialInfo](MIADatabaseFunctionLibrary.md#fn-gettutorialinfo) |
