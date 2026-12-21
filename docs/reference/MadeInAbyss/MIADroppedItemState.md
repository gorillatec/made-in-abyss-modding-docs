# FMIADroppedItemState

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups dropped item state fields including elapsed time, index into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIADroppedItemState">Open this type in the interactive class reference</a>

```cpp
struct FMIADroppedItemState
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Index


<!-- auto-summary:fields:Index -->

> **Summary.** Position of the selected entry in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Index;
```

### ItemId


<!-- auto-summary:fields:ItemId -->

> **Summary.** Identifier for item.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ItemId;
```

### ElapsedTime


<!-- auto-summary:fields:ElapsedTime -->

> **Summary.** Timing value for elapsed time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ElapsedTime;
```

### Location


<!-- auto-summary:fields:Location -->

> **Summary.** Spatial value for location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Location;
```

### Rotation


<!-- auto-summary:fields:Rotation -->

> **Summary.** Spatial value for rotation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator Rotation;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGimmickState](MIAGimmickState.md) | Output reference | [GetDroppedItemStates / States](MIAGimmickState.md#fn-getdroppeditemstates) |
| [UMIAGimmickState](MIAGimmickState.md) | property | `DroppedItemStates` |
