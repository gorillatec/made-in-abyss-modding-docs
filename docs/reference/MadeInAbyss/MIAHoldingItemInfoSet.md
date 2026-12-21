# UMIAHoldingItemInfoSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines holding item information set gameplay or editor data and behavior; extends data asset.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItemInfoSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAHoldingItemInfoSet : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Infos


<!-- auto-summary:fields:Infos -->

> **Summary.** Collection of infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAHoldingItemInfo> Infos;
```

Connected types: [FMIAHoldingItemInfo](MIAHoldingItemInfo.md).

### SimilarInfos


<!-- auto-summary:fields:SimilarInfos -->

> **Summary.** Collection of similar infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAHoldingItemSimilarInfo> SimilarInfos;
```

Connected types: [FMIAHoldingItemSimilarInfo](MIAHoldingItemSimilarInfo.md).

### FoodInfoSet


<!-- auto-summary:fields:FoodInfoSet -->

> **Summary.** Reference to the food information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAHoldingItemFoodInfoSet* FoodInfoSet;
```

Connected types: [UMIAHoldingItemFoodInfoSet](MIAHoldingItemFoodInfoSet.md).

### HeadLightInfoSet


<!-- auto-summary:fields:HeadLightInfoSet -->

> **Summary.** Reference to the head light information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAHeadLightItemInfoSet* HeadLightInfoSet;
```

Connected types: [UMIAHeadLightItemInfoSet](MIAHeadLightItemInfoSet.md).

### WhistleInfoSet


<!-- auto-summary:fields:WhistleInfoSet -->

> **Summary.** Reference to the whistle information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAHoldingItemWhistleInfoSet* WhistleInfoSet;
```

Connected types: [UMIAHoldingItemWhistleInfoSet](MIAHoldingItemWhistleInfoSet.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md) | property | `InfoSet` |
