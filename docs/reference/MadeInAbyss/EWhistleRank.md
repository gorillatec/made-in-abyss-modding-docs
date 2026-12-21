# EWhistleRank

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e whistle rank choices such as wr none, wr bell, wr red.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EWhistleRank">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EWhistleRank : uint8 {
    WR_None,
    WR_Bell,
    WR_Red,
    WR_Blue,
    WR_Moon,
    WR_Black,
    WR_White,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [InitGenericChara / InWhistleRank](MIACaptureCharacter.md#fn-initgenericchara) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [InitHelloPlayer / InWhistleRank](MIACaptureCharacter.md#fn-inithelloplayer) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [InitNamedChara / InWhistleRank](MIACaptureCharacter.md#fn-initnamedchara) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [LoadCharacter / InWhistleRank](MIACaptureCharacter.md#fn-loadcharacter) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [RequestGenericChara / InWhistleRank](MIACaptureCharacter.md#fn-requestgenericchara) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [RequestHelloPlayer / InWhistleRank](MIACaptureCharacter.md#fn-requesthelloplayer) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [RequestNamedChara / InWhistleRank](MIACaptureCharacter.md#fn-requestnamedchara) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [SetGeneratedInfo / InWhistleRank](MIACaptureCharacter.md#fn-setgeneratedinfo) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | Input | [SetRequestInfo / InWhistleRank](MIACaptureCharacter.md#fn-setrequestinfo) |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | property | `GeneratedWhistleRank` |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | property | `ReqWhistleRank` |
| [FMIACharacterAttribute](MIACharacterAttribute.md) | property | `Whistle` |
| [FMIACharacterInfomation](MIACharacterInfomation.md) | property | `Whistle` |
| [FMIAHoldingItemWhistleInfo](MIAHoldingItemWhistleInfo.md) | property | `Rank` |
| [FMIAQuestInfo](MIAQuestInfo.md) | property | `Whistle` |
| [FMIASkillInfomation](MIASkillInfomation.md) | property | `NeedWhistle` |
| [FMIASupporterInfo](MIASupporterInfo.md) | property | `Whistle` |
| [UMIAAsyncLoadModularCharacter](MIAAsyncLoadModularCharacter.md) | Input | [AsyncChangePartsMesh / whistleRank](MIAAsyncLoadModularCharacter.md#fn-asyncchangepartsmesh) |
| [UMIAAsyncLoadModularCharacter](MIAAsyncLoadModularCharacter.md) | Input | [AsyncChangeWhistle / whistleRank](MIAAsyncLoadModularCharacter.md#fn-asyncchangewhistle) |
| [UMIACaptureCharaWidget](MIACaptureCharaWidget.md) | Input | [SetGenericCharaCapture / InWhistleRank](MIACaptureCharaWidget.md#fn-setgenericcharacapture) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | Input | [GetDisplayItemList / Whistle](MIADatabaseFunctionLibrary.md#fn-getdisplayitemlist) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | Input | [GetEquipAccessoryMax / Whistle](MIADatabaseFunctionLibrary.md#fn-getequipaccessorymax) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | Input | [IsExplorationUnionWhistle / Whistle](MIADatabaseFunctionLibrary.md#fn-isexplorationunionwhistle) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | Input | [IsShopDisplayWhistle / Whistle](MIADatabaseFunctionLibrary.md#fn-isshopdisplaywhistle) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [SetCaveUnionWhistle / Whistle](MIAFlagManagerSubsystem.md#fn-setcaveunionwhistle) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [SetShopDisplayWhistle / Whistle](MIAFlagManagerSubsystem.md#fn-setshopdisplaywhistle) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | returns | [GetShopDisplayWhistle](MIAFlagManagerSubsystem.md#fn-getshopdisplaywhistle) |
| [UMIAHoldingItemWhistleInfoSet](MIAHoldingItemWhistleInfoSet.md) | property | `Infos` |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | Output reference | [GetSupporterInfomation / Whistle](MIAMenuFunctionLibrary.md#fn-getsupporterinfomation) |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | Input | [BP_SyncChangePartsMesh / whistleRank](MIAModularCharacterComponent.md#fn-bp_syncchangepartsmesh) |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | Input | [BP_SyncChangeWhistle / whistleRank](MIAModularCharacterComponent.md#fn-bp_syncchangewhistle) |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | property | `DefaultWhistleRank` |
| [UMIAQuestControl](MIAQuestControl.md) | Output reference | [GetExplorerInfo / Whistle](MIAQuestControl.md#fn-getexplorerinfo) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Output reference | [GetPlayerExplorerInfo / Whistle](MIAStatusFunctionLibrary.md#fn-getplayerexplorerinfo) |
