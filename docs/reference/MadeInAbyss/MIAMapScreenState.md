# FMIAMapScreenState

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured map screen state data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMapScreenState">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAMapScreenState
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### WholeZoom


<!-- auto-summary:fields:WholeZoom -->

> **Summary.** Category or mode used for whole zoom.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMapScreenZoom WholeZoom;
```

Connected types: [EMapScreenZoom](EMapScreenZoom.md).

### DetailZoom


<!-- auto-summary:fields:DetailZoom -->

> **Summary.** Category or mode used for detail zoom.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMapScreenZoom DetailZoom;
```

Connected types: [EMapScreenZoom](EMapScreenZoom.md).

### DetailIconFlags


<!-- auto-summary:fields:DetailIconFlags -->

> **Summary.** Collection of detail icon flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<bool> DetailIconFlags;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGameInstance](MIAGameInstance.md) | property | `MapScreenState` |
