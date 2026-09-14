# UMIAHoldingItemInfoSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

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

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAHoldingItemInfo> Infos;
```

Connected types: [FMIAHoldingItemInfo](MIAHoldingItemInfo.md).

### SimilarInfos

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAHoldingItemSimilarInfo> SimilarInfos;
```

Connected types: [FMIAHoldingItemSimilarInfo](MIAHoldingItemSimilarInfo.md).

### FoodInfoSet

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAHoldingItemFoodInfoSet* FoodInfoSet;
```

Connected types: [UMIAHoldingItemFoodInfoSet](MIAHoldingItemFoodInfoSet.md).

### HeadLightInfoSet

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAHeadLightItemInfoSet* HeadLightInfoSet;
```

Connected types: [UMIAHeadLightItemInfoSet](MIAHeadLightItemInfoSet.md).

### WhistleInfoSet

Header line 28 · C++ `public` · read/write in Blueprint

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
