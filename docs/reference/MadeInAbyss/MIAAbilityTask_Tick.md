# UMIAAbilityTask_Tick

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines ability task tick gameplay or editor data and behavior; extends ability task.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAbilityTask_Tick">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAbilityTask_Tick : public UAbilityTask
```

## Inheritance and interfaces

- `UAbilityTask` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [TickWithTimeLimit](#fn-tickwithtimelimit) | callable; static |
| [Tick](#fn-tick) | callable; static |

<a id="fn-tickwithtimelimit"></a>
### TickWithTimeLimit


<!-- auto-summary:methods:TickWithTimeLimit -->

> **Summary.** Performs tick with time limit using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
static UMIAAbilityTask_Tick* TickWithTimeLimit(UGameplayAbility* OwningAbility, FName TaskInstanceName, float inExpiredTime);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OwningAbility` | Input | `UGameplayAbility*` | — |
| `TaskInstanceName` | Input | `FName` | — |
| `inExpiredTime` | Input | `float` | — |
| Return value | Output | `UMIAAbilityTask_Tick*` | [UMIAAbilityTask_Tick](MIAAbilityTask_Tick.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-tick"></a>
### Tick


<!-- auto-summary:methods:Tick -->

> **Summary.** Advances the ability task using elapsed frame time and updates its progress.

```cpp
UFUNCTION(BlueprintCallable)
static UMIAAbilityTask_Tick* Tick(UGameplayAbility* OwningAbility, FName TaskInstanceName);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OwningAbility` | Input | `UGameplayAbility*` | — |
| `TaskInstanceName` | Input | `FName` | — |
| Return value | Output | `UMIAAbilityTask_Tick*` | [UMIAAbilityTask_Tick](MIAAbilityTask_Tick.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnTick


<!-- auto-summary:fields:OnTick -->

> **Summary.** Callback invoked when tick occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FTickDelegate OnTick;
```

Connected types: [FTickDelegate](TickDelegateDelegate.md).

### OnExpired


<!-- auto-summary:fields:OnExpired -->

> **Summary.** Callback invoked when expired occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVoidDelegate OnExpired;
```

Connected types: [FVoidDelegate](VoidDelegateDelegate.md).
