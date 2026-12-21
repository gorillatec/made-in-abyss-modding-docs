# FMIAClimbCollisionData

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups climb collision data fields including collision actor, collision comp into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAClimbCollisionData">Open this type in the interactive class reference</a>

```cpp
struct FMIAClimbCollisionData
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### CollisionActor


<!-- auto-summary:fields:CollisionActor -->

> **Summary.** Reference to the collision actor object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AActor* CollisionActor;
```

### CollisionComp


<!-- auto-summary:fields:CollisionComp -->

> **Summary.** Reference to the collision comp object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UPrimitiveComponent* CollisionComp;
```

### Type


<!-- auto-summary:fields:Type -->

> **Summary.** Category or mode used for type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAClimbCollisionType Type;
```

Connected types: [EMIAClimbCollisionType](EMIAClimbCollisionType.md).
