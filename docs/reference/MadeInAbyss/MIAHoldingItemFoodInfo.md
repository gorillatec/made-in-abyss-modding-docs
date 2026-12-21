# FMIAHoldingItemFoodInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured holding item food info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItemFoodInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAHoldingItemFoodInfo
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

### SkeletalMeshPath


<!-- auto-summary:fields:SkeletalMeshPath -->

> **Summary.** Stored skeletal mesh path value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSoftObjectPath SkeletalMeshPath;
```

### StaticMeshPath


<!-- auto-summary:fields:StaticMeshPath -->

> **Summary.** Stored static mesh path value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSoftObjectPath StaticMeshPath;
```

### MotionSetId


<!-- auto-summary:fields:MotionSetId -->

> **Summary.** Identifier for motion set.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MotionSetId;
```

### bAllowEatWhenClimbing


<!-- auto-summary:fields:bAllowEatWhenClimbing -->

> **Summary.** Boolean flag for allow eat when climbing.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bAllowEatWhenClimbing;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAHoldingItemFoodInfoSet](MIAHoldingItemFoodInfoSet.md) | property | `Infos` |
