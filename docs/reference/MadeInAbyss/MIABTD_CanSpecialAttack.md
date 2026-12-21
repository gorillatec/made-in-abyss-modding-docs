# UMIABTD_CanSpecialAttack

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines btd can special attack gameplay or editor data and behavior; extends bt decorator.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABTD_CanSpecialAttack">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIABTD_CanSpecialAttack : public UBTDecorator
```

## Inheritance and interfaces

- `UBTDecorator` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### HealthRateHigh


<!-- auto-summary:fields:HealthRateHigh -->

> **Summary.** Numeric value for health rate high.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 HealthRateHigh;
```

### HealthRateLow


<!-- auto-summary:fields:HealthRateLow -->

> **Summary.** Numeric value for health rate low.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 HealthRateLow;
```

### AttackKindKey


<!-- auto-summary:fields:AttackKindKey -->

> **Summary.** Stored attack kind key value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FBlackboardKeySelector AttackKindKey;
```
