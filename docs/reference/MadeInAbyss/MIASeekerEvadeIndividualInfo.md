# FMIASeekerEvadeIndividualInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured seeker evade individual info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerEvadeIndividualInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerEvadeIndividualInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MontageForward


<!-- auto-summary:fields:MontageForward -->

> **Summary.** Reference to the montage forward object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageForward;
```

### MontageBack


<!-- auto-summary:fields:MontageBack -->

> **Summary.** Reference to the montage back object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageBack;
```

### MontageLeft


<!-- auto-summary:fields:MontageLeft -->

> **Summary.** Reference to the montage left object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageLeft;
```

### MontageRight


<!-- auto-summary:fields:MontageRight -->

> **Summary.** Reference to the montage right object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageRight;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASeekerEvadeInfo](MIASeekerEvadeInfo.md) | property | `Air` |
| [FMIASeekerEvadeInfo](MIASeekerEvadeInfo.md) | property | `Land` |
