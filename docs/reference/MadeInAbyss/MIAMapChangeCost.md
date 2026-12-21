# FMIAMapChangeCost

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups map change cost fields including b is ok, depth into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMapChangeCost">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAMapChangeCost
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Depth


<!-- auto-summary:fields:Depth -->

> **Summary.** Spatial limit or size for depth.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Depth;
```

### Life


<!-- auto-summary:fields:Life -->

> **Summary.** Numeric value for life.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Life;
```

### Satiety


<!-- auto-summary:fields:Satiety -->

> **Summary.** Numeric value for satiety.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Satiety;
```

### bIsOK


<!-- auto-summary:fields:bIsOK -->

> **Summary.** Indicates whether the object is marked ok.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsOK;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAChangeMapHelperComponent](MIAChangeMapHelperComponent.md) | property | `MapChangeCost` |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetFastTravelCost](MIADatabaseFunctionLibrary.md#fn-getfasttravelcost) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetMapChangeCost](MIADatabaseFunctionLibrary.md#fn-getmapchangecost) |
