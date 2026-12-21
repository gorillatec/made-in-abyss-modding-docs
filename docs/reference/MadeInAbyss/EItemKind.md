# EItemKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for eitem kind.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EItemKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EItemKind : uint8 {
    IK_Not,
    IK_Item,
    IK_Relic,
    IK_Food,
    IK_RuckSack,
    IK_Bullet,
    IK_Arrow,
    IK_Seasoning,
    IK_Hat,
    IK_Gloves,
    IK_Tops,
    IK_Bottom,
    IK_Shoes,
    IK_Pickel,
    IK_Bow,
    IK_Gun,
    IK_Throwing,
    IK_Shield,
    IK_Machete,
    IK_FireCannon,
    IK_Accessory,
    IK_Material,
    IK_Important,
    IK_FishingRod,
    IK_FishingBait,
    IK_Haken,
    IK_Cuisine,
    IK_Medicine,
    IK_Tent,
    IK_Trap,
    IK_Entertain,
    IK_Rope,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAGimmickBase](MIAGimmickBase.md) | Input | [HasRequiredItem / RequiredKind](MIAGimmickBase.md#fn-hasrequireditem) |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [ExpandHasItemKind / itemKind](MIAPlayerBase.md#fn-expandhasitemkind) |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [GetItemListOfKind / InKind](MIAPlayerBase.md#fn-getitemlistofkind) |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [HasItemKind / itemKind](MIAPlayerBase.md#fn-hasitemkind) |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [OnSetSettingIndex / itemKind](MIAPlayerBase.md#fn-onsetsettingindex) |
| [FMIAItemInfomation](MIAItemInfomation.md) | property | `Kind` |
| [FMIAItemInfomation](MIAItemInfomation.md) | property | `Kind2` |
| [FMIAWeaponGuideInfo](MIAWeaponGuideInfo.md) | property | `itemKind` |
| [UMIABagInterface](MIABagInterface.md) | Input | [GetItemIdList / InKind](MIABagInterface.md#fn-getitemidlist) |
| [UMIABagInterface](MIABagInterface.md) | Input | [GetItemListOfKind / InKind](MIABagInterface.md#fn-getitemlistofkind) |
| [UMIABagInterface](MIABagInterface.md) | Input | [IsExpandHaveItemKind / InKind](MIABagInterface.md#fn-isexpandhaveitemkind) |
| [UMIABagInterface](MIABagInterface.md) | Input | [IsHaveItemKind / InKind](MIABagInterface.md#fn-ishaveitemkind) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [CanUseRingItemByKind / itemKind](MIACharacterStatus.md#fn-canuseringitembykind) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [ChangeSelectItemByKind / InKind](MIACharacterStatus.md#fn-changeselectitembykind) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetItemIdByKind / InKind](MIACharacterStatus.md#fn-getitemidbykind) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetSettingIndex / itemKind](MIACharacterStatus.md#fn-getsettingindex) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [SetSettingIndex / itemKind](MIACharacterStatus.md#fn-setsettingindex) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [UseItemByKind / InKind](MIACharacterStatus.md#fn-useitembykind) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [ConvertItemKindFromWeaponKind](MIADatabaseFunctionLibrary.md#fn-convertitemkindfromweaponkind) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetDetailIconItemKind](MIADatabaseFunctionLibrary.md#fn-getdetailiconitemkind) |
| [UMIAEventWidget](MIAEventWidget.md) | Input | [SelectPresent / itemKind](MIAEventWidget.md#fn-selectpresent) |
| [UMIAGameInstance](MIAGameInstance.md) | Input | [ExpandHasItemKind / InKind](MIAGameInstance.md#fn-expandhasitemkind) |
| [UMIAGameInstance](MIAGameInstance.md) | Input | [HasItemKind / InKind](MIAGameInstance.md#fn-hasitemkind) |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | Output reference | [ItemRingListShowControl / itemKind](MIAMenuFunctionLibrary.md#fn-itemringlistshowcontrol) |
| [UMIAPresentControl](MIAPresentControl.md) | Input | [GetItems / InKind](MIAPresentControl.md#fn-getitems) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [ExpandPlayerHasItemKind / InKind](MIAStatusFunctionLibrary.md#fn-expandplayerhasitemkind) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [PlayerHasItemKind / InKind](MIAStatusFunctionLibrary.md#fn-playerhasitemkind) |
