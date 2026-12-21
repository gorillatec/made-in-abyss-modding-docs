# UMIAPartsMeshManager

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Coordinates parts mesh objects and lifecycle.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPartsMeshManager">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAPartsMeshManager : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### PartsType


<!-- auto-summary:fields:PartsType -->

> **Summary.** Category or mode used for parts type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAPartsMeshType PartsType;
```

Connected types: [EMIAPartsMeshType](EMIAPartsMeshType.md).

### PartsId


<!-- auto-summary:fields:PartsId -->

> **Summary.** Identifier for parts.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PartsId;
```

### PartsGender


<!-- auto-summary:fields:PartsGender -->

> **Summary.** Category or mode used for parts gender.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EGender PartsGender;
```

Connected types: [EGender](EGender.md).

### PartsMeshes


<!-- auto-summary:fields:PartsMeshes -->

> **Summary.** Collection of parts meshes values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsMesh> PartsMeshes;
```

Connected types: [FMIAPartsMesh](MIAPartsMesh.md).

### PartsMaterials


<!-- auto-summary:fields:PartsMaterials -->

> **Summary.** Collection of parts materials values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsMaterial> PartsMaterials;
```

Connected types: [FMIAPartsMaterial](MIAPartsMaterial.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAPartsMaterial](MIAPartsMaterial.md) | property | `RefManager` |
| [FMIAPartsMesh](MIAPartsMesh.md) | property | `RefManager` |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `PartsMeshManagerBodies` |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `RefBackpackMeshManager` |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `RefBootsMeshManager` |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `RefBottomsMeshManager` |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `RefFaceMeshManager` |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `RefGloveMeshManager` |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `RefHairMeshManager` |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `RefHatMeshManager` |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `RefMiscMeshManagers` |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `RefTopsMeshManager` |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `RefWhistleMeshManager` |
