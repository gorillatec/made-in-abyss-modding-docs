# FMIAGameplayEffectContainerSpec

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured gameplay effect container spec data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGameplayEffectContainerSpec">Open this type in the interactive class reference</a>

```cpp
struct FMIAGameplayEffectContainerSpec
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### TargetData


<!-- auto-summary:fields:TargetData -->

> **Summary.** Stored target data value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayAbilityTargetDataHandle TargetData;
```

### TargetGameplayEffectSpecs


<!-- auto-summary:fields:TargetGameplayEffectSpecs -->

> **Summary.** Collection of target gameplay effect specs values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FGameplayEffectSpecHandle> TargetGameplayEffectSpecs;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIABlueprintLibrary](MIABlueprintLibrary.md) | Input | [AddTargetsToEffectContainerSpec / ContainerSpec](MIABlueprintLibrary.md#fn-addtargetstoeffectcontainerspec) |
| [UMIABlueprintLibrary](MIABlueprintLibrary.md) | Input | [ApplyExternalEffectContainerSpec / ContainerSpec](MIABlueprintLibrary.md#fn-applyexternaleffectcontainerspec) |
| [UMIABlueprintLibrary](MIABlueprintLibrary.md) | returns | [AddTargetsToEffectContainerSpec](MIABlueprintLibrary.md#fn-addtargetstoeffectcontainerspec) |
| [UMIAGameplayAbility](MIAGameplayAbility.md) | Input | [ApplyEffectContainerSpec / ContainerSpec](MIAGameplayAbility.md#fn-applyeffectcontainerspec) |
| [UMIAGameplayAbility](MIAGameplayAbility.md) | returns | [MakeEffectContainerSpec](MIAGameplayAbility.md#fn-makeeffectcontainerspec) |
| [UMIAGameplayAbility](MIAGameplayAbility.md) | returns | [MakeEffectContainerSpecFromContainer](MIAGameplayAbility.md#fn-makeeffectcontainerspecfromcontainer) |
