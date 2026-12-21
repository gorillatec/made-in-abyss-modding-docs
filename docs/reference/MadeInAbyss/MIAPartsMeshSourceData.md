# FMIAPartsMeshSourceData

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups parts mesh source data fields including character name, meshes into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPartsMeshSourceData">Open this type in the interactive class reference</a>

```cpp
struct FMIAPartsMeshSourceData
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Meshes


<!-- auto-summary:fields:Meshes -->

> **Summary.** Collection of meshes values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsMeshIndividualSourceData> Meshes;
```

Connected types: [FMIAPartsMeshIndividualSourceData](MIAPartsMeshIndividualSourceData.md).

### SocketName


<!-- auto-summary:fields:SocketName -->

> **Summary.** Stored socket name value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName SocketName;
```

### CharacterName


<!-- auto-summary:fields:CharacterName -->

> **Summary.** Stored character name value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName CharacterName;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md) | property | `BackpackDatas` |
| [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md) | property | `BodyDatas` |
| [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md) | property | `BootsDatas` |
| [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md) | property | `BottomsDatas` |
| [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md) | property | `FaceDatas` |
| [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md) | property | `GloveDatas` |
| [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md) | property | `HairDatas` |
| [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md) | property | `HatDatas` |
| [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md) | property | `MiscDatas` |
| [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md) | property | `TopsDatas` |
| [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md) | property | `WhistleDatas` |
