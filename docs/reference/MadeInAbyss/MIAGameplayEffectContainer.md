# FMIAGameplayEffectContainer

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured gameplay effect container data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGameplayEffectContainer">Open this type in the interactive class reference</a>

```cpp
struct FMIAGameplayEffectContainer
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### TargetType


<!-- auto-summary:fields:TargetType -->

> **Summary.** Stored target type value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UMIATargetType> TargetType;
```

Connected types: [UMIATargetType](MIATargetType.md).

### TargetGameplayEffectClasses


<!-- auto-summary:fields:TargetGameplayEffectClasses -->

> **Summary.** Collection of target gameplay effect classes values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<TSubclassOf<UGameplayEffect>> TargetGameplayEffectClasses;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGameplayAbility](MIAGameplayAbility.md) | Input | [MakeEffectContainerSpecFromContainer / Container](MIAGameplayAbility.md#fn-makeeffectcontainerspecfromcontainer) |
| [UMIAGameplayAbility](MIAGameplayAbility.md) | property | `EffectContainerMap` |
