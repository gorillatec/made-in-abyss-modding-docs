# UMIAGAExecAbility

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for gaexec ability.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGAExecAbility">Open this type in the interactive class reference</a>

```cpp
class UMIAGAExecAbility : public UBlueprintAsyncActionBase
```

## Inheritance and interfaces

- `UBlueprintAsyncActionBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnReceivedTagsNotify](#fn-onreceivedtagsnotify) | callable |
| [OnInterrupted](#fn-oninterrupted) | callable |
| [OnEnded](#fn-onended) | callable |
| [ExecAbilityWithArgument](#fn-execabilitywithargument) | callable; static; world context |
| [ExecAbility](#fn-execability) | callable; static; world context |

<a id="fn-onreceivedtagsnotify"></a>
### OnReceivedTagsNotify


<!-- auto-summary:methods:OnReceivedTagsNotify -->

> **Summary.** Handles the received tags notify event.

```cpp
UFUNCTION(BlueprintCallable)
void OnReceivedTagsNotify(const FGameplayTagContainer& inTags);
```

**Target:** a live `UMIAGAExecAbility` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inTags` | Input | `const FGameplayTagContainer&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oninterrupted"></a>
### OnInterrupted


<!-- auto-summary:methods:OnInterrupted -->

> **Summary.** Handles the interrupted event.

```cpp
UFUNCTION(BlueprintCallable)
void OnInterrupted();
```

**Target:** a live `UMIAGAExecAbility` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onended"></a>
### OnEnded


<!-- auto-summary:methods:OnEnded -->

> **Summary.** Handles the ended event.

```cpp
UFUNCTION(BlueprintCallable)
void OnEnded(UGameplayAbility* Ability);
```

**Target:** a live `UMIAGAExecAbility` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Ability` | Input | `UGameplayAbility*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-execabilitywithargument"></a>
### ExecAbilityWithArgument


<!-- auto-summary:methods:ExecAbilityWithArgument -->

> **Summary.** Handles exec ability with argument.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static UMIAGAExecAbility* ExecAbilityWithArgument(UObject* WorldContextObject, AActor* executor, TSubclassOf<UGameplayAbility> execAbilityClass, FMIAExecAbilityArgument args);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `UObject*` | — |
| `executor` | Input | `AActor*` | — |
| `execAbilityClass` | Input | `TSubclassOf<UGameplayAbility>` | — |
| `args` | Input | `FMIAExecAbilityArgument` | [FMIAExecAbilityArgument](MIAExecAbilityArgument.md) |
| Return value | Output | `UMIAGAExecAbility*` | [UMIAGAExecAbility](MIAGAExecAbility.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-execability"></a>
### ExecAbility


<!-- auto-summary:methods:ExecAbility -->

> **Summary.** Handles exec ability.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static UMIAGAExecAbility* ExecAbility(UObject* WorldContextObject, AActor* executor, TSubclassOf<UGameplayAbility> execAbilityClass, FGameplayTag NotifyTag);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `UObject*` | — |
| `executor` | Input | `AActor*` | — |
| `execAbilityClass` | Input | `TSubclassOf<UGameplayAbility>` | — |
| `NotifyTag` | Input | `FGameplayTag` | — |
| Return value | Output | `UMIAGAExecAbility*` | [UMIAGAExecAbility](MIAGAExecAbility.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnReceivedTagsNotifyDelegate


<!-- auto-summary:fields:OnReceivedTagsNotifyDelegate -->

> **Summary.** Callback invoked when received tags notify delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAGAExecAbilityDelegate OnReceivedTagsNotifyDelegate;
```

Connected types: [FMIAGAExecAbilityDelegate](MIAGAExecAbilityDelegateDelegate.md).

### Completed


<!-- auto-summary:fields:Completed -->

> **Summary.** Callback for completed.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAGAExecAbilityDelegate Completed;
```

Connected types: [FMIAGAExecAbilityDelegate](MIAGAExecAbilityDelegateDelegate.md).

### Interrupted


<!-- auto-summary:fields:Interrupted -->

> **Summary.** Callback for interrupted.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAGAExecAbilityDelegate Interrupted;
```

Connected types: [FMIAGAExecAbilityDelegate](MIAGAExecAbilityDelegateDelegate.md).

### Failed


<!-- auto-summary:fields:Failed -->

> **Summary.** Callback for failed.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAGAExecAbilityDelegate Failed;
```

Connected types: [FMIAGAExecAbilityDelegate](MIAGAExecAbilityDelegateDelegate.md).

### abilityClass


<!-- auto-summary:fields:abilityClass -->

> **Summary.** Stored ability class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TSubclassOf<UMIAGA_CharacterBase> abilityClass;
```

Connected types: [UMIAGA_CharacterBase](MIAGA_CharacterBase.md).

### RefExecutor


<!-- auto-summary:fields:RefExecutor -->

> **Summary.** Reference to the ref executor object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AActor> RefExecutor;
```
