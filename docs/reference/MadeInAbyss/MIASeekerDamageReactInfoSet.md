# UMIASeekerDamageReactInfoSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for seeker damage react info set.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerDamageReactInfoSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASeekerDamageReactInfoSet : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [Sort](#fn-sort) | callable |

<a id="fn-sort"></a>
### Sort


<!-- auto-summary:methods:Sort -->

> **Summary.** Performs sort using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void Sort();
```

**Target:** a live `UMIASeekerDamageReactInfoSet` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Infos


<!-- auto-summary:fields:Infos -->

> **Summary.** Lookup table for infos.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FGameplayTag, FMIASeekerDamageReactInfo> Infos;
```

Connected types: [FMIASeekerDamageReactInfo](MIASeekerDamageReactInfo.md).

### SimilarInfos


<!-- auto-summary:fields:SimilarInfos -->

> **Summary.** Lookup table for similar infos.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<FGameplayTag, FMIASeekerSimilarInfo> SimilarInfos;
```

Connected types: [FMIASeekerSimilarInfo](MIASeekerSimilarInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIASeekerBase](MIASeekerBase.md) | property | `DamageReactInfoSet` |
| [UMIACompositeSettingInfoSet](MIACompositeSettingInfoSet.md) | property | `DamageReactInfoSet` |
