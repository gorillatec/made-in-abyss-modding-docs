# UMIAAbilityTask_AIMoveTo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ability task aimove to.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAbilityTask_AIMoveTo">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAbilityTask_AIMoveTo : public UAbilityTask
```

## Inheritance and interfaces

- `UAbilityTask` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnNoPath](#fn-onnopath) | callable |
| [OnMoveCompleted](#fn-onmovecompleted) | callable |
| [OnAtGoal](#fn-onatgoal) | callable |
| [AIMoveTo](#fn-aimoveto) | callable; static |

<a id="fn-onnopath"></a>
### OnNoPath


<!-- auto-summary:methods:OnNoPath -->

> **Summary.** Handles the no path event.

```cpp
UFUNCTION(BlueprintCallable)
void OnNoPath();
```

**Target:** a live `UMIAAbilityTask_AIMoveTo` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmovecompleted"></a>
### OnMoveCompleted


<!-- auto-summary:methods:OnMoveCompleted -->

> **Summary.** Handles the move completed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnMoveCompleted(FAIRequestID RequestID, TEnumAsByte<EPathFollowingResult::Type> MovementResult);
```

**Target:** a live `UMIAAbilityTask_AIMoveTo` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `RequestID` | Input | `FAIRequestID` | — |
| `MovementResult` | Input | `TEnumAsByte<EPathFollowingResult::Type>` | [Type](../CascadeExtensionPlugin/ESpaceAxis.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onatgoal"></a>
### OnAtGoal


<!-- auto-summary:methods:OnAtGoal -->

> **Summary.** Handles the at goal event.

```cpp
UFUNCTION(BlueprintCallable)
void OnAtGoal();
```

**Target:** a live `UMIAAbilityTask_AIMoveTo` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-aimoveto"></a>
### AIMoveTo


<!-- auto-summary:methods:AIMoveTo -->

> **Summary.** Performs artificial intelligence move to using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
static UMIAAbilityTask_AIMoveTo* AIMoveTo(UGameplayAbility* OwningAbility, FName TaskInstanceName, FVector TargetLocation, AActor* TargetActor, float AcceptanceRadius, bool bStopOnOverlap, bool bToReachableLocation, FVector QueryExtent);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OwningAbility` | Input | `UGameplayAbility*` | — |
| `TaskInstanceName` | Input | `FName` | — |
| `TargetLocation` | Input | `FVector` | — |
| `TargetActor` | Input | `AActor*` | — |
| `AcceptanceRadius` | Input | `float` | — |
| `bStopOnOverlap` | Input | `bool` | — |
| `bToReachableLocation` | Input | `bool` | — |
| `QueryExtent` | Input | `FVector` | — |
| Return value | Output | `UMIAAbilityTask_AIMoveTo*` | [UMIAAbilityTask_AIMoveTo](MIAAbilityTask_AIMoveTo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnSuccessed


<!-- auto-summary:fields:OnSuccessed -->

> **Summary.** Callback invoked when successed occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FAIMoveToDelegate OnSuccessed;
```

Connected types: [FAIMoveToDelegate](AIMoveToDelegateDelegate.md).

### OnFailed


<!-- auto-summary:fields:OnFailed -->

> **Summary.** Callback invoked when failed occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FAIMoveToDelegate OnFailed;
```

Connected types: [FAIMoveToDelegate](AIMoveToDelegateDelegate.md).
