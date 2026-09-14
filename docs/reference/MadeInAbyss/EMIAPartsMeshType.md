# EMIAPartsMeshType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMIAPartsMeshType : uint8 {
    Unknown,
    Body,
    Face,
    Hair,
    Hat,
    Tops,
    Bottoms,
    Glove,
    Boots,
    Backpack,
    Whistle,
    Misc,
    Misc2,
    Misc3,
    Misc4,
    TypeMax,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | Input | [ChangePartsMesh / Type](MIAModularCharacterComponent.md#fn-changepartsmesh) |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | Input | [GetMeshComponent / Type](MIAModularCharacterComponent.md#fn-getmeshcomponent) |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | Input | [GetMeshComponents / Type](MIAModularCharacterComponent.md#fn-getmeshcomponents) |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | Input | [GetPartsId / Type](MIAModularCharacterComponent.md#fn-getpartsid) |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | returns | [CostumePartToPartsMeshType](MIAModularCharacterComponent.md#fn-costumeparttopartsmeshtype) |
| [UMIAPartsMeshManager](MIAPartsMeshManager.md) | property | `PartsType` |
