# EShortcutKey

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e shortcut key choices such as sck up, sck left, sck down.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EShortcutKey">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EShortcutKey : uint8 {
    SCK_Up,
    SCK_Left,
    SCK_Down,
    SCK_Right,
    Num,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [BP_OnPressedShortcutKey / Key](MIAPlayerBase.md#fn-bp_onpressedshortcutkey) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [ActivateShortcut / Key](MIACharacterStatus.md#fn-activateshortcut) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [CanUseShortcut / Key](MIACharacterStatus.md#fn-canuseshortcut) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetShortcutId / Key](MIACharacterStatus.md#fn-getshortcutid) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetShortcutInfo / Key](MIACharacterStatus.md#fn-getshortcutinfo) |
