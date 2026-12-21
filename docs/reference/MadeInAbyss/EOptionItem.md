# EOptionItem

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for eoption item.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EOptionItem">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EOptionItem : uint8 {
    OI_GammaValue,
    OI_DisplayLanguage,
    OI_VoiceLanguage,
    OI_ConfirmEventSkip,
    OI_MessageSpeed,
    OI_CameraYAxisInverted,
    OI_CameraXAxisInverted,
    OI_CameraYAxisSensitivity,
    OI_CameraXAxisSensitivity,
    OI_Vibration,
    OI_MasterVolume,
    OI_BgmVolume,
    OI_VoiceVolume,
    OI_SeVolume,
    OI_EnvironmentVolume,
    OI_ScreenMode,
    OI_Resolution,
    OI_VerticalSync,
    OI_ViewDistanceQuality,
    OI_AntiAliasingQuality,
    OI_PostProcessingQuality,
    OI_ShadowQuality,
    OI_TextureQuality,
    OI_VisualEffectQuality,
    OI_FoliageQuality,
    OI_MouseSensitivity,
    OI_HelpGuide,
    OI_ShadingQuality,
    OI_KC_Move_Up,
    OI_KC_Move_Down,
    OI_KC_Move_Left,
    OI_KC_Move_Right,
    OI_KC_LookUp_Up,
    OI_KC_LookUp_Down,
    OI_KC_Turn_Left,
    OI_KC_Turn_Right,
    OI_KC_Menu,
    OI_KC_SystemMenu,
    OI_KC_Collect,
    OI_KC_Squat,
    OI_KC_Jump,
    OI_KC_Dash_Avoidance,
    OI_KC_ItemMenu,
    OI_KC_UseOtherItem,
    OI_KC_UseAttackItem,
    OI_KC_Hold,
    OI_KC_ChangeBulletUp,
    OI_KC_ChangeBulletDown,
    OI_KC_StoneLantern,
    OI_KC_PutAway,
    OI_MiniMapFixed,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [CanChangeKeyConfig / Item](MIAOptionControl.md#fn-canchangekeyconfig) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [ChangeKeyConfig / Item](MIAOptionControl.md#fn-changekeyconfig) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [CheckKeyConfigValue / Item](MIAOptionControl.md#fn-checkkeyconfigvalue) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [CheckOptionValue / Item](MIAOptionControl.md#fn-checkoptionvalue) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [DecideOptionValue / Item](MIAOptionControl.md#fn-decideoptionvalue) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [GetKeyConfigPlateInfo / Item](MIAOptionControl.md#fn-getkeyconfigplateinfo) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [GetOptionValue / Item](MIAOptionControl.md#fn-getoptionvalue) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [GetPlateInfoFromItem / Item](MIAOptionControl.md#fn-getplateinfofromitem) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [GetPlateKindFromItem / Item](MIAOptionControl.md#fn-getplatekindfromitem) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [SetOptionValue / Item](MIAOptionControl.md#fn-setoptionvalue) |
| [UMIAOptionControl](MIAOptionControl.md) | Input | [UpdateOptionValue / Item](MIAOptionControl.md#fn-updateoptionvalue) |
| [UMIAOptionControl](MIAOptionControl.md) | returns | [GetOptionCategoryItems](MIAOptionControl.md#fn-getoptioncategoryitems) |
| [UMIAOptionControl](MIAOptionControl.md) | returns | [GetOptionItem](MIAOptionControl.md#fn-getoptionitem) |
