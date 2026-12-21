# UMIAGAExecAbility

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 41 · C++ access: `public` · callable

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

Header line 44 · C++ access: `public` · callable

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

Header line 47 · C++ access: `public` · callable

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

Header line 50 · C++ access: `public` · callable; static; world context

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

Header line 53 · C++ access: `public` · callable; static; world context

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

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAGAExecAbilityDelegate OnReceivedTagsNotifyDelegate;
```

Connected types: [FMIAGAExecAbilityDelegate](MIAGAExecAbilityDelegateDelegate.md).

### Completed

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAGAExecAbilityDelegate Completed;
```

Connected types: [FMIAGAExecAbilityDelegate](MIAGAExecAbilityDelegateDelegate.md).

### Interrupted

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAGAExecAbilityDelegate Interrupted;
```

Connected types: [FMIAGAExecAbilityDelegate](MIAGAExecAbilityDelegateDelegate.md).

### Failed

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAGAExecAbilityDelegate Failed;
```

Connected types: [FMIAGAExecAbilityDelegate](MIAGAExecAbilityDelegateDelegate.md).

### abilityClass

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TSubclassOf<UMIAGA_CharacterBase> abilityClass;
```

Connected types: [UMIAGA_CharacterBase](MIAGA_CharacterBase.md).

### RefExecutor

Header line 36 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<AActor> RefExecutor;
```
