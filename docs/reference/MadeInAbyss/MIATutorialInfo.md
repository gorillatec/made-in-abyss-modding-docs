# FMIATutorialInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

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

Header line 10 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ID;
```

### FlagNo

Header line 13 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 FlagNo;
```

### SortId

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SortId;
```

### Name

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText Name;
```

### Gid

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Gid;
```

### bPlatform

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPlatform;
```

### Text

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FText Text;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetTutorialInfo](MIADatabaseFunctionLibrary.md#fn-gettutorialinfo) |
