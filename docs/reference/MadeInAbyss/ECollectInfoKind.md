# ECollectInfoKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e collect information kind choices such as cik floor, cik habitat, cik name.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ECollectInfoKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class ECollectInfoKind : uint8 {
    CIK_Floor,
    CIK_Habitat,
    CIK_Name,
    CIK_Feature,
    Num,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [IsReleasedCollectMonsterKind / Kind](MIAFlagManagerSubsystem.md#fn-isreleasedcollectmonsterkind) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [ReleaseCollectMonsterInfo / Kind](MIAFlagManagerSubsystem.md#fn-releasecollectmonsterinfo) |
