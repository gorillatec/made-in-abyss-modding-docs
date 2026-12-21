# FMIAEquipCostume

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups equip costume fields including accessories, equipment parts into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAEquipCostume">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FMIAEquipCostume
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### EquipmentParts


<!-- auto-summary:fields:EquipmentParts -->

> **Summary.** Collection of equipment parts values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<int32> EquipmentParts;
```

### Accessories


<!-- auto-summary:fields:Accessories -->

> **Summary.** Collection of accessories values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAAccessoryEquipInfo> Accessories;
```

Connected types: [FMIAAccessoryEquipInfo](MIAAccessoryEquipInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [InitGenericChara / InCostume](MIACaptureCharacter.md#fn-initgenericchara) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [LoadCharacter / InCostume](MIACaptureCharacter.md#fn-loadcharacter) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [RequestGenericChara / InCostume](MIACaptureCharacter.md#fn-requestgenericchara) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [SetGeneratedInfo / InCostume](MIACaptureCharacter.md#fn-setgeneratedinfo) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [SetRequestInfo / InCostume](MIACaptureCharacter.md#fn-setrequestinfo) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [SetRuckId / InCostume](MIACaptureCharacter.md#fn-setruckid) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | property | `GeneratedCostume` |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | property | `ReqCostume` |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | returns | [SetRuckId](MIACaptureCharacter.md#fn-setruckid) |
| [FMIACharacterAttribute](MIACharacterAttribute.md) | property | `EquipCostume` |
| [FMIAModularCharaInfo](MIAModularCharaInfo.md) | property | `Costume` |
| [UAccessoryCursor](AccessoryCursor.md) | Input | [Initialize / InCostume](AccessoryCursor.md#fn-initialize) |
| [UCostumeCursor](CostumeCursor.md) | Input | [Initialize / InCostume](CostumeCursor.md#fn-initialize) |
| [UCostumeCursor](CostumeCursor.md) | Input | [Update / InCostume](CostumeCursor.md#fn-update) |
| [UMIAAsyncLoadModularCharacter](MIAAsyncLoadModularCharacter.md) | Input | [AsyncChangePartsMesh / Costume](MIAAsyncLoadModularCharacter.md#fn-asyncchangepartsmesh) |
| [UMIACaptureCharaWidget](MIACaptureCharaWidget.md) | Input | [GetRuckId / InCostume](MIACaptureCharaWidget.md#fn-getruckid) |
| [UMIACaptureCharaWidget](MIACaptureCharaWidget.md) | Input | [SetGenericCharaCapture / InCostume](MIACaptureCharaWidget.md#fn-setgenericcharacapture) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | returns | [GetEquipCostume](MIAMenuItemListInfomation.md#fn-getequipcostume) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | returns | [GetOriginEquipCostume](MIAMenuItemListInfomation.md#fn-getoriginequipcostume) |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | Input | [BP_SyncChangePartsMesh / Costume](MIAModularCharacterComponent.md#fn-bp_syncchangepartsmesh) |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `DefaultCostume` |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [EqualEqual_EquipCostume / A](MIAStatusFunctionLibrary.md#fn-equalequal_equipcostume) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [EqualEqual_EquipCostume / B](MIAStatusFunctionLibrary.md#fn-equalequal_equipcostume) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [NotEqual_EquipCostume / A](MIAStatusFunctionLibrary.md#fn-notequal_equipcostume) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [NotEqual_EquipCostume / B](MIAStatusFunctionLibrary.md#fn-notequal_equipcostume) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | returns | [GetEquipCostumeFromAttribute](MIAStatusFunctionLibrary.md#fn-getequipcostumefromattribute) |
| [UModularCharaSettingFunctionLibrary](ModularCharaSettingFunctionLibrary.md) | Input | [GetEquipCostumeStructString / Costume](ModularCharaSettingFunctionLibrary.md#fn-getequipcostumestructstring) |
