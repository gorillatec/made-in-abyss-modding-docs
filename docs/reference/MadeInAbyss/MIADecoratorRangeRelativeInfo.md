# FMIADecoratorRangeRelativeInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups decorator range relative information fields including direction, half angle into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIADecoratorRangeRelativeInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIADecoratorRangeRelativeInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Length


<!-- auto-summary:fields:Length -->

> **Summary.** Number or size of length.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Length;
```

### Direction


<!-- auto-summary:fields:Direction -->

> **Summary.** Spatial value for direction.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIADecoratorDirection Direction;
```

Connected types: [EMIADecoratorDirection](EMIADecoratorDirection.md).

### HalfAngle


<!-- auto-summary:fields:HalfAngle -->

> **Summary.** Numeric value for half angle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float HalfAngle;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIABTS_FindMultiRangeRelative](MIABTS_FindMultiRangeRelative.md) | property | `RangeInfos` |
