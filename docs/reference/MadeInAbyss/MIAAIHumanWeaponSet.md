# UMIAAIHumanWeaponSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for aihuman weapon set.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAIHumanWeaponSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAIHumanWeaponSet : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### EquipedIdleWalkRun


<!-- auto-summary:fields:EquipedIdleWalkRun -->

> **Summary.** Reference to the equiped idle walk run object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* EquipedIdleWalkRun;
```

### AimedIdleWalkRun


<!-- auto-summary:fields:AimedIdleWalkRun -->

> **Summary.** Reference to the aimed idle walk run object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* AimedIdleWalkRun;
```

### EvadeMontages


<!-- auto-summary:fields:EvadeMontages -->

> **Summary.** Collection of evade montages values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UAnimMontage*> EvadeMontages;
```

### DamageMontages


<!-- auto-summary:fields:DamageMontages -->

> **Summary.** Stored damage montages value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAAIHumanDamageMontages DamageMontages;
```

Connected types: [FMIAAIHumanDamageMontages](MIAAIHumanDamageMontages.md).

### ShootingMotions


<!-- auto-summary:fields:ShootingMotions -->

> **Summary.** Stored shooting motions value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAAIHumanShootingMotions ShootingMotions;
```

Connected types: [FMIAAIHumanShootingMotions](MIAAIHumanShootingMotions.md).

### FallMontages


<!-- auto-summary:fields:FallMontages -->

> **Summary.** Reference to the fall montages object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* FallMontages;
```

### LandMontages


<!-- auto-summary:fields:LandMontages -->

> **Summary.** Reference to the land montages object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* LandMontages;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | property | `HumanWeaponSet` |
