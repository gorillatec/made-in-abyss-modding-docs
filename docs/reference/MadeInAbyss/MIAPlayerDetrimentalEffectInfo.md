# FMIAPlayerDetrimentalEffectInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured player detrimental effect info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPlayerDetrimentalEffectInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAPlayerDetrimentalEffectInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### InjuredArmBS


<!-- auto-summary:fields:InjuredArmBS -->

> **Summary.** Reference to the injured arm bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* InjuredArmBS;
```

### InjuredLegBS


<!-- auto-summary:fields:InjuredLegBS -->

> **Summary.** Reference to the injured leg bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* InjuredLegBS;
```

### InjuredArmOverWeightBS


<!-- auto-summary:fields:InjuredArmOverWeightBS -->

> **Summary.** Reference to the injured arm over weight bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* InjuredArmOverWeightBS;
```

### InjuredLegOverWeightBS


<!-- auto-summary:fields:InjuredLegOverWeightBS -->

> **Summary.** Reference to the injured leg over weight bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* InjuredLegOverWeightBS;
```

### HotMontage


<!-- auto-summary:fields:HotMontage -->

> **Summary.** Reference to the hot montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* HotMontage;
```

### ColdMontage


<!-- auto-summary:fields:ColdMontage -->

> **Summary.** Reference to the cold montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* ColdMontage;
```

### PoisoningMontage


<!-- auto-summary:fields:PoisoningMontage -->

> **Summary.** Reference to the poisoning montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* PoisoningMontage;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAPlayerDetrimentalEffectInfoSet](MIAPlayerDetrimentalEffectInfoSet.md) | property | `FemaleInfo` |
| [UMIAPlayerDetrimentalEffectInfoSet](MIAPlayerDetrimentalEffectInfoSet.md) | property | `MaleInfo` |
