# UMIAGA_Player_ReactiveHeal

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ga player reactive heal.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_ReactiveHeal">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_ReactiveHeal : public UMIAGA_Player_UseItemBase
```

## Inheritance and interfaces

- [UMIAGA_Player_UseItemBase](MIAGA_Player_UseItemBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ReactiveHealThreshold


<!-- auto-summary:fields:ReactiveHealThreshold -->

> **Summary.** Numeric value for reactive heal threshold.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ReactiveHealThreshold;
```

### ReactiveHealValue


<!-- auto-summary:fields:ReactiveHealValue -->

> **Summary.** Numeric value for reactive heal value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ReactiveHealValue;
```
