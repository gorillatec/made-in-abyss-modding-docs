# FMIASubGaugeSetting

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured sub gauge setting data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASubGaugeSetting">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIASubGaugeSetting : public FTableRowBase
```

## Inheritance and interfaces

- `FTableRowBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Value


<!-- auto-summary:fields:Value -->

> **Summary.** Numeric value for value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Value;
```

### LifeDecrease


<!-- auto-summary:fields:LifeDecrease -->

> **Summary.** Numeric value for life decrease.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LifeDecrease;
```

### Motion


<!-- auto-summary:fields:Motion -->

> **Summary.** Category or mode used for motion.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ESettingMotionKind Motion;
```

Connected types: [ESettingMotionKind](ESettingMotionKind.md).

### UIKind


<!-- auto-summary:fields:UIKind -->

> **Summary.** Category or mode used for user interface kind.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EUIWarningKind UIKind;
```

Connected types: [EUIWarningKind](EUIWarningKind.md).

### AttackAdditionFactor


<!-- auto-summary:fields:AttackAdditionFactor -->

> **Summary.** Rate or multiplier for attack addition factor.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttackAdditionFactor;
```
