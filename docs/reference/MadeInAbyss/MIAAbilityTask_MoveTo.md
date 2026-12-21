# UMIAAbilityTask_MoveTo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines ability task move to gameplay or editor data and behavior; extends ability task.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAbilityTask_MoveTo">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAbilityTask_MoveTo : public UAbilityTask
```

## Inheritance and interfaces

- `UAbilityTask` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnMoveToInterrupted](#fn-onmovetointerrupted) | callable |
| [MoveTo_RotationOnly](#fn-moveto_rotationonly) | callable; static |
| [MoveTo](#fn-moveto) | callable; static |

<a id="fn-onmovetointerrupted"></a>
### OnMoveToInterrupted


<!-- auto-summary:methods:OnMoveToInterrupted -->

> **Summary.** Broadcasts move interruption, records requested movement correction, and ends the task.

```cpp
UFUNCTION(BlueprintCallable)
void OnMoveToInterrupted();
```

**Target:** a live `UMIAAbilityTask_MoveTo` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-moveto_rotationonly"></a>
### MoveTo_RotationOnly


<!-- auto-summary:methods:MoveTo_RotationOnly -->

> **Summary.** Performs the move to rotation only operation.

```cpp
UFUNCTION(BlueprintCallable)
static UMIAAbilityTask_MoveTo* MoveTo_RotationOnly(UGameplayAbility* OwningAbility, FName TaskInstanceName, FRotator TargetRotation, float RotateInterpSpeed, float RotateAcceptanceDegree);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OwningAbility` | Input | `UGameplayAbility*` | — |
| `TaskInstanceName` | Input | `FName` | — |
| `TargetRotation` | Input | `FRotator` | — |
| `RotateInterpSpeed` | Input | `float` | — |
| `RotateAcceptanceDegree` | Input | `float` | — |
| Return value | Output | `UMIAAbilityTask_MoveTo*` | [UMIAAbilityTask_MoveTo](MIAAbilityTask_MoveTo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-moveto"></a>
### MoveTo


<!-- auto-summary:methods:MoveTo -->

> **Summary.** Moves to.

```cpp
UFUNCTION(BlueprintCallable)
static UMIAAbilityTask_MoveTo* MoveTo(UGameplayAbility* OwningAbility, FName TaskInstanceName, FVector TargetLocation, FRotator TargetRotation, float MaxMoveSpeed, float MoveAcceptanceRadius, float RotateInterpSpeed, float RotateAcceptanceDegree, float TargetOffsetZ);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OwningAbility` | Input | `UGameplayAbility*` | — |
| `TaskInstanceName` | Input | `FName` | — |
| `TargetLocation` | Input | `FVector` | — |
| `TargetRotation` | Input | `FRotator` | — |
| `MaxMoveSpeed` | Input | `float` | — |
| `MoveAcceptanceRadius` | Input | `float` | — |
| `RotateInterpSpeed` | Input | `float` | — |
| `RotateAcceptanceDegree` | Input | `float` | — |
| `TargetOffsetZ` | Input | `float` | — |
| Return value | Output | `UMIAAbilityTask_MoveTo*` | [UMIAAbilityTask_MoveTo](MIAAbilityTask_MoveTo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnFinished


<!-- auto-summary:fields:OnFinished -->

> **Summary.** Callback invoked when finished occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMoveToDelegate OnFinished;
```

Connected types: [FMoveToDelegate](MoveToDelegateDelegate.md).

### OnAlmostArrived


<!-- auto-summary:fields:OnAlmostArrived -->

> **Summary.** Callback invoked when almost arrived occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMoveToDelegate OnAlmostArrived;
```

Connected types: [FMoveToDelegate](MoveToDelegateDelegate.md).

### OnFailed


<!-- auto-summary:fields:OnFailed -->

> **Summary.** Callback invoked when failed occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMoveToDelegate OnFailed;
```

Connected types: [FMoveToDelegate](MoveToDelegateDelegate.md).

### OnInterrupted


<!-- auto-summary:fields:OnInterrupted -->

> **Summary.** Callback invoked when interrupted occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMoveToDelegate OnInterrupted;
```

Connected types: [FMoveToDelegate](MoveToDelegateDelegate.md).
