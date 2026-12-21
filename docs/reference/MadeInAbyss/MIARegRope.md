# AMIARegRope

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines reg rope gameplay or editor data and behavior; extends seeker base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIARegRope">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIARegRope : public AMIASeekerBase
```

## Inheritance and interfaces

- [AMIASeekerBase](MIASeekerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### IdleMoveBS


<!-- auto-summary:fields:IdleMoveBS -->

> **Summary.** Reference to the idle move bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace1D* IdleMoveBS;
```

### ArmMeshPivot


<!-- auto-summary:fields:ArmMeshPivot -->

> **Summary.** Reference to the arm mesh pivot object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USceneComponent* ArmMeshPivot;
```

### ArmMesh


<!-- auto-summary:fields:ArmMesh -->

> **Summary.** Reference to the arm mesh object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USkeletalMeshComponent* ArmMesh;
```

### Wire


<!-- auto-summary:fields:Wire -->

> **Summary.** Reference to the wire object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIACableComponent* Wire;
```

Connected types: [UMIACableComponent](MIACableComponent.md).

### ArmOffsetLoc


<!-- auto-summary:fields:ArmOffsetLoc -->

> **Summary.** Vector value for arm offset loc.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector ArmOffsetLoc;
```

### ArmOffsetRot


<!-- auto-summary:fields:ArmOffsetRot -->

> **Summary.** Rotation value for arm offset rot.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FRotator ArmOffsetRot;
```

### PerWireMaterialLength


<!-- auto-summary:fields:PerWireMaterialLength -->

> **Summary.** Number or size of per wire material length.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PerWireMaterialLength;
```
