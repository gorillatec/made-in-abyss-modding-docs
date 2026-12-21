# FMIAMappingAreaInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups mapping area information fields including direction, left top into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMappingAreaInfo">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAMappingAreaInfo : public FTableRowBase
```

## Inheritance and interfaces

- `FTableRowBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MapNo


<!-- auto-summary:fields:MapNo -->

> **Summary.** Numeric value for map no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MapNo;
```

### LeftTop


<!-- auto-summary:fields:LeftTop -->

> **Summary.** Vector value for left top.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector LeftTop;
```

### Direction


<!-- auto-summary:fields:Direction -->

> **Summary.** Spatial value for direction.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Direction;
```

### RightBottom


<!-- auto-summary:fields:RightBottom -->

> **Summary.** Vector value for right bottom.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector RightBottom;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetMappingAreaInfo](MIADatabaseFunctionLibrary.md#fn-getmappingareainfo) |
