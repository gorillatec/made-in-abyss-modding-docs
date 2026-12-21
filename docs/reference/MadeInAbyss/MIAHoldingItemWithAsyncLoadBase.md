# AMIAHoldingItemWithAsyncLoadBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared holding item with async load behavior and data; extends holding item base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItemWithAsyncLoadBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAHoldingItemWithAsyncLoadBase : public AMIAHoldingItemBase
```

## Inheritance and interfaces

- [AMIAHoldingItemBase](MIAHoldingItemBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### WantSpawnGimmickClass


<!-- auto-summary:fields:WantSpawnGimmickClass -->

> **Summary.** Stored want spawn gimmick class value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftClassPtr<AMIAGimmickBase> WantSpawnGimmickClass;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### WantLoadObjectPath


<!-- auto-summary:fields:WantLoadObjectPath -->

> **Summary.** Stored want load object path value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSoftObjectPath WantLoadObjectPath;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAHoldingItem_DeviceBase](MIAHoldingItem_DeviceBase.md) | inherits | parent / interface |
| [AMIAHoldingItem_DummyBackpackBase](MIAHoldingItem_DummyBackpackBase.md) | inherits | parent / interface |
| [AMIAHoldingItem_HakenBase](MIAHoldingItem_HakenBase.md) | inherits | parent / interface |
| [AMIAHoldingItem_RangedWeaponBase](MIAHoldingItem_RangedWeaponBase.md) | inherits | parent / interface |
