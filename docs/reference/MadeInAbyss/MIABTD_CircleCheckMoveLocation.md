# UMIABTD_CircleCheckMoveLocation

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for btd circle check move location.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABTD_CircleCheckMoveLocation">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIABTD_CircleCheckMoveLocation : public UBTDecorator
```

## Inheritance and interfaces

- `UBTDecorator` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### CenterKey


<!-- auto-summary:fields:CenterKey -->

> **Summary.** Stored center key value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FBlackboardKeySelector CenterKey;
```

### RadiusMin


<!-- auto-summary:fields:RadiusMin -->

> **Summary.** Numeric value for radius min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RadiusMin;
```

### RadiusMax


<!-- auto-summary:fields:RadiusMax -->

> **Summary.** Numeric value for radius max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RadiusMax;
```

### Observed


<!-- auto-summary:fields:Observed -->

> **Summary.** Stored observed value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FBlackboardKeySelector Observed;
```
