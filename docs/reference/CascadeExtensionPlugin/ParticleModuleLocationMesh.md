# UParticleModuleLocationMesh

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Spawns particles across a static or provider-supplied mesh surface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.ParticleModuleLocationMesh">Open this type in the interactive class reference</a>

```cpp
class UParticleModuleLocationMesh : public UAbstractParticleModule
```

## Inheritance and interfaces

- [UAbstractParticleModule](AbstractParticleModule.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnCachedActorDestroyed](#fn-oncachedactordestroyed) | callable |

<a id="fn-oncachedactordestroyed"></a>
### OnCachedActorDestroyed


<!-- auto-summary:methods:OnCachedActorDestroyed -->

> **Summary.** Clears cached provider data when its actor is destroyed.

```cpp
UFUNCTION(BlueprintCallable)
void OnCachedActorDestroyed(AActor* DestroyedActor);
```

**Target:** a live `UParticleModuleLocationMesh` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `DestroyedActor` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SurfaceMesh


<!-- auto-summary:fields:SurfaceMesh -->

> **Summary.** Static mesh surface used as the spawn source.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UStaticMesh* SurfaceMesh;
```

### DynamicMeshParameterName


<!-- auto-summary:fields:DynamicMeshParameterName -->

> **Summary.** Named runtime mesh parameter used for spawn locations.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName DynamicMeshParameterName;
```

### MeshTransform


<!-- auto-summary:fields:MeshTransform -->

> **Summary.** Transform applied to mesh-based positions.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FTransform MeshTransform;
```

### EqualTriangeWeight


<!-- auto-summary:fields:EqualTriangeWeight -->

> **Summary.** Weights each triangle equally when sampling the mesh.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool EqualTriangeWeight;
```

### VelocityScale


<!-- auto-summary:fields:VelocityScale -->

> **Summary.** Distribution scaling velocity from the mesh surface.

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
FRawDistributionFloat VelocityScale;
```
