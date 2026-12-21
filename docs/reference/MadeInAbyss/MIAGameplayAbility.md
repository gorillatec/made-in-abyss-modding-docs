# UMIAGameplayAbility

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines gameplay ability gameplay or editor data and behavior; extends gameplay ability.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGameplayAbility">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGameplayAbility : public UGameplayAbility, public IMIAEventInterface
```

## Inheritance and interfaces

- `UGameplayAbility` (engine/external)
- [IMIAEventInterface](MIAEventInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [MakeEffectContainerSpecFromContainer](#fn-makeeffectcontainerspecfromcontainer) | callable |
| [MakeEffectContainerSpec](#fn-makeeffectcontainerspec) | callable |
| [GetActivationOwnedTags](#fn-getactivationownedtags) | pure |
| [GetActivationOwnedTag](#fn-getactivationownedtag) | pure |
| [ApplyEffectContainerSpec](#fn-applyeffectcontainerspec) | callable |
| [ApplyEffectContainer](#fn-applyeffectcontainer) | callable |

<a id="fn-makeeffectcontainerspecfromcontainer"></a>
### MakeEffectContainerSpecFromContainer


<!-- auto-summary:methods:MakeEffectContainerSpecFromContainer -->

> **Summary.** Builds effect container spec from container from supplied values.

```cpp
UFUNCTION(BlueprintCallable)
FMIAGameplayEffectContainerSpec MakeEffectContainerSpecFromContainer(const FMIAGameplayEffectContainer& Container, const FGameplayEventData& EventData, int32 OverrideGameplayLevel);
```

**Target:** a live `UMIAGameplayAbility` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Container` | Input | `const FMIAGameplayEffectContainer&` | [FMIAGameplayEffectContainer](MIAGameplayEffectContainer.md) |
| `EventData` | Input | `const FGameplayEventData&` | — |
| `OverrideGameplayLevel` | Input | `int32` | — |
| Return value | Output | `FMIAGameplayEffectContainerSpec` | [FMIAGameplayEffectContainerSpec](MIAGameplayEffectContainerSpec.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-makeeffectcontainerspec"></a>
### MakeEffectContainerSpec


<!-- auto-summary:methods:MakeEffectContainerSpec -->

> **Summary.** Builds effect container spec from supplied values.

```cpp
UFUNCTION(BlueprintCallable)
FMIAGameplayEffectContainerSpec MakeEffectContainerSpec(FGameplayTag ContainerTag, const FGameplayEventData& EventData, int32 OverrideGameplayLevel);
```

**Target:** a live `UMIAGameplayAbility` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ContainerTag` | Input | `FGameplayTag` | — |
| `EventData` | Input | `const FGameplayEventData&` | — |
| `OverrideGameplayLevel` | Input | `int32` | — |
| Return value | Output | `FMIAGameplayEffectContainerSpec` | [FMIAGameplayEffectContainerSpec](MIAGameplayEffectContainerSpec.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getactivationownedtags"></a>
### GetActivationOwnedTags


<!-- auto-summary:methods:GetActivationOwnedTags -->

> **Summary.** Returns activation owned tags data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FGameplayTagContainer GetActivationOwnedTags() const;
```

**Target:** a live `UMIAGameplayAbility` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FGameplayTagContainer` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getactivationownedtag"></a>
### GetActivationOwnedTag


<!-- auto-summary:methods:GetActivationOwnedTag -->

> **Summary.** Returns activation owned tag data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FGameplayTag GetActivationOwnedTag() const;
```

**Target:** a live `UMIAGameplayAbility` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FGameplayTag` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-applyeffectcontainerspec"></a>
### ApplyEffectContainerSpec


<!-- auto-summary:methods:ApplyEffectContainerSpec -->

> **Summary.** Applies effect container spec to the target object.

```cpp
UFUNCTION(BlueprintCallable)
TArray<FActiveGameplayEffectHandle> ApplyEffectContainerSpec(const FMIAGameplayEffectContainerSpec& ContainerSpec);
```

**Target:** a live `UMIAGameplayAbility` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ContainerSpec` | Input | `const FMIAGameplayEffectContainerSpec&` | [FMIAGameplayEffectContainerSpec](MIAGameplayEffectContainerSpec.md) |
| Return value | Output | `TArray<FActiveGameplayEffectHandle>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-applyeffectcontainer"></a>
### ApplyEffectContainer


<!-- auto-summary:methods:ApplyEffectContainer -->

> **Summary.** Applies effect container to the target object.

```cpp
UFUNCTION(BlueprintCallable)
TArray<FActiveGameplayEffectHandle> ApplyEffectContainer(FGameplayTag ContainerTag, const FGameplayEventData& EventData, int32 OverrideGameplayLevel);
```

**Target:** a live `UMIAGameplayAbility` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ContainerTag` | Input | `FGameplayTag` | — |
| `EventData` | Input | `const FGameplayEventData&` | — |
| `OverrideGameplayLevel` | Input | `int32` | — |
| Return value | Output | `TArray<FActiveGameplayEffectHandle>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### EffectContainerMap


<!-- auto-summary:fields:EffectContainerMap -->

> **Summary.** Lookup table for effect container map.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FGameplayTag, FMIAGameplayEffectContainer> EffectContainerMap;
```

Connected types: [FMIAGameplayEffectContainer](MIAGameplayEffectContainer.md).

### bInheritExcludeBlock


<!-- auto-summary:fields:bInheritExcludeBlock -->

> **Summary.** Boolean flag for inherit exclude block.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInheritExcludeBlock;
```

### ExcludeBlockAbilitiesWithTag


<!-- auto-summary:fields:ExcludeBlockAbilitiesWithTag -->

> **Summary.** Gameplay tag for exclude block abilities with tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTagContainer ExcludeBlockAbilitiesWithTag;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACharacterBase](MIACharacterBase.md) | property | `CurrentAbilities` |
| [UMIAAbilitySystemComponent](MIAAbilitySystemComponent.md) | returns | [FindCurrentAbility](MIAAbilitySystemComponent.md#fn-findcurrentability) |
| [UMIAAbilitySystemComponent](MIAAbilitySystemComponent.md) | returns | [GetCurrentAbilities](MIAAbilitySystemComponent.md#fn-getcurrentabilities) |
| [UMIAAbilitySystemComponent](MIAAbilitySystemComponent.md) | returns | [GetCurrentAbility](MIAAbilitySystemComponent.md#fn-getcurrentability) |
| [UMIACharacterInterface](MIACharacterInterface.md) | returns | [GetCurrentAbility](MIACharacterInterface.md#fn-getcurrentability) |
| [UMIAGA_CharacterBase](MIAGA_CharacterBase.md) | inherits | parent / interface |
