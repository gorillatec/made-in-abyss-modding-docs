# FMeshTriangleData

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Triangle indices and vertex positions returned by a mesh provider.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.MeshTriangleData">Open this type in the interactive class reference</a>

```cpp
struct CASCADEEXTENSIONPLUGIN_API FMeshTriangleData
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Vertices


<!-- auto-summary:fields:Vertices -->

> **Summary.** Vertex positions referenced by the triangle indices.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FVector> Vertices;
```

### Indices


<!-- auto-summary:fields:Indices -->

> **Summary.** Vertex-index triplets defining mesh triangles.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FTriangleIndices> Indices;
```

Connected types: [FTriangleIndices](TriangleIndices.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMeshDataProvider](MeshDataProvider.md) | returns | [GetMeshTriangleData](MeshDataProvider.md#fn-getmeshtriangledata) |
