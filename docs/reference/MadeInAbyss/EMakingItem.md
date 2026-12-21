# EMakingItem

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e making item choices such as mi name, mi voice, mi face.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EMakingItem">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMakingItem : uint8 {
    MI_Name,
    MI_Voice,
    MI_Face,
    MI_EyeColor,
    MI_SkinColor,
    MI_Hair,
    MI_HairColor,
    MI_InnerColor,
    MI_RoomWear,
    MI_RightEyeColor,
    MI_LeftEyeColor,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [ConvMakingItemInfo / Item](MIAStatusFunctionLibrary.md#fn-convmakingiteminfo) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [GetAppearanceValue / Item](MIAStatusFunctionLibrary.md#fn-getappearancevalue) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [SetAppearanceValue / Item](MIAStatusFunctionLibrary.md#fn-setappearancevalue) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Output reference | [ConvMakingItemInfo / Kind](MIAStatusFunctionLibrary.md#fn-convmakingiteminfo) |
