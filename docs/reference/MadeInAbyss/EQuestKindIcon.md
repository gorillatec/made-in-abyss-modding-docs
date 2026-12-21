# EQuestKindIcon

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e quest kind icon choices such as qki main, qki guild, qki chara.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EQuestKindIcon">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EQuestKindIcon : uint8 {
    QKI_Main,
    QKI_Guild,
    QKI_Chara,
    QKI_Hide,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAQuestInfo](MIAQuestInfo.md) | property | `KindIcon` |
| [UMIAQuestControl](MIAQuestControl.md) | Output reference | [GetQuestListInfo / IcKind](MIAQuestControl.md#fn-getquestlistinfo) |
