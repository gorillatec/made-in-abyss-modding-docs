# FMIAHitCollision

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups hit collision fields including collision, group into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHitCollision">Open this type in the interactive class reference</a>

```cpp
struct FMIAHitCollision
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Collision


<!-- auto-summary:fields:Collision -->

> **Summary.** Reference to the collision object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UPrimitiveComponent* Collision;
```

### Group


<!-- auto-summary:fields:Group -->

> **Summary.** Category or mode used for group.

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAAttackCollisionGroup Group;
```

Connected types: [EMIAAttackCollisionGroup](EMIAAttackCollisionGroup.md).

### PrevLocation


<!-- auto-summary:fields:PrevLocation -->

> **Summary.** Spatial value for prev location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector PrevLocation;
```
