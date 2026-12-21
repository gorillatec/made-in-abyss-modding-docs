# UMIAAbilityTask_PlayMontage

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines ability task play montage gameplay or editor data and behavior; extends ability task.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAbilityTask_PlayMontage">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAbilityTask_PlayMontage : public UAbilityTask
```

## Inheritance and interfaces

- `UAbilityTask` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [PlayMontageAndWaitForEvent](#fn-playmontageandwaitforevent) | callable; static |

<a id="fn-playmontageandwaitforevent"></a>
### PlayMontageAndWaitForEvent


<!-- auto-summary:methods:PlayMontageAndWaitForEvent -->

> **Summary.** Starts montage and wait for event playback or behavior.

```cpp
UFUNCTION(BlueprintCallable)
static UMIAAbilityTask_PlayMontage* PlayMontageAndWaitForEvent(UGameplayAbility* OwningAbility, FName TaskInstanceName, UAnimMontage* inMontageToPlay, FGameplayTagContainer inEventTags, float inRate, FName inStartSection, bool inbStopWhenAbilityEnds, float inAnimRootMotionTranslationScale);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OwningAbility` | Input | `UGameplayAbility*` | — |
| `TaskInstanceName` | Input | `FName` | — |
| `inMontageToPlay` | Input | `UAnimMontage*` | — |
| `inEventTags` | Input | `FGameplayTagContainer` | — |
| `inRate` | Input | `float` | — |
| `inStartSection` | Input | `FName` | — |
| `inbStopWhenAbilityEnds` | Input | `bool` | — |
| `inAnimRootMotionTranslationScale` | Input | `float` | — |
| Return value | Output | `UMIAAbilityTask_PlayMontage*` | [UMIAAbilityTask_PlayMontage](MIAAbilityTask_PlayMontage.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnCompleted


<!-- auto-summary:fields:OnCompleted -->

> **Summary.** Callback invoked when completed occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayMontageAndWaitForEventDelegate OnCompleted;
```

Connected types: [FMIAPlayMontageAndWaitForEventDelegate](MIAPlayMontageAndWaitForEventDelegateDelegate.md).

### OnBlendOut


<!-- auto-summary:fields:OnBlendOut -->

> **Summary.** Callback invoked when blend out occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayMontageAndWaitForEventDelegate OnBlendOut;
```

Connected types: [FMIAPlayMontageAndWaitForEventDelegate](MIAPlayMontageAndWaitForEventDelegateDelegate.md).

### OnInterrupted


<!-- auto-summary:fields:OnInterrupted -->

> **Summary.** Callback invoked when interrupted occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayMontageAndWaitForEventDelegate OnInterrupted;
```

Connected types: [FMIAPlayMontageAndWaitForEventDelegate](MIAPlayMontageAndWaitForEventDelegateDelegate.md).

### OnCancelled


<!-- auto-summary:fields:OnCancelled -->

> **Summary.** Callback invoked when cancelled occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayMontageAndWaitForEventDelegate OnCancelled;
```

Connected types: [FMIAPlayMontageAndWaitForEventDelegate](MIAPlayMontageAndWaitForEventDelegateDelegate.md).

### EventReceived


<!-- auto-summary:fields:EventReceived -->

> **Summary.** Callback for event received.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayMontageAndWaitForEventDelegate EventReceived;
```

Connected types: [FMIAPlayMontageAndWaitForEventDelegate](MIAPlayMontageAndWaitForEventDelegateDelegate.md).

### OnTick


<!-- auto-summary:fields:OnTick -->

> **Summary.** Callback invoked when tick occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAMontageTickDelegate OnTick;
```

Connected types: [FMIAMontageTickDelegate](MIAMontageTickDelegateDelegate.md).

### MontageToPlay


<!-- auto-summary:fields:MontageToPlay -->

> **Summary.** Reference to the montage to play object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageToPlay;
```

### EventTags


<!-- auto-summary:fields:EventTags -->

> **Summary.** Gameplay tag for event tags.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTagContainer EventTags;
```

### Rate


<!-- auto-summary:fields:Rate -->

> **Summary.** Rate or multiplier for rate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Rate;
```

### StartSection


<!-- auto-summary:fields:StartSection -->

> **Summary.** Stored start section value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName StartSection;
```

### AnimRootMotionTranslationScale


<!-- auto-summary:fields:AnimRootMotionTranslationScale -->

> **Summary.** Rate or multiplier for anim root motion translation scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AnimRootMotionTranslationScale;
```

### bStopWhenAbilityEnds


<!-- auto-summary:fields:bStopWhenAbilityEnds -->

> **Summary.** Boolean flag for stop when ability ends.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bStopWhenAbilityEnds;
```
