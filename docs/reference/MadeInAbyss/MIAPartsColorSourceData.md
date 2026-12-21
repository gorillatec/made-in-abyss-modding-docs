# FMIAPartsColorSourceData

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups parts color source data fields including colors into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPartsColorSourceData">Open this type in the interactive class reference</a>

```cpp
struct FMIAPartsColorSourceData
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Colors


<!-- auto-summary:fields:Colors -->

> **Summary.** Collection of colors values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsColorIndividualSourceData> Colors;
```

Connected types: [FMIAPartsColorIndividualSourceData](MIAPartsColorIndividualSourceData.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAPartsColorSourceDataSet](MIAPartsColorSourceDataSet.md) | property | `EyeDatas` |
| [UMIAPartsColorSourceDataSet](MIAPartsColorSourceDataSet.md) | property | `FemaleEarDatas` |
| [UMIAPartsColorSourceDataSet](MIAPartsColorSourceDataSet.md) | property | `FemaleFaceDatas` |
| [UMIAPartsColorSourceDataSet](MIAPartsColorSourceDataSet.md) | property | `FemaleSkinDatas` |
| [UMIAPartsColorSourceDataSet](MIAPartsColorSourceDataSet.md) | property | `HairDatas` |
| [UMIAPartsColorSourceDataSet](MIAPartsColorSourceDataSet.md) | property | `InnerDatas` |
| [UMIAPartsColorSourceDataSet](MIAPartsColorSourceDataSet.md) | property | `MaleEarDatas` |
| [UMIAPartsColorSourceDataSet](MIAPartsColorSourceDataSet.md) | property | `MaleFaceDatas` |
| [UMIAPartsColorSourceDataSet](MIAPartsColorSourceDataSet.md) | property | `MaleSkinDatas` |
