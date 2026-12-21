# EButtonAssign

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e button assign choices such as none, pad ok, pad cancel.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EButtonAssign">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EButtonAssign : uint8 {
    None,
    PAD_OK,
    PAD_CANCEL,
    PAD_RL,
    PAD_RU,
    PAD_L1,
    PAD_R1,
    PAD_L2,
    PAD_R2,
    PAD_L3,
    PAD_R3,
    PAD_SELECT,
    PAD_START,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FWidgetRegisterKey](WidgetRegisterKey.md) | property | `Assign` |
| [UPauseUserWidget](PauseUserWidget.md) | Input | [GetButtonRepeateCount / Assign](PauseUserWidget.md#fn-getbuttonrepeatecount) |
| [UPauseUserWidget](PauseUserWidget.md) | Input | [IsButtonEnabled / Assign](PauseUserWidget.md#fn-isbuttonenabled) |
| [UPauseUserWidget](PauseUserWidget.md) | Input | [IsButtonRepeated / Assign](PauseUserWidget.md#fn-isbuttonrepeated) |
| [UPauseUserWidget](PauseUserWidget.md) | Input | [IsRegisterKeyButtonEnabled / Assign](PauseUserWidget.md#fn-isregisterkeybuttonenabled) |
| [UPauseUserWidget](PauseUserWidget.md) | Input | [IsRegisterKeyButtonRepeated / Assign](PauseUserWidget.md#fn-isregisterkeybuttonrepeated) |
| [UPauseUserWidget](PauseUserWidget.md) | Input | [OnEndedLongPresse / Assign](PauseUserWidget.md#fn-onendedlongpresse) |
| [UPauseUserWidget](PauseUserWidget.md) | Input | [RegisterLongPresseButton / Assign](PauseUserWidget.md#fn-registerlongpressebutton) |
| [UPauseUserWidget](PauseUserWidget.md) | Output reference | [WidgetPressedButtonAssign / ButtonAssign](PauseUserWidget.md#fn-widgetpressedbuttonassign) |
| [UPauseUserWidget](PauseUserWidget.md) | Output reference | [WidgetSelectButtonAssignWithMask / ButtonAssign](PauseUserWidget.md#fn-widgetselectbuttonassignwithmask) |
| [UUIUtilities](UIUtilities.md) | Output reference | [PressedButtonAssign / ButtonAssign](UIUtilities.md#fn-pressedbuttonassign) |
| [UUIUtilities](UIUtilities.md) | Output reference | [SelectButtonAssign / ButtonAssign](UIUtilities.md#fn-selectbuttonassign) |
| [UUIUtilities](UIUtilities.md) | Output reference | [SelectButtonAssignWithMask / ButtonAssign](UIUtilities.md#fn-selectbuttonassignwithmask) |
