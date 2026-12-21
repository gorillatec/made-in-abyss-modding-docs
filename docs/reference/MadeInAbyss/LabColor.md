# FLabColor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups lab color fields including a, alpha into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.LabColor">Open this type in the interactive class reference</a>

```cpp
struct FLabColor
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### L


<!-- auto-summary:fields:L -->

> **Summary.** Numeric value for l.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float L;
```

### A


<!-- auto-summary:fields:A -->

> **Summary.** Numeric value for a.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float A;
```

### B


<!-- auto-summary:fields:B -->

> **Summary.** Numeric value for b.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float B;
```

### Alpha


<!-- auto-summary:fields:Alpha -->

> **Summary.** Numeric value for alpha.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Alpha;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [ULibColor](LibColor.md) | Input | [LabColorToLinearColor / InLab](LibColor.md#fn-labcolortolinearcolor) |
| [ULibColor](LibColor.md) | Input | [LerpLabColorToLinearColor / A](LibColor.md#fn-lerplabcolortolinearcolor) |
| [ULibColor](LibColor.md) | Input | [LerpLabColorToLinearColor / B](LibColor.md#fn-lerplabcolortolinearcolor) |
| [ULibColor](LibColor.md) | returns | [LinearColorToLabColor](LibColor.md#fn-linearcolortolabcolor) |
