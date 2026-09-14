# EDPadAssign

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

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
