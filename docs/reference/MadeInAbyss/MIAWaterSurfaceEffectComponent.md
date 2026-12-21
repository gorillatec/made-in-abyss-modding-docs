# UMIAWaterSurfaceEffectComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 34 · C++ access: `public` · callable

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

Header line 37 · C++ access: `public` · callable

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

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAWaterSurfaceEffectDataSet* EffectDataSet;
```

Connected types: [UMIAWaterSurfaceEffectDataSet](MIAWaterSurfaceEffectDataSet.md).

### OnDeepWaterSurfaceInDelegate

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAWaterSurfaceInDelegate OnDeepWaterSurfaceInDelegate;
```

Connected types: [FMIAWaterSurfaceInDelegate](MIAWaterSurfaceInDelegateDelegate.md).

### OnDeepWaterSurfaceOutDelegate

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAWaterSurfaceOutDelegate OnDeepWaterSurfaceOutDelegate;
```

Connected types: [FMIAWaterSurfaceOutDelegate](MIAWaterSurfaceOutDelegateDelegate.md).

### RefOwnerChara

Header line 28 · C++ `protected` · read/write in Blueprint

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
