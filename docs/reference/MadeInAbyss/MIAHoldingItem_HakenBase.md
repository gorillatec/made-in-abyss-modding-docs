# AMIAHoldingItem_HakenBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared holding item haken behavior and data.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItem_HakenBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAHoldingItem_HakenBase : public AMIAHoldingItemWithAsyncLoadBase
```

## Inheritance and interfaces

- [AMIAHoldingItemWithAsyncLoadBase](MIAHoldingItemWithAsyncLoadBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### HakenActorComponent


<!-- auto-summary:fields:HakenActorComponent -->

> **Summary.** Reference to the haken actor component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UChildActorComponent* HakenActorComponent;
```

### HoldHakenMesh


<!-- auto-summary:fields:HoldHakenMesh -->

> **Summary.** Reference to the hold haken mesh object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UStaticMesh* HoldHakenMesh;
```

### InstallHakenMesh


<!-- auto-summary:fields:InstallHakenMesh -->

> **Summary.** Reference to the install haken mesh object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UStaticMesh* InstallHakenMesh;
```
