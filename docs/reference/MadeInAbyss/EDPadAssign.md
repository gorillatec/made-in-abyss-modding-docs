# EDPadAssign

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines ed pad assign choices such as none, pad lu, pad ld.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EDPadAssign">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EDPadAssign : uint8 {
    None,
    PAD_LU,
    PAD_LD,
    PAD_LL,
    PAD_LR,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASkillIconWidget](MIASkillIconWidget.md) | Input | [CursorControl / Assign](MIASkillIconWidget.md#fn-cursorcontrol) |
| [UPauseUserWidget](PauseUserWidget.md) | Input | [GetDPadRepeateCount / Assign](PauseUserWidget.md#fn-getdpadrepeatecount) |
| [UPauseUserWidget](PauseUserWidget.md) | Input | [IsDPadEnabled / Assign](PauseUserWidget.md#fn-isdpadenabled) |
| [UPauseUserWidget](PauseUserWidget.md) | Input | [IsDPadRepeated / Assign](PauseUserWidget.md#fn-isdpadrepeated) |
| [UUIUtilities](UIUtilities.md) | Output reference | [SelectDPadAssign / DPadAssign](UIUtilities.md#fn-selectdpadassign) |
| [UUIUtilities](UIUtilities.md) | Output reference | [SelectDPadAssignWithLStickFlag / DPadAssign](UIUtilities.md#fn-selectdpadassignwithlstickflag) |
| [UUIUtilities](UIUtilities.md) | Output reference | [SelectDPadAssignWithMask / DPadAssign](UIUtilities.md#fn-selectdpadassignwithmask) |
