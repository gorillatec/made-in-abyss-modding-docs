# UMIAPartsMeshSourceDataSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for parts mesh source data set.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPartsMeshSourceDataSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAPartsMeshSourceDataSet : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [AutoGenerate_NamedCharacter](#fn-autogenerate_namedcharacter) | callable |
| [AutoGenerate_GenericCharacter](#fn-autogenerate_genericcharacter) | callable |

<a id="fn-autogenerate_namedcharacter"></a>
### AutoGenerate_NamedCharacter


<!-- auto-summary:methods:AutoGenerate_NamedCharacter -->

> **Summary.** Performs auto generate named character using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void AutoGenerate_NamedCharacter();
```

**Target:** a live `UMIAPartsMeshSourceDataSet` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-autogenerate_genericcharacter"></a>
### AutoGenerate_GenericCharacter


<!-- auto-summary:methods:AutoGenerate_GenericCharacter -->

> **Summary.** Performs auto generate generic character using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void AutoGenerate_GenericCharacter();
```

**Target:** a live `UMIAPartsMeshSourceDataSet` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### BodyDatas


<!-- auto-summary:fields:BodyDatas -->

> **Summary.** Lookup table for body datas.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, FMIAPartsMeshSourceData> BodyDatas;
```

Connected types: [FMIAPartsMeshSourceData](MIAPartsMeshSourceData.md).

### FaceDatas


<!-- auto-summary:fields:FaceDatas -->

> **Summary.** Lookup table for face datas.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, FMIAPartsMeshSourceData> FaceDatas;
```

Connected types: [FMIAPartsMeshSourceData](MIAPartsMeshSourceData.md).

### HairDatas


<!-- auto-summary:fields:HairDatas -->

> **Summary.** Lookup table for hair datas.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, FMIAPartsMeshSourceData> HairDatas;
```

Connected types: [FMIAPartsMeshSourceData](MIAPartsMeshSourceData.md).

### HatDatas


<!-- auto-summary:fields:HatDatas -->

> **Summary.** Lookup table for hat datas.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, FMIAPartsMeshSourceData> HatDatas;
```

Connected types: [FMIAPartsMeshSourceData](MIAPartsMeshSourceData.md).

### TopsDatas


<!-- auto-summary:fields:TopsDatas -->

> **Summary.** Lookup table for tops datas.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, FMIAPartsMeshSourceData> TopsDatas;
```

Connected types: [FMIAPartsMeshSourceData](MIAPartsMeshSourceData.md).

### BottomsDatas


<!-- auto-summary:fields:BottomsDatas -->

> **Summary.** Lookup table for bottoms datas.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, FMIAPartsMeshSourceData> BottomsDatas;
```

Connected types: [FMIAPartsMeshSourceData](MIAPartsMeshSourceData.md).

### GloveDatas


<!-- auto-summary:fields:GloveDatas -->

> **Summary.** Lookup table for glove datas.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, FMIAPartsMeshSourceData> GloveDatas;
```

Connected types: [FMIAPartsMeshSourceData](MIAPartsMeshSourceData.md).

### BootsDatas


<!-- auto-summary:fields:BootsDatas -->

> **Summary.** Lookup table for boots datas.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, FMIAPartsMeshSourceData> BootsDatas;
```

Connected types: [FMIAPartsMeshSourceData](MIAPartsMeshSourceData.md).

### BackpackDatas


<!-- auto-summary:fields:BackpackDatas -->

> **Summary.** Lookup table for backpack datas.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, FMIAPartsMeshSourceData> BackpackDatas;
```

Connected types: [FMIAPartsMeshSourceData](MIAPartsMeshSourceData.md).

### WhistleDatas


<!-- auto-summary:fields:WhistleDatas -->

> **Summary.** Lookup table for whistle datas.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, FMIAPartsMeshSourceData> WhistleDatas;
```

Connected types: [FMIAPartsMeshSourceData](MIAPartsMeshSourceData.md).

### MiscDatas


<!-- auto-summary:fields:MiscDatas -->

> **Summary.** Lookup table for misc datas.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, FMIAPartsMeshSourceData> MiscDatas;
```

Connected types: [FMIAPartsMeshSourceData](MIAPartsMeshSourceData.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `GenericPartsMeshSourceDataSet` |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `NamedPartsMeshSourceDataSet` |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `GenericPartsMeshSourceDataSet` |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `NamedPartsMeshSourceDataSet` |
