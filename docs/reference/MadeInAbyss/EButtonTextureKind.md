# EButtonTextureKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e button texture kind choices such as btk ps4, btk switch, btk pc.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EButtonTextureKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EButtonTextureKind : uint8 {
    BTK_PS4,
    BTK_Switch,
    BTK_PC,
    BTK_Keyboard,
    BTK_Unset,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UButtonIconWidget](ButtonIconWidget.md) | Input | [SetTextureKind / InKind](ButtonIconWidget.md#fn-settexturekind) |
| [UButtonIconWidget](ButtonIconWidget.md) | property | `TextureKind` |
| [UHelpBaseWidget](HelpBaseWidget.md) | Input | [SetTextureKind / InKind](HelpBaseWidget.md#fn-settexturekind) |
| [UHelpBaseWidget](HelpBaseWidget.md) | property | `TextureKind` |
| [UMIAUIFunctionLibrary](MIAUIFunctionLibrary.md) | returns | [GetButtonTextureKind](MIAUIFunctionLibrary.md#fn-getbuttontexturekind) |
| [UMIAUIFunctionLibrary](MIAUIFunctionLibrary.md) | returns | [GetButtonTextureKindFromGuide](MIAUIFunctionLibrary.md#fn-getbuttontexturekindfromguide) |
