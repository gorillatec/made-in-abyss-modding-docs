# FMIASeekerDamageReactIndividualInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured seeker damage react individual info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerDamageReactIndividualInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerDamageReactIndividualInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MontageSmallForward


<!-- auto-summary:fields:MontageSmallForward -->

> **Summary.** Reference to the montage small forward object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageSmallForward;
```

### MontageSmallBack


<!-- auto-summary:fields:MontageSmallBack -->

> **Summary.** Reference to the montage small back object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageSmallBack;
```

### MontageSmallLeft


<!-- auto-summary:fields:MontageSmallLeft -->

> **Summary.** Reference to the montage small left object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageSmallLeft;
```

### MontageSmallRight


<!-- auto-summary:fields:MontageSmallRight -->

> **Summary.** Reference to the montage small right object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageSmallRight;
```

### MontageSmallAbove


<!-- auto-summary:fields:MontageSmallAbove -->

> **Summary.** Reference to the montage small above object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageSmallAbove;
```

### MontageSmallBelow


<!-- auto-summary:fields:MontageSmallBelow -->

> **Summary.** Reference to the montage small below object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageSmallBelow;
```

### MontageMidiumForward


<!-- auto-summary:fields:MontageMidiumForward -->

> **Summary.** Reference to the montage midium forward object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageMidiumForward;
```

### MontageMidiumBack


<!-- auto-summary:fields:MontageMidiumBack -->

> **Summary.** Reference to the montage midium back object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageMidiumBack;
```

### MontageLargeForward


<!-- auto-summary:fields:MontageLargeForward -->

> **Summary.** Reference to the montage large forward object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageLargeForward;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASeekerDamageReactInfo](MIASeekerDamageReactInfo.md) | property | `Normal` |
