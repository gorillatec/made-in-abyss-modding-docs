# UMeshDataProvider

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Interface for reading mesh revisions and triangle geometry.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.MeshDataProvider">Open this type in the interactive class reference</a>

```cpp
class CASCADEEXTENSIONPLUGIN_API UMeshDataProvider : public UInterface
class CASCADEEXTENSIONPLUGIN_API IMeshDataProvider : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [GetMeshTriangleData](#fn-getmeshtriangledata) | overridable native event; pure (UE4 const/output rule) |
| [GetDataRevision](#fn-getdatarevision) | overridable native event; pure (UE4 const/output rule) |

<a id="fn-getmeshtriangledata"></a>
### GetMeshTriangleData


<!-- auto-summary:methods:GetMeshTriangleData -->

> **Summary.** Returns triangle indices and vertex positions for a mesh.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FMeshTriangleData GetMeshTriangleData() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMeshTriangleData` | [FMeshTriangleData](MeshTriangleData.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdatarevision"></a>
### GetDataRevision


<!-- auto-summary:methods:GetDataRevision -->

> **Summary.** Returns the revision for supplied mesh data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 GetDataRevision() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
