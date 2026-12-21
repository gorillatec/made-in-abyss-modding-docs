# UMIAGA_CharacterBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared ga character behavior and data; extends gameplay ability.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_CharacterBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_CharacterBase : public UMIAGameplayAbility, public IMIAPadInterface, public IMIAGameplayTagsNotify
```

## Inheritance and interfaces

- [UMIAGameplayAbility](MIAGameplayAbility.md)
- [IMIAPadInterface](MIAPadInterface.md)
- [IMIAGameplayTagsNotify](MIAGameplayTagsNotify.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StartSpecificationMovementMode](#fn-startspecificationmovementmode) | callable |
| [GetArrowLocationAndRotation](#fn-getarrowlocationandrotation) | pure |
| [EndSpecificationMovementMode](#fn-endspecificationmovementmode) | callable |
| [BP_SetArgument](#fn-bp_setargument) | Blueprint implementation event; callable |
| [BP_OnPreCommitAbility](#fn-bp_onprecommitability) | Blueprint implementation event; callable |
| [BP_OnPostCommitAbility](#fn-bp_onpostcommitability) | Blueprint implementation event; callable |
| [BP_FinalizeAbility](#fn-bp_finalizeability) | Blueprint implementation event; callable |

<a id="fn-startspecificationmovementmode"></a>
### StartSpecificationMovementMode


<!-- auto-summary:methods:StartSpecificationMovementMode -->

> **Summary.** Starts specification movement mode behavior.

```cpp
UFUNCTION(BlueprintCallable)
void StartSpecificationMovementMode(TEnumAsByte<EMovementMode> Mode, EMIACustomMovementMode customMode, bool bCheatFlying);
```

**Target:** a live `UMIAGA_CharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Mode` | Input | `TEnumAsByte<EMovementMode>` | — |
| `customMode` | Input | `EMIACustomMovementMode` | [EMIACustomMovementMode](EMIACustomMovementMode.md) |
| `bCheatFlying` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getarrowlocationandrotation"></a>
### GetArrowLocationAndRotation


<!-- auto-summary:methods:GetArrowLocationAndRotation -->

> **Summary.** Writes out location, out rotation output values.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetArrowLocationAndRotation(const UArrowComponent* ArrowComp, FVector& OutLocation, FRotator& OutRotation) const;
```

**Target:** a live `UMIAGA_CharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ArrowComp` | Input | `const UArrowComponent*` | — |
| `OutLocation` | Output reference | `FVector&` | — |
| `OutRotation` | Output reference | `FRotator&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-endspecificationmovementmode"></a>
### EndSpecificationMovementMode


<!-- auto-summary:methods:EndSpecificationMovementMode -->

> **Summary.** Performs end specification movement mode using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void EndSpecificationMovementMode(TEnumAsByte<EMovementMode> forceMode);
```

**Target:** a live `UMIAGA_CharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `forceMode` | Input | `TEnumAsByte<EMovementMode>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_setargument"></a>
### BP_SetArgument


<!-- auto-summary:methods:BP_SetArgument -->

> **Summary.** Performs Blueprint set argument using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool BP_SetArgument(FMIAExecAbilityArgument args);
```

**Target:** a live `UMIAGA_CharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `args` | Input | `FMIAExecAbilityArgument` | [FMIAExecAbilityArgument](MIAExecAbilityArgument.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onprecommitability"></a>
### BP_OnPreCommitAbility


<!-- auto-summary:methods:BP_OnPreCommitAbility -->

> **Summary.** Performs Blueprint on pre commit ability using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool BP_OnPreCommitAbility();
```

**Target:** a live `UMIAGA_CharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onpostcommitability"></a>
### BP_OnPostCommitAbility


<!-- auto-summary:methods:BP_OnPostCommitAbility -->

> **Summary.** Performs Blueprint on post commit ability using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool BP_OnPostCommitAbility();
```

**Target:** a live `UMIAGA_CharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_finalizeability"></a>
### BP_FinalizeAbility


<!-- auto-summary:methods:BP_FinalizeAbility -->

> **Summary.** Performs Blueprint finalize ability using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_FinalizeAbility();
```

**Target:** a live `UMIAGA_CharacterBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefCharacter


<!-- auto-summary:fields:RefCharacter -->

> **Summary.** Reference to the ref character object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AMIACharacterBase* RefCharacter;
```

Connected types: [AMIACharacterBase](MIACharacterBase.md).

### bDisableFootIK


<!-- auto-summary:fields:bDisableFootIK -->

> **Summary.** Boolean flag for disable foot item kind.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDisableFootIK;
```

### OnReceivedTagsNotifyDelegate


<!-- auto-summary:fields:OnReceivedTagsNotifyDelegate -->

> **Summary.** Callback invoked when received tags notify delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAGAOnReceivedTagsNotifyDelegate OnReceivedTagsNotifyDelegate;
```

Connected types: [FMIAGAOnReceivedTagsNotifyDelegate](MIAGAOnReceivedTagsNotifyDelegateDelegate.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGAExecAbility](MIAGAExecAbility.md) | property | `abilityClass` |
| [UMIAGA_AISupporterBase](MIAGA_AISupporterBase.md) | inherits | parent / interface |
| [UMIAGA_SeekerBase](MIAGA_SeekerBase.md) | inherits | parent / interface |
