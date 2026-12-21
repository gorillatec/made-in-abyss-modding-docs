# UMIAHoldingItemComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds holding item behavior to its owning actor; extends scene component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItemComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAHoldingItemComponent : public USceneComponent
```

## Inheritance and interfaces

- `USceneComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### EquippedItems


<!-- auto-summary:fields:EquippedItems -->

> **Summary.** Collection of equipped items values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIAHoldingItemBase*> EquippedItems;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### KeepEquippedItems


<!-- auto-summary:fields:KeepEquippedItems -->

> **Summary.** Collection of keep equipped items values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIAHoldingItemBase*> KeepEquippedItems;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### RefManager


<!-- auto-summary:fields:RefManager -->

> **Summary.** Reference to the ref manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAHoldingItemManagerComponent* RefManager;
```

Connected types: [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md).
