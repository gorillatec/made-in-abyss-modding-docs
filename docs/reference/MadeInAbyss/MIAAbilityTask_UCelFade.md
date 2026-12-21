# UMIAAbilityTask_UCelFade

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ability task ucel fade.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAbilityTask_UCelFade">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAbilityTask_UCelFade : public UAbilityTask
```

## Inheritance and interfaces

- `UAbilityTask` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetAlpha](#fn-setalpha) | callable; static |
| [Fade](#fn-fade) | callable; static |

<a id="fn-setalpha"></a>
### SetAlpha


<!-- auto-summary:methods:SetAlpha -->

> **Summary.** Sets or updates alpha.

```cpp
UFUNCTION(BlueprintCallable)
static void SetAlpha(ACharacter* targetCharacter, float Alpha);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `targetCharacter` | Input | `ACharacter*` | — |
| `Alpha` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-fade"></a>
### Fade


<!-- auto-summary:methods:Fade -->

> **Summary.** Performs fade using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
static UMIAAbilityTask_UCelFade* Fade(UGameplayAbility* OwningAbility, FName TaskInstanceName, ACharacter* targetCharacter, float srcAlpha, float dstAlpha, bool _bMultiply, float FadeTime, TEnumAsByte<EEasingFunc::Type> easeType);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OwningAbility` | Input | `UGameplayAbility*` | — |
| `TaskInstanceName` | Input | `FName` | — |
| `targetCharacter` | Input | `ACharacter*` | — |
| `srcAlpha` | Input | `float` | — |
| `dstAlpha` | Input | `float` | — |
| `_bMultiply` | Input | `bool` | — |
| `FadeTime` | Input | `float` | — |
| `easeType` | Input | `TEnumAsByte<EEasingFunc::Type>` | [Type](../CascadeExtensionPlugin/ESpaceAxis.md) |
| Return value | Output | `UMIAAbilityTask_UCelFade*` | [UMIAAbilityTask_UCelFade](MIAAbilityTask_UCelFade.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnTick


<!-- auto-summary:fields:OnTick -->

> **Summary.** Callback invoked when tick occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FUCelFadeTickDelegate OnTick;
```

Connected types: [FUCelFadeTickDelegate](UCelFadeTickDelegateDelegate.md).

### OnFinished


<!-- auto-summary:fields:OnFinished -->

> **Summary.** Callback invoked when finished occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FUCelFadeVoidDelegate OnFinished;
```

Connected types: [FUCelFadeVoidDelegate](UCelFadeVoidDelegateDelegate.md).

### RefUCel


<!-- auto-summary:fields:RefUCel -->

> **Summary.** Reference to the ref u cel object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UUCelCharaComponent* RefUCel;
```

Connected types: [UUCelCharaComponent](UCelCharaComponent.md).
