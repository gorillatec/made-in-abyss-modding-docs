# UMIAProjectileTrajectoryComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds projectile trajectory behavior to its owning actor; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAProjectileTrajectoryComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAProjectileTrajectoryComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetPoints](#fn-setpoints) | callable |

<a id="fn-setpoints"></a>
### SetPoints


<!-- auto-summary:methods:SetPoints -->

> **Summary.** Sets or updates points.

```cpp
UFUNCTION(BlueprintCallable)
void SetPoints(const TArray<FVector>& Points, float MaxRange);
```

**Target:** a live `UMIAProjectileTrajectoryComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Points` | Input | `const TArray<FVector>&` | — |
| `MaxRange` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SplineComponent


<!-- auto-summary:fields:SplineComponent -->

> **Summary.** Reference to the spline component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USplineComponent* SplineComponent;
```

### MaxArraySize


<!-- auto-summary:fields:MaxArraySize -->

> **Summary.** Number or size of max array size.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MaxArraySize;
```

### Mesh


<!-- auto-summary:fields:Mesh -->

> **Summary.** Reference to the mesh object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UStaticMesh* Mesh;
```

### SplineMeshMaterial


<!-- auto-summary:fields:SplineMeshMaterial -->

> **Summary.** Reference to the spline mesh material object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMaterialInterface* SplineMeshMaterial;
```

### SplineMeshes


<!-- auto-summary:fields:SplineMeshes -->

> **Summary.** Collection of spline meshes values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
TArray<USplineMeshComponent*> SplineMeshes;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `ProjectileTrajectoryComponent` |
