# UMIAPartsColorSourceDataSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for parts color source data set.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPartsColorSourceDataSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAPartsColorSourceDataSet : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [FillDefaultColor](#fn-filldefaultcolor) | callable |

<a id="fn-filldefaultcolor"></a>
### FillDefaultColor


<!-- auto-summary:methods:FillDefaultColor -->

> **Summary.** Performs fill default color using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void FillDefaultColor();
```

**Target:** a live `UMIAPartsColorSourceDataSet` instance or a derived instance. Drag from that typed object reference to find the node.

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
TArray<FMIAPartsColorSourceData> EyeDatas;
```

Connected types: [FMIAPartsColorSourceData](MIAPartsColorSourceData.md).

### MaleFaceDatas


<!-- auto-summary:fields:MaleFaceDatas -->

> **Summary.** Collection of male face datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsColorSourceData> MaleFaceDatas;
```

Connected types: [FMIAPartsColorSourceData](MIAPartsColorSourceData.md).

### FemaleFaceDatas


<!-- auto-summary:fields:FemaleFaceDatas -->

> **Summary.** Collection of female face datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsColorSourceData> FemaleFaceDatas;
```

Connected types: [FMIAPartsColorSourceData](MIAPartsColorSourceData.md).

### MaleSkinDatas


<!-- auto-summary:fields:MaleSkinDatas -->

> **Summary.** Collection of male skin datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsColorSourceData> MaleSkinDatas;
```

Connected types: [FMIAPartsColorSourceData](MIAPartsColorSourceData.md).

### FemaleSkinDatas


<!-- auto-summary:fields:FemaleSkinDatas -->

> **Summary.** Collection of female skin datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsColorSourceData> FemaleSkinDatas;
```

Connected types: [FMIAPartsColorSourceData](MIAPartsColorSourceData.md).

### HairDatas


<!-- auto-summary:fields:HairDatas -->

> **Summary.** Collection of hair datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsColorSourceData> HairDatas;
```

Connected types: [FMIAPartsColorSourceData](MIAPartsColorSourceData.md).

### InnerDatas


<!-- auto-summary:fields:InnerDatas -->

> **Summary.** Collection of inner datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsColorSourceData> InnerDatas;
```

Connected types: [FMIAPartsColorSourceData](MIAPartsColorSourceData.md).

### MaleEarDatas


<!-- auto-summary:fields:MaleEarDatas -->

> **Summary.** Collection of male ear datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsColorSourceData> MaleEarDatas;
```

Connected types: [FMIAPartsColorSourceData](MIAPartsColorSourceData.md).

### FemaleEarDatas


<!-- auto-summary:fields:FemaleEarDatas -->

> **Summary.** Collection of female ear datas values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsColorSourceData> FemaleEarDatas;
```

Connected types: [FMIAPartsColorSourceData](MIAPartsColorSourceData.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAPartsMaterialSourceDataSet](MIAPartsMaterialSourceDataSet.md) | property | `PartsColorDataSet` |
