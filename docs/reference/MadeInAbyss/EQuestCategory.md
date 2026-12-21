# EQuestCategory

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e quest category choices such as qc none, qc collection, qc subjugation.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EQuestCategory">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EQuestCategory : uint8 {
    QC_None,
    QC_Collection,
    QC_Subjugation,
    QC_Survey,
    QC_Special,
    QC_Search,
    QC_Delivery,
    QC_HigherWhistle,
    QC_Exploration,
    QC_ToDo,
    QC_Test,
    QC_Combat,
    QC_Survival,
    QC_SubjugationPickel,
    QC_SubjugationMachete,
    QC_SubjugationGun,
    QC_SubjugationBow,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAQuestInfo](MIAQuestInfo.md) | property | `Category` |
