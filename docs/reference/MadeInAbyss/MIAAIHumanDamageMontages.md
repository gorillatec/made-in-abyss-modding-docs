# FMIAAIHumanDamageMontages

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured aihuman damage montages data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAIHumanDamageMontages">Open this type in the interactive class reference</a>

```cpp
struct FMIAAIHumanDamageMontages
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Small


<!-- auto-summary:fields:Small -->

> **Summary.** Collection of small values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UAnimMontage*> Small;
```

### Midium


<!-- auto-summary:fields:Midium -->

> **Summary.** Collection of midium values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UAnimMontage*> Midium;
```

### Large


<!-- auto-summary:fields:Large -->

> **Summary.** Reference to the large object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Large;
```

### KnockdownLoop


<!-- auto-summary:fields:KnockdownLoop -->

> **Summary.** Reference to the knockdown loop object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* KnockdownLoop;
```

### KnockdownToStandup


<!-- auto-summary:fields:KnockdownToStandup -->

> **Summary.** Reference to the knockdown to standup object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* KnockdownToStandup;
```

### KnockdownToDead


<!-- auto-summary:fields:KnockdownToDead -->

> **Summary.** Reference to the knockdown to dead object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* KnockdownToDead;
```

### StandingToDead


<!-- auto-summary:fields:StandingToDead -->

> **Summary.** Reference to the standing to dead object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* StandingToDead;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAAIHumanBareHandsSet](MIAAIHumanBareHandsSet.md) | property | `DamageMontages` |
| [UMIAAIHumanWeaponSet](MIAAIHumanWeaponSet.md) | property | `DamageMontages` |
