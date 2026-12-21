# UMIAPartsMaterialSourceDataSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for parts material source data set.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPartsMaterialSourceDataSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAPartsMaterialSourceDataSet : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [AutoGenerate_GenericCharacter](#fn-autogenerate_genericcharacter) | callable |

<a id="fn-autogenerate_genericcharacter"></a>
### AutoGenerate_GenericCharacter


<!-- auto-summary:methods:AutoGenerate_GenericCharacter -->

> **Summary.** Performs auto generate generic character using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void AutoGenerate_GenericCharacter();
```

**Target:** a live `UMIAPartsMaterialSourceDataSet` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### EyeDatas


<!-- auto-summary:fields:EyeDatas -->

> **Summary.** Collection of eye datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsMaterialSourceData> EyeDatas;
```

Connected types: [FMIAPartsMaterialSourceData](MIAPartsMaterialSourceData.md).

### MaleFaceDatas


<!-- auto-summary:fields:MaleFaceDatas -->

> **Summary.** Collection of male face datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsMaterialSourceData> MaleFaceDatas;
```

Connected types: [FMIAPartsMaterialSourceData](MIAPartsMaterialSourceData.md).

### FemaleFaceDatas


<!-- auto-summary:fields:FemaleFaceDatas -->

> **Summary.** Collection of female face datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsMaterialSourceData> FemaleFaceDatas;
```

Connected types: [FMIAPartsMaterialSourceData](MIAPartsMaterialSourceData.md).

### MaleSkinDatas


<!-- auto-summary:fields:MaleSkinDatas -->

> **Summary.** Collection of male skin datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsMaterialSourceData> MaleSkinDatas;
```

Connected types: [FMIAPartsMaterialSourceData](MIAPartsMaterialSourceData.md).

### FemaleSkinDatas


<!-- auto-summary:fields:FemaleSkinDatas -->

> **Summary.** Collection of female skin datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsMaterialSourceData> FemaleSkinDatas;
```

Connected types: [FMIAPartsMaterialSourceData](MIAPartsMaterialSourceData.md).

### MaleSkinForRoomwearDatas


<!-- auto-summary:fields:MaleSkinForRoomwearDatas -->

> **Summary.** Collection of male skin for roomwear datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsMaterialSourceData> MaleSkinForRoomwearDatas;
```

Connected types: [FMIAPartsMaterialSourceData](MIAPartsMaterialSourceData.md).

### FemaleSkinForRoomwearDatas


<!-- auto-summary:fields:FemaleSkinForRoomwearDatas -->

> **Summary.** Collection of female skin for roomwear datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsMaterialSourceData> FemaleSkinForRoomwearDatas;
```

Connected types: [FMIAPartsMaterialSourceData](MIAPartsMaterialSourceData.md).

### HairDatas


<!-- auto-summary:fields:HairDatas -->

> **Summary.** Collection of hair datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsMaterialSourceData> HairDatas;
```

Connected types: [FMIAPartsMaterialSourceData](MIAPartsMaterialSourceData.md).

### InnerDatas


<!-- auto-summary:fields:InnerDatas -->

> **Summary.** Collection of inner datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsMaterialSourceData> InnerDatas;
```

Connected types: [FMIAPartsMaterialSourceData](MIAPartsMaterialSourceData.md).

### PartsColorDataSet


<!-- auto-summary:fields:PartsColorDataSet -->

> **Summary.** Reference to the parts color data set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsColorSourceDataSet* PartsColorDataSet;
```

Connected types: [UMIAPartsColorSourceDataSet](MIAPartsColorSourceDataSet.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `PartsMaterialSourceDataSet` |
