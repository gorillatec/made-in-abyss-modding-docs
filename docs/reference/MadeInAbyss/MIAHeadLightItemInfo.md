# FMIAHeadLightItemInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured head light item info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHeadLightItemInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAHeadLightItemInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### HatItemId


<!-- auto-summary:fields:HatItemId -->

> **Summary.** Identifier for hat item.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 HatItemId;
```

### HoldingHeadLightItemClass


<!-- auto-summary:fields:HoldingHeadLightItemClass -->

> **Summary.** Stored holding head light item class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftClassPtr<AMIAHoldingItemBase> HoldingHeadLightItemClass;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### AttachOffsetLocation


<!-- auto-summary:fields:AttachOffsetLocation -->

> **Summary.** Spatial value for attach offset location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector AttachOffsetLocation;
```

### AttachOffsetRotation


<!-- auto-summary:fields:AttachOffsetRotation -->

> **Summary.** Spatial value for attach offset rotation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator AttachOffsetRotation;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAHeadLightItemInfoSet](MIAHeadLightItemInfoSet.md) | property | `HeadLightItemInfos` |
