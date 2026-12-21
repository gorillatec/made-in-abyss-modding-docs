# UMIAAbilityTask_InterpTo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines ability task interp to gameplay or editor data and behavior; extends ability task.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAbilityTask_InterpTo">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAbilityTask_InterpTo : public UAbilityTask
```

## Inheritance and interfaces

- `UAbilityTask` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [InterpTo](#fn-interpto) | callable; static |

<a id="fn-interpto"></a>
### InterpTo


<!-- auto-summary:methods:InterpTo -->

> **Summary.** Performs interp to using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
static UMIAAbilityTask_InterpTo* InterpTo(UGameplayAbility* OwningAbility, FName TaskInstanceName, FVector inTargetLocation, FRotator inTargetRotation, float inLocationInterpSpeed, float inRotationInterpSpeed, float inLocationAcceptanceRadius, float inRotationAcceptanceDegree, float inAlmostArrivedRadius);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OwningAbility` | Input | `UGameplayAbility*` | — |
| `TaskInstanceName` | Input | `FName` | — |
| `inTargetLocation` | Input | `FVector` | — |
| `inTargetRotation` | Input | `FRotator` | — |
| `inLocationInterpSpeed` | Input | `float` | — |
| `inRotationInterpSpeed` | Input | `float` | — |
| `inLocationAcceptanceRadius` | Input | `float` | — |
| `inRotationAcceptanceDegree` | Input | `float` | — |
| `inAlmostArrivedRadius` | Input | `float` | — |
| Return value | Output | `UMIAAbilityTask_InterpTo*` | [UMIAAbilityTask_InterpTo](MIAAbilityTask_InterpTo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnFinished


<!-- auto-summary:fields:OnFinished -->

> **Summary.** Callback invoked when finished occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FInterpToDelegate OnFinished;
```

Connected types: [FInterpToDelegate](InterpToDelegateDelegate.md).

### OnAlmostArrived


<!-- auto-summary:fields:OnAlmostArrived -->

> **Summary.** Callback invoked when almost arrived occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FInterpToDelegate OnAlmostArrived;
```

Connected types: [FInterpToDelegate](InterpToDelegateDelegate.md).

### OnFailed


<!-- auto-summary:fields:OnFailed -->

> **Summary.** Callback invoked when failed occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FInterpToDelegate OnFailed;
```

Connected types: [FInterpToDelegate](InterpToDelegateDelegate.md).
