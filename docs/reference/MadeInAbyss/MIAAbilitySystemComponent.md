# UMIAAbilitySystemComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds ability system behavior to its owning actor; extends ability system component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAbilitySystemComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAbilitySystemComponent : public UAbilitySystemComponent
```

## Inheritance and interfaces

- `UAbilitySystemComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [MIA_TryActivateAbilityByClass](#fn-mia_tryactivateabilitybyclass) | callable |
| [GetCurrentAbility](#fn-getcurrentability) | callable |
| [GetCurrentAbilities](#fn-getcurrentabilities) | callable |
| [FindCurrentAbility](#fn-findcurrentability) | callable |
| [BP_CancelAbility](#fn-bp_cancelability) | callable |
| [BP_CancelAbilities](#fn-bp_cancelabilities) | callable |

<a id="fn-mia_tryactivateabilitybyclass"></a>
### MIA_TryActivateAbilityByClass


<!-- auto-summary:methods:MIA_TryActivateAbilityByClass -->

> **Summary.** A failed activation also requests the class default object when needed.

```cpp
UFUNCTION(BlueprintCallable)
bool MIA_TryActivateAbilityByClass(TSubclassOf<UGameplayAbility> InAbilityToActivate, bool bAllowRemoteActivation);
```

**Target:** a live `UMIAAbilitySystemComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAbilityToActivate` | Input | `TSubclassOf<UGameplayAbility>` | — |
| `bAllowRemoteActivation` | Input | `bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentability"></a>
### GetCurrentAbility


<!-- auto-summary:methods:GetCurrentAbility -->

> **Summary.** Returns current ability data or state.

```cpp
UFUNCTION(BlueprintCallable)
UMIAGameplayAbility* GetCurrentAbility(const FGameplayTag Tag);
```

**Target:** a live `UMIAAbilitySystemComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `const FGameplayTag` | — |
| Return value | Output | `UMIAGameplayAbility*` | [UMIAGameplayAbility](MIAGameplayAbility.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentabilities"></a>
### GetCurrentAbilities


<!-- auto-summary:methods:GetCurrentAbilities -->

> **Summary.** Returns the requested value.

```cpp
UFUNCTION(BlueprintCallable)
TArray<UMIAGameplayAbility*> GetCurrentAbilities(const FGameplayTag Tag);
```

**Target:** a live `UMIAAbilitySystemComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `const FGameplayTag` | — |
| Return value | Output | `TArray<UMIAGameplayAbility*>` | [UMIAGameplayAbility](MIAGameplayAbility.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-findcurrentability"></a>
### FindCurrentAbility


<!-- auto-summary:methods:FindCurrentAbility -->

> **Summary.** Returns the first ability instance.

```cpp
UFUNCTION(BlueprintCallable)
UMIAGameplayAbility* FindCurrentAbility(TSubclassOf<UGameplayAbility> abilityClass);
```

**Target:** a live `UMIAAbilitySystemComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `abilityClass` | Input | `TSubclassOf<UGameplayAbility>` | — |
| Return value | Output | `UMIAGameplayAbility*` | [UMIAGameplayAbility](MIAGameplayAbility.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_cancelability"></a>
### BP_CancelAbility


<!-- auto-summary:methods:BP_CancelAbility -->

> **Summary.** Handles Blueprint cancel ability.

```cpp
UFUNCTION(BlueprintCallable)
void BP_CancelAbility(const FGameplayTag Tag);
```

**Target:** a live `UMIAAbilitySystemComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tag` | Input | `const FGameplayTag` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_cancelabilities"></a>
### BP_CancelAbilities


<!-- auto-summary:methods:BP_CancelAbilities -->

> **Summary.** Handles Blueprint cancel abilities.

```cpp
UFUNCTION(BlueprintCallable)
void BP_CancelAbilities(const FGameplayTagContainer WithTags, const FGameplayTagContainer WithoutTags, UGameplayAbility* Ignore);
```

**Target:** a live `UMIAAbilitySystemComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WithTags` | Input | `const FGameplayTagContainer` | — |
| `WithoutTags` | Input | `const FGameplayTagContainer` | — |
| `Ignore` | Input | `UGameplayAbility*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACharacterBase](MIACharacterBase.md) | property | `AbilitySystemComponent` |
