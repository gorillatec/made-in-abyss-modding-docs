# ESkillSubCategory

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class ESkillSubCategory : uint8 {
    SSC_None,
    SSC_Cooking,
    SSC_Item,
    SSC_Bow,
    SSC_Gun,
    SSC_Box,
    SSC_Climbing,
    SSC_Rope,
    SSC_Transport,
    SSC_Move,
    SSC_Robust,
    SSC_Collecting,
    SSC_Pickel,
    SSC_Machete,
    SSC_Avoidance,
    SSC_Arrow,
    SSC_Bullet,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASkillInfomation](MIASkillInfomation.md) | property | `SubCategory` |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetSkillNewEffectValue / SubCate](MIACharacterStatus.md#fn-getskillneweffectvalue) |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | Input | [GetSkillIconId / SubCate](MIAMenuFunctionLibrary.md#fn-getskilliconid) |
| [UMIAPlayerInterface](MIAPlayerInterface.md) | Input | [GetSkillNewEffectValue / SubCate](MIAPlayerInterface.md#fn-getskillneweffectvalue) |
| [UMIASkillFunctionLibrary](MIASkillFunctionLibrary.md) | returns | [ConvertWeaponKind2SkillSubCate](MIASkillFunctionLibrary.md#fn-convertweaponkind2skillsubcate) |
| [UMIASkillPanelWidget](MIASkillPanelWidget.md) | property | `SkillTrees` |
| [UMIASkillTreeWidget](MIASkillTreeWidget.md) | property | `SubCategory` |
