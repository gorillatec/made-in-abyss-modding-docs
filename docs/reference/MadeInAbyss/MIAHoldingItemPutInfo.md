# FMIAHoldingItemPutInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured holding item put info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItemPutInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAHoldingItemPutInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### PutGimmickClass


<!-- auto-summary:fields:PutGimmickClass -->

> **Summary.** Stored put gimmick class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<AMIAGimmickBase> PutGimmickClass;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### PutGimmickRadius


<!-- auto-summary:fields:PutGimmickRadius -->

> **Summary.** Spatial limit or size for put gimmick radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PutGimmickRadius;
```

### PutOffsetLocation


<!-- auto-summary:fields:PutOffsetLocation -->

> **Summary.** Spatial value for put offset location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector PutOffsetLocation;
```

### PutOffsetRotation


<!-- auto-summary:fields:PutOffsetRotation -->

> **Summary.** Spatial value for put offset rotation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator PutOffsetRotation;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | returns | [GetCurrentHoldingItemPutInfo](MIAPlayerBase.md#fn-getcurrentholdingitemputinfo) |
| [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) | property | `PutInfo` |
