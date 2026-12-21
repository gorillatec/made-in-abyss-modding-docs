# FMIABloodyExpressionMaterialFader

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups bloody expression material fader fields including materials into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABloodyExpressionMaterialFader">Open this type in the interactive class reference</a>

```cpp
struct FMIABloodyExpressionMaterialFader
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Materials


<!-- auto-summary:fields:Materials -->

> **Summary.** Collection of materials values.

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<TWeakObjectPtr<UMaterialInstanceDynamic>> Materials;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIABloodyExpressionComponent](MIABloodyExpressionComponent.md) | property | `MaterialFaders` |
