# ESkillEffectKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for eskill effect kind.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ESkillEffectKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class ESkillEffectKind : uint8 {
    SEK_None,
    SEK_Storage_Limit,
    SEK_Lunge_Lifted,
    SEK_Climbing_Eat_Lifted,
    SEK_Climbing_Speed_Up,
    SEK_Climbing_Stamina_DecRate,
    SEK_Rope_Jump_Lifted,
    SEK_Roping_Eat_Lifted,
    SEK_Rope_Move_Speed_UP,
    SEK_Roping_Stamina_DecRate,
    SEK_Load_Weight_Increase_Rate,
    SEK_Dash_Speed_UP,
    SEK_Dash_Stamina_DecRate,
    SEK_Crouching_Speed_UP,
    SEK_Satiety_Loss_SuppRate,
    SEK_BluePoison_Damage_DecRate,
    SEK_RedPoison_Damage_DecRate,
    SEK_TamaPoison_Damage_DecRate,
    SEK_ArmInjury_EffectTime_DecRate,
    SEK_LegInjury_EffectTime_DecRate,
    SEK_Healing_Speed_UP,
    SEK_Harvesting_Additional,
    SEK_Mining_Additional,
    SEK_Dismantling_Additional,
    SEK_Good_At_Fishing,
    SEK_Combo_UP,
    SEK_Reservation_Attack_Lift,
    SEK_Attack_Stamina_DecRate,
    SEK_Attack_Durable_RedRate,
    SEK_Critical_Damage_Up,
    SEK_Holding_Speed_Up,
    SEK_Range_Up,
    SEK_Loading_Speed_Up,
    SEK_Aim_Speed_Up,
    SEK_Evasion_Lifted,
    SEK_Avoidance_Distance_UP,
    SEK_Evasion_Stamina_DecRate,
    SEK_Evasion_Cancel_Pickel,
    SEK_Evasion_Cancel_Machete,
    SEK_Evasion_Cancel_Bow,
    SEK_Evasion_Cancel_Gun,
    SEK_Roping_Attack_Lifted,
    SEK_Numbness_EffectTime_DecRate,
    SEK_SuperLunge_Lifted,
    SEK_Increased_Attack_Power,
    SEK_Critical_Lottery,
    SEK_Critical_Rate,
    SEK_Assault_Distance_UP,
    SEK_Hit_Rate_Up,
    SEK_Mining_Point_Display,
    SEK_Luxury_Relic_Probability_Up,
    SEK_Mining_One_Operation,
    SEK_Display_On_Map,
    SEK_Display_Weather_On_Log,
    SEK_Jump_Distance_UP,
    SEK_Throwing_Distance_Up,
    SEK_Air_Evasion_Lifted,
    SEK_Climbing_Tools_Lifted,
    SEK_Securing_Slippage_Lifted,
    SEK_Climbing_Speed_Up_Of_Lv2,
    SEK_Climbing_Speed_Up_Of_Lv3,
    SEK_Rope_Lateral_Move_Lifted,
    SEK_Roping_Item_Lifted,
    SEK_Rope_Swing_Lifted,
    SEK_FIX_Rope_Lifted,
    SEK_Walking_Speed_Up,
    SEK_Demolition_Rare_Drop_Rate_Up,
    SEK_Reduce_Backpack_Deceleration,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetSkillEffectValue / Effect](MIACharacterStatus.md#fn-getskilleffectvalue) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetSkillNewEffectValue / Effect](MIACharacterStatus.md#fn-getskillneweffectvalue) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetWeaponSkillEffectValue / Effect](MIACharacterStatus.md#fn-getweaponskilleffectvalue) |
| [UMIAPlayerInterface](MIAPlayerInterface.md) | Input | [GetSkillEffectValue / Effect](MIAPlayerInterface.md#fn-getskilleffectvalue) |
| [UMIAPlayerInterface](MIAPlayerInterface.md) | Input | [GetSkillNewEffectValue / Effect](MIAPlayerInterface.md#fn-getskillneweffectvalue) |
| [UMIASkillControl](MIASkillControl.md) | returns | [AcquireSkill](MIASkillControl.md#fn-acquireskill) |
| [UMIASkillFunctionLibrary](MIASkillFunctionLibrary.md) | Input | [ReflectSkillEffect / Effect](MIASkillFunctionLibrary.md#fn-reflectskilleffect) |
