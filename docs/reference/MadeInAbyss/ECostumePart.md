# ECostumePart

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e costume part choices such as cpk head, cpk tops, cpk bottoms.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ECostumePart">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class ECostumePart : uint8 {
    CPK_Head,
    CPK_Tops,
    CPK_Bottoms,
    CPK_Hand,
    CPK_Legs,
    CPK_Rucksack,
    Num,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAAccessoryEquipInfo](MIAAccessoryEquipInfo.md) | property | `Part` |
| [UAccessoryCursor](AccessoryCursor.md) | Output reference | [GetFocus / OutPart](AccessoryCursor.md#fn-getfocus) |
| [UCostumeCursor](CostumeCursor.md) | Output reference | [GetFocus / OutPart](CostumeCursor.md#fn-getfocus) |
| [UMIAAsyncLoadModularCharacter](MIAAsyncLoadModularCharacter.md) | Input | [AsyncChangeCostumeById / costumePart](MIAAsyncLoadModularCharacter.md#fn-asyncchangecostumebyid) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetEquipCostumeInfo / Part](MIACharacterStatus.md#fn-getequipcostumeinfo) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetAccessoryId / Part](MIAMenuItemListInfomation.md#fn-getaccessoryid) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetAccessorySlot / Part](MIAMenuItemListInfomation.md#fn-getaccessoryslot) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetEquipCostumeId / Part](MIAMenuItemListInfomation.md#fn-getequipcostumeid) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetEquipCostumeInfo / Part](MIAMenuItemListInfomation.md#fn-getequipcostumeinfo) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [IsItemEquipAccessory / Part](MIAMenuItemListInfomation.md#fn-isitemequipaccessory) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [IsItemEquipCostume / Part](MIAMenuItemListInfomation.md#fn-isitemequipcostume) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [IsRemoveAccessory / Part](MIAMenuItemListInfomation.md#fn-isremoveaccessory) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [RemoveAccessory / Part](MIAMenuItemListInfomation.md#fn-removeaccessory) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | returns | [GetCostumePartFromId](MIAMenuItemListInfomation.md#fn-getcostumepartfromid) |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | Input | [BP_SyncChangeCostumeById / costumePart](MIAModularCharacterComponent.md#fn-bp_syncchangecostumebyid) |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | Input | [CostumePartToPartsMeshType / costumePart](MIAModularCharacterComponent.md#fn-costumeparttopartsmeshtype) |
