# FMIAPartsMesh

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups parts mesh fields including condition bits, mesh component into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPartsMesh">Open this type in the interactive class reference</a>

```cpp
struct FMIAPartsMesh
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MeshComponent


<!-- auto-summary:fields:MeshComponent -->

> **Summary.** Reference to the mesh component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USkeletalMeshComponent* MeshComponent;
```

### RefMesh


<!-- auto-summary:fields:RefMesh -->

> **Summary.** Reference to the ref mesh object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<USkeletalMesh> RefMesh;
```

### RefManager


<!-- auto-summary:fields:RefManager -->

> **Summary.** Reference to the ref manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<UMIAPartsMeshManager> RefManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### ConditionBits


<!-- auto-summary:fields:ConditionBits -->

> **Summary.** Numeric value for condition bits.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 ConditionBits;
```

### SocketName


<!-- auto-summary:fields:SocketName -->

> **Summary.** Stored socket name value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName SocketName;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAPartsMeshManager](MIAPartsMeshManager.md) | property | `PartsMeshes` |
