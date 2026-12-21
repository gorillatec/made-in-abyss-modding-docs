# UMIAAbilityTask_PlayMontage

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 57 · C++ access: `public` · callable; static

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

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayMontageAndWaitForEventDelegate OnCompleted;
```

Connected types: [FMIAPlayMontageAndWaitForEventDelegate](MIAPlayMontageAndWaitForEventDelegateDelegate.md).

### OnBlendOut

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayMontageAndWaitForEventDelegate OnBlendOut;
```

Connected types: [FMIAPlayMontageAndWaitForEventDelegate](MIAPlayMontageAndWaitForEventDelegateDelegate.md).

### OnInterrupted

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayMontageAndWaitForEventDelegate OnInterrupted;
```

Connected types: [FMIAPlayMontageAndWaitForEventDelegate](MIAPlayMontageAndWaitForEventDelegateDelegate.md).

### OnCancelled

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayMontageAndWaitForEventDelegate OnCancelled;
```

Connected types: [FMIAPlayMontageAndWaitForEventDelegate](MIAPlayMontageAndWaitForEventDelegateDelegate.md).

### EventReceived

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAPlayMontageAndWaitForEventDelegate EventReceived;
```

Connected types: [FMIAPlayMontageAndWaitForEventDelegate](MIAPlayMontageAndWaitForEventDelegateDelegate.md).

### OnTick

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAMontageTickDelegate OnTick;
```

Connected types: [FMIAMontageTickDelegate](MIAMontageTickDelegateDelegate.md).

### MontageToPlay

Header line 36 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* MontageToPlay;
```

### EventTags

Header line 39 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTagContainer EventTags;
```

### Rate

Header line 42 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Rate;
```

### StartSection

Header line 45 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName StartSection;
```

### AnimRootMotionTranslationScale

Header line 48 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AnimRootMotionTranslationScale;
```

### bStopWhenAbilityEnds

Header line 51 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bStopWhenAbilityEnds;
```
