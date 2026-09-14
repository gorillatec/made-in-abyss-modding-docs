# FMIAPartsMaterialSourceData

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
struct FMIAPartsMaterialSourceData
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Materials

Header line 10 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPartsMaterialIndividualSourceData> Materials;
```

Connected types: [FMIAPartsMaterialIndividualSourceData](MIAPartsMaterialIndividualSourceData.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAPartsMaterialSourceDataSet](MIAPartsMaterialSourceDataSet.md) | property | `EyeDatas` |
| [UMIAPartsMaterialSourceDataSet](MIAPartsMaterialSourceDataSet.md) | property | `FemaleFaceDatas` |
| [UMIAPartsMaterialSourceDataSet](MIAPartsMaterialSourceDataSet.md) | property | `FemaleSkinDatas` |
| [UMIAPartsMaterialSourceDataSet](MIAPartsMaterialSourceDataSet.md) | property | `FemaleSkinForRoomwearDatas` |
| [UMIAPartsMaterialSourceDataSet](MIAPartsMaterialSourceDataSet.md) | property | `HairDatas` |
| [UMIAPartsMaterialSourceDataSet](MIAPartsMaterialSourceDataSet.md) | property | `InnerDatas` |
| [UMIAPartsMaterialSourceDataSet](MIAPartsMaterialSourceDataSet.md) | property | `MaleFaceDatas` |
| [UMIAPartsMaterialSourceDataSet](MIAPartsMaterialSourceDataSet.md) | property | `MaleSkinDatas` |
| [UMIAPartsMaterialSourceDataSet](MIAPartsMaterialSourceDataSet.md) | property | `MaleSkinForRoomwearDatas` |
