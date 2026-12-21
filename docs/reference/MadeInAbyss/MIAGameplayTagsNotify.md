# UMIAGameplayTagsNotify

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines gameplay tags notify gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGameplayTagsNotify">Open this type in the interactive class reference</a>

```cpp
class UMIAGameplayTagsNotify : public UInterface
class IMIAGameplayTagsNotify : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [GameplayTagsNotifyTick](#fn-gameplaytagsnotifytick) | overridable native event; callable |
| [GameplayTagsNotifyEnd](#fn-gameplaytagsnotifyend) | overridable native event; callable |
| [GameplayTagsNotifyBegin](#fn-gameplaytagsnotifybegin) | overridable native event; callable |

<a id="fn-gameplaytagsnotifytick"></a>
### GameplayTagsNotifyTick


<!-- auto-summary:methods:GameplayTagsNotifyTick -->

> **Summary.** Performs gameplay tags notify tick using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void GameplayTagsNotifyTick(const FGameplayTagContainer& Tags, float FrameDeltaTime);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tags` | Input | `const FGameplayTagContainer&` | — |
| `FrameDeltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gameplaytagsnotifyend"></a>
### GameplayTagsNotifyEnd


<!-- auto-summary:methods:GameplayTagsNotifyEnd -->

> **Summary.** Performs gameplay tags notify end using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void GameplayTagsNotifyEnd(const FGameplayTagContainer& Tags);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tags` | Input | `const FGameplayTagContainer&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gameplaytagsnotifybegin"></a>
### GameplayTagsNotifyBegin


<!-- auto-summary:methods:GameplayTagsNotifyBegin -->

> **Summary.** Performs gameplay tags notify begin using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void GameplayTagsNotifyBegin(const FGameplayTagContainer& Tags, float TotalDuration);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tags` | Input | `const FGameplayTagContainer&` | — |
| `TotalDuration` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACharacterBase](MIACharacterBase.md) | inherits | parent / interface |
| [AMIAHoldingItemBase](MIAHoldingItemBase.md) | inherits | parent / interface |
| [UMIAFacialManagerComponent](MIAFacialManagerComponent.md) | inherits | parent / interface |
| [UMIAGA_CharacterBase](MIAGA_CharacterBase.md) | inherits | parent / interface |
| [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md) | inherits | parent / interface |
| [UMIAWaterSurfaceEffectComponent](MIAWaterSurfaceEffectComponent.md) | inherits | parent / interface |
