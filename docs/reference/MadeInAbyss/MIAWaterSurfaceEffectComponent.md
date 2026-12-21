# UMIAWaterSurfaceEffectComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds water surface effect behavior to its owning actor; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAWaterSurfaceEffectComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAWaterSurfaceEffectComponent : public UActorComponent, public IMIAGameplayTagsNotify, public IMIACharaComponentInterface
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)
- [IMIAGameplayTagsNotify](MIAGameplayTagsNotify.md)
- [IMIACharaComponentInterface](MIACharaComponentInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnOwnerLanded](#fn-onownerlanded) | callable |
| [OnOwnerJumped](#fn-onownerjumped) | callable |

<a id="fn-onownerlanded"></a>
### OnOwnerLanded


<!-- auto-summary:methods:OnOwnerLanded -->

> **Summary.** Handles the owner landed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnOwnerLanded(const FHitResult& Hit);
```

**Target:** a live `UMIAWaterSurfaceEffectComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Hit` | Input | `const FHitResult&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onownerjumped"></a>
### OnOwnerJumped


<!-- auto-summary:methods:OnOwnerJumped -->

> **Summary.** Handles the owner jumped event.

```cpp
UFUNCTION(BlueprintCallable)
void OnOwnerJumped();
```

**Target:** a live `UMIAWaterSurfaceEffectComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### EffectDataSet


<!-- auto-summary:fields:EffectDataSet -->

> **Summary.** Reference to the effect data set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAWaterSurfaceEffectDataSet* EffectDataSet;
```

Connected types: [UMIAWaterSurfaceEffectDataSet](MIAWaterSurfaceEffectDataSet.md).

### OnDeepWaterSurfaceInDelegate


<!-- auto-summary:fields:OnDeepWaterSurfaceInDelegate -->

> **Summary.** Callback invoked when deep water surface in delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAWaterSurfaceInDelegate OnDeepWaterSurfaceInDelegate;
```

Connected types: [FMIAWaterSurfaceInDelegate](MIAWaterSurfaceInDelegateDelegate.md).

### OnDeepWaterSurfaceOutDelegate


<!-- auto-summary:fields:OnDeepWaterSurfaceOutDelegate -->

> **Summary.** Callback invoked when deep water surface out delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAWaterSurfaceOutDelegate OnDeepWaterSurfaceOutDelegate;
```

Connected types: [FMIAWaterSurfaceOutDelegate](MIAWaterSurfaceOutDelegateDelegate.md).

### RefOwnerChara


<!-- auto-summary:fields:RefOwnerChara -->

> **Summary.** Reference to the ref owner chara object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<ACharacter> RefOwnerChara;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAISupporterBase](MIAAISupporterBase.md) | property | `WaterSurfaceEffectComponent` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `WaterSurfaceEffectComponent` |
