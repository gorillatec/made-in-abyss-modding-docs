# FWidgetKeyState

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups widget key state fields into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.WidgetKeyState">Open this type in the interactive class reference</a>

```cpp
struct MADEINABYSS_API FWidgetKeyState
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAUIFunctionLibrary](MIAUIFunctionLibrary.md) | Input | [GetKeyStateDownTime / KeyStates](MIAUIFunctionLibrary.md#fn-getkeystatedowntime) |
| [UMIAUIFunctionLibrary](MIAUIFunctionLibrary.md) | Input | [IsKeyStateEnabled / KeyStates](MIAUIFunctionLibrary.md#fn-iskeystateenabled) |
| [UMIAUIFunctionLibrary](MIAUIFunctionLibrary.md) | Input | [IsKeyStateRepeated / KeyStates](MIAUIFunctionLibrary.md#fn-iskeystaterepeated) |
| [UPauseUserWidget](PauseUserWidget.md) | returns | [GetKeyStates](PauseUserWidget.md#fn-getkeystates) |
| [UUIUtilities](UIUtilities.md) | Input | [PressedButtonAssign / KeyStates](UIUtilities.md#fn-pressedbuttonassign) |
