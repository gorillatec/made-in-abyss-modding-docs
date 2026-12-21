# AMIAHoldingItem_FieldScopeBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared holding item field scope behavior and data; extends holding item base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItem_FieldScopeBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAHoldingItem_FieldScopeBase : public AMIAHoldingItemBase
```

## Inheritance and interfaces

- [AMIAHoldingItemBase](MIAHoldingItemBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ViewScaleMin


<!-- auto-summary:fields:ViewScaleMin -->

> **Summary.** Numeric value for view scale min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ViewScaleMin;
```

### ViewScaleMax


<!-- auto-summary:fields:ViewScaleMax -->

> **Summary.** Numeric value for view scale max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ViewScaleMax;
```

### InitialViewScale


<!-- auto-summary:fields:InitialViewScale -->

> **Summary.** Rate or multiplier for initial view scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float InitialViewScale;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_EnemyWatchingBase](MIAGA_Player_EnemyWatchingBase.md) | property | `RefFieldScope` |
