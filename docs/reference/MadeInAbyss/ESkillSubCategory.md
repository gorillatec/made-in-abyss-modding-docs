# ESkillSubCategory

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e skill sub category choices such as ssc none, ssc cooking, ssc item.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ESkillSubCategory">Open this type in the interactive class reference</a>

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
