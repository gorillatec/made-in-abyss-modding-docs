# UMIAHoldingItemWhistleInfoSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for holding item whistle info set.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItemWhistleInfoSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAHoldingItemWhistleInfoSet : public UDataAsset, public IMIADataAssetInterface
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)
- [IMIADataAssetInterface](MIADataAssetInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [ExecImport](#fn-execimport) | callable |

<a id="fn-execimport"></a>
### ExecImport


<!-- auto-summary:methods:ExecImport -->

> **Summary.** Performs exec import using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void ExecImport();
```

**Target:** a live `UMIAHoldingItemWhistleInfoSet` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### BaseInfo


<!-- auto-summary:fields:BaseInfo -->

> **Summary.** Stored base information value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHoldingItemInfo BaseInfo;
```

Connected types: [FMIAHoldingItemInfo](MIAHoldingItemInfo.md).

### Infos


<!-- auto-summary:fields:Infos -->

> **Summary.** Lookup table for infos.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<EWhistleRank, FMIAHoldingItemWhistleInfo> Infos;
```

Connected types: [EWhistleRank](EWhistleRank.md), [FMIAHoldingItemWhistleInfo](MIAHoldingItemWhistleInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAHoldingItem_WhistleBase](MIAHoldingItem_WhistleBase.md) | property | `WhistleInfoSet` |
| [UMIAHoldingItemInfoSet](MIAHoldingItemInfoSet.md) | property | `WhistleInfoSet` |
