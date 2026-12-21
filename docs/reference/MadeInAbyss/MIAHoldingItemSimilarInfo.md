# FMIAHoldingItemSimilarInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured holding item similar info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItemSimilarInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAHoldingItemSimilarInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ItemId


<!-- auto-summary:fields:ItemId -->

> **Summary.** Identifier for item.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ItemId;
```

### ItemClass


<!-- auto-summary:fields:ItemClass -->

> **Summary.** Stored item class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AMIAHoldingItemBase> ItemClass;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### HoldingItemClass


<!-- auto-summary:fields:HoldingItemClass -->

> **Summary.** Stored holding item class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftClassPtr<AMIAHoldingItemBase> HoldingItemClass;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### SimilarItemId


<!-- auto-summary:fields:SimilarItemId -->

> **Summary.** Identifier for similar item.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SimilarItemId;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAHoldingItemInfoSet](MIAHoldingItemInfoSet.md) | property | `SimilarInfos` |
