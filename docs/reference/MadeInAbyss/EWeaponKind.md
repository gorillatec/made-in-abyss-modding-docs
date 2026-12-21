# EWeaponKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e weapon kind choices such as wk not, wk pickel, wk bow.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EWeaponKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EWeaponKind : uint8 {
    WK_Not,
    WK_Pickel,
    WK_Bow,
    WK_Gun,
    WK_Throwing,
    WK_Shield,
    WK_Machete,
    WK_FireCannon,
    WK_Num,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIADamageCauser](MIADamageCauser.md) | returns | [GetCauserWeaponKind](MIADamageCauser.md#fn-getcauserweaponkind) |
| [AMIAEnemyBase](MIAEnemyBase.md) | property | `KilledWeapon` |
| [FAttackResult](AttackResult.md) | property | `WeaponKind` |
| [UMIABTD_CheckWeaponType](MIABTD_CheckWeaponType.md) | property | `WeaponType` |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetWeaponSkillEffectValue / WpKind](MIACharacterStatus.md#fn-getweaponskilleffectvalue) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | Input | [ConvertItemKindFromWeaponKind / WpKind](MIADatabaseFunctionLibrary.md#fn-convertitemkindfromweaponkind) |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | returns | [GetItemWeaponKind](MIADatabaseFunctionLibrary.md#fn-getitemweaponkind) |
| [UMIAGameInstance](MIAGameInstance.md) | Input | [SetQuestSubjugation / WeaponKind](MIAGameInstance.md#fn-setquestsubjugation) |
| [UMIASkillFunctionLibrary](MIASkillFunctionLibrary.md) | Input | [ConvertWeaponKind2SkillKind / WpKind](MIASkillFunctionLibrary.md#fn-convertweaponkind2skillkind) |
| [UMIASkillFunctionLibrary](MIASkillFunctionLibrary.md) | Input | [ConvertWeaponKind2SkillSubCate / WpKind](MIASkillFunctionLibrary.md#fn-convertweaponkind2skillsubcate) |
