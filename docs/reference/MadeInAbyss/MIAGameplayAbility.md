# UMIAGameplayAbility

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 28 · C++ access: `public` · callable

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

Header line 31 · C++ access: `public` · callable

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

Header line 34 · C++ access: `public` · pure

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

Header line 37 · C++ access: `public` · pure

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

Header line 40 · C++ access: `public` · callable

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

Header line 43 · C++ access: `public` · callable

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

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FGameplayTag, FMIAGameplayEffectContainer> EffectContainerMap;
```

Connected types: [FMIAGameplayEffectContainer](MIAGameplayEffectContainer.md).

### bInheritExcludeBlock

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInheritExcludeBlock;
```

### ExcludeBlockAbilitiesWithTag

Header line 23 · C++ `public` · read/write in Blueprint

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
