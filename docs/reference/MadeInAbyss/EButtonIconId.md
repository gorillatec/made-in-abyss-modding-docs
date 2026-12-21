# EButtonIconId

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e button icon identifier choices such as rd, rr, ru.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EButtonIconId">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EButtonIconId : uint8 {
    RD,
    RR,
    RU,
    RL,
    Start,
    Select,
    L1,
    R1,
    L2,
    R2,
    Key,
    LU,
    LD,
    LL,
    LR,
    LUD,
    LLR,
    Plus,
    AnalogL,
    AnalogR,
    AnalogLUD,
    AnalogRUD,
    AnalogLLR,
    AnalogRLR,
    L3,
    R3,
    OK,
    Cancel,
    KeyBoard00,
    KeyBoard01,
    KeyBoard02,
    KeyBoard03,
    KeyBoard04,
    KeyBoard05,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | Input | [ShowCaution / IconId](MIAAICharacterBase.md#fn-showcaution) |
| [UButtonIconWidget](ButtonIconWidget.md) | Input | [ConvertCommonButtonId / ButtonId](ButtonIconWidget.md#fn-convertcommonbuttonid) |
| [UButtonIconWidget](ButtonIconWidget.md) | Input | [ConvertSpriteIdFromButtonId / ButtonId](ButtonIconWidget.md#fn-convertspriteidfrombuttonid) |
| [UButtonIconWidget](ButtonIconWidget.md) | Input | [GetButtonIconWidth / IconId](ButtonIconWidget.md#fn-getbuttoniconwidth) |
| [UButtonIconWidget](ButtonIconWidget.md) | Input | [SetPadButtonIcon / IconId](ButtonIconWidget.md#fn-setpadbuttonicon) |
| [UButtonIconWidget](ButtonIconWidget.md) | Input | [SetPadButtonIconWithConvFlag / IconId](ButtonIconWidget.md#fn-setpadbuttoniconwithconvflag) |
| [UButtonIconWidget](ButtonIconWidget.md) | property | `ButtonIconId` |
| [UHelpBaseWidget](HelpBaseWidget.md) | Input | [AddHelpButton / ButtonIconId](HelpBaseWidget.md#fn-addhelpbutton) |
| [UMIAUIFunctionLibrary](MIAUIFunctionLibrary.md) | Input | [GetKeyConfigIconId / Button](MIAUIFunctionLibrary.md#fn-getkeyconfigiconid) |
