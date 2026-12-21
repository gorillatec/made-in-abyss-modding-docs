# UMIAANS_ApplyCurve

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines ans apply curve gameplay or editor data and behavior; extends anim notify state.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAANS_ApplyCurve">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAANS_ApplyCurve : public UAnimNotifyState
```

## Inheritance and interfaces

- `UAnimNotifyState` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### CategoryName


<!-- auto-summary:fields:CategoryName -->

> **Summary.** Stored category name value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName CategoryName;
```

### bSetToOwner


<!-- auto-summary:fields:bSetToOwner -->

> **Summary.** Boolean flag for set to owner.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSetToOwner;
```

### Params


<!-- auto-summary:fields:Params -->

> **Summary.** Collection of params values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAApplyCurveParam> Params;
```

Connected types: [FMIAApplyCurveParam](MIAApplyCurveParam.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAANS_FishingRodBend](MIAANS_FishingRodBend.md) | inherits | parent / interface |
