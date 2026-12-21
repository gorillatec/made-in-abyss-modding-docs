# FMIASeekerMeleeAttackMontageInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured seeker melee attack montage info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerMeleeAttackMontageInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerMeleeAttackMontageInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### NormalChargeAttackMontage


<!-- auto-summary:fields:NormalChargeAttackMontage -->

> **Summary.** Reference to the normal charge attack montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* NormalChargeAttackMontage;
```

### FullChargedAttackMontage


<!-- auto-summary:fields:FullChargedAttackMontage -->

> **Summary.** Reference to the full charged attack montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* FullChargedAttackMontage;
```

### Montages


<!-- auto-summary:fields:Montages -->

> **Summary.** Lookup table for montages.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FGameplayTag, UAnimMontage*> Montages;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASeekerMeleeAttackMontageInfoSet](MIASeekerMeleeAttackMontageInfoSet.md) | property | `Infos` |
