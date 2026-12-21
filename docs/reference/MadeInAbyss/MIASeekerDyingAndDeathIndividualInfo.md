# FMIASeekerDyingAndDeathIndividualInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured seeker dying and death individual data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerDyingAndDeathIndividualInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerDyingAndDeathIndividualInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MontageKnockdownLoop


<!-- auto-summary:fields:MontageKnockdownLoop -->

> **Summary.** Reference to the montage knockdown loop object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageKnockdownLoop;
```

### MontageKnockdownToStandup


<!-- auto-summary:fields:MontageKnockdownToStandup -->

> **Summary.** Reference to the montage knockdown to standup object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageKnockdownToStandup;
```

### MontageKnockdownToDead


<!-- auto-summary:fields:MontageKnockdownToDead -->

> **Summary.** Reference to the montage knockdown to dead object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageKnockdownToDead;
```

### MontageStandingToDead


<!-- auto-summary:fields:MontageStandingToDead -->

> **Summary.** Reference to the montage standing to dead object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageStandingToDead;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASeekerDyingAndDeathInfo](MIASeekerDyingAndDeathInfo.md) | property | `Normal` |
