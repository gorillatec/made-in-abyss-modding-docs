# FMIAPartsColorSourceData

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
struct FMIAPartsColorSourceData
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Colors

Header line 10 · C++ `public` · read/write in Blueprint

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
