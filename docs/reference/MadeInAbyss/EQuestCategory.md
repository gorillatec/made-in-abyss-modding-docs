# EQuestCategory

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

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
