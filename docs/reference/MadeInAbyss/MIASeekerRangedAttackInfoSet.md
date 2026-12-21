# UMIASeekerRangedAttackInfoSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for seeker ranged attack info set.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerRangedAttackInfoSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASeekerRangedAttackInfoSet : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### BowRange


<!-- auto-summary:fields:BowRange -->

> **Summary.** Spatial limit or size for bow range.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerSkillParamFloat BowRange;
```

Connected types: [FMIASeekerSkillParamFloat](MIASeekerSkillParamFloat.md).

### BowReloadPlayRate


<!-- auto-summary:fields:BowReloadPlayRate -->

> **Summary.** Rate or multiplier for bow reload play rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerSkillParamFloat BowReloadPlayRate;
```

Connected types: [FMIASeekerSkillParamFloat](MIASeekerSkillParamFloat.md).

### GunAimSpeed


<!-- auto-summary:fields:GunAimSpeed -->

> **Summary.** Rate or multiplier for gun aim speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerSkillParamFloat GunAimSpeed;
```

Connected types: [FMIASeekerSkillParamFloat](MIASeekerSkillParamFloat.md).

### GunRange


<!-- auto-summary:fields:GunRange -->

> **Summary.** Spatial limit or size for gun range.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float GunRange;
```

### Gun3102Range


<!-- auto-summary:fields:Gun3102Range -->

> **Summary.** Spatial limit or size for gun3102 range.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Gun3102Range;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIASeekerBase](MIASeekerBase.md) | property | `RangedAttackInfoSet` |
| [UMIACompositeSettingInfoSet](MIACompositeSettingInfoSet.md) | property | `RangedAttackInfoSet` |
