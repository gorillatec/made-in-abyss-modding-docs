# ESkillKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e skill kind choices such as sk none, sk cooking, sk rucksack.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ESkillKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class ESkillKind : uint8 {
    SK_None,
    SK_Cooking = 10,
    SK_Rucksack,
    SK_Mining,
    SK_Healing,
    SK_Information,
    SK_Pickel,
    SK_Machete,
    SK_Bow,
    SK_Gun,
    SK_Battle,
    SK_Climbing,
    SK_Rope,
    SK_Walking,
    SK_Fishing,
    SK_Craft,
    SK_ArrowArtisan = 30,
    SK_BulletArtisan,
    SK_Ecological,
    SK_GreatSkill,
    SK_Secrecy,
    SK_BadFood,
    SK_LoneWolf,
    SK_Observing,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [BP_OnChangedSkillLevel / Kind](MIAPlayerBase.md#fn-bp_onchangedskilllevel) |
| [FMIASupporterSkillInfo](MIASupporterSkillInfo.md) | property | `Kind` |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetSkillEffectValue / Kind](MIACharacterStatus.md#fn-getskilleffectvalue) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetSkillRank / Kind](MIACharacterStatus.md#fn-getskillrank) |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | returns | [ConvSkillKindFromCharacteristicIconId](MIAMenuFunctionLibrary.md#fn-convskillkindfromcharacteristiciconid) |
| [UMIAPlayerInterface](MIAPlayerInterface.md) | Input | [GetSkillEffectValue / Kind](MIAPlayerInterface.md#fn-getskilleffectvalue) |
| [UMIAPlayerInterface](MIAPlayerInterface.md) | Input | [GetSkillRank / Kind](MIAPlayerInterface.md#fn-getskillrank) |
| [UMIASkillFunctionLibrary](MIASkillFunctionLibrary.md) | Input | [GetSkillKindIconId / Kind](MIASkillFunctionLibrary.md#fn-getskillkindiconid) |
| [UMIASkillFunctionLibrary](MIASkillFunctionLibrary.md) | returns | [ConvertWeaponKind2SkillKind](MIASkillFunctionLibrary.md#fn-convertweaponkind2skillkind) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [GetPlayerSkillRank / Kind](MIAStatusFunctionLibrary.md#fn-getplayerskillrank) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [SetPlayerSkillRank / Kind](MIAStatusFunctionLibrary.md#fn-setplayerskillrank) |
