# ESkillPlateState

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e skill plate state choices such as sps unlearnded, sps learnable, sps mastery.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ESkillPlateState">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class ESkillPlateState : uint8 {
    SPS_Unlearnded,
    SPS_Learnable,
    SPS_Mastery,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASkillControl](MIASkillControl.md) | Output reference | [GetSkillState / State](MIASkillControl.md#fn-getskillstate) |
| [UMIASkillIconWidget](MIASkillIconWidget.md) | Input | [SetPlateState / State](MIASkillIconWidget.md#fn-setplatestate) |
| [UMIASkillPanelWidget](MIASkillPanelWidget.md) | Input | [SetSkillState / State](MIASkillPanelWidget.md#fn-setskillstate) |
