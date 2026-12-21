# EPBCategory

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines epb category choices such as pbc enemy, pbc character, pbc relics.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EPBCategory">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EPBCategory : uint8 {
    PBC_Enemy,
    PBC_Character,
    PBC_Relics,
    PBC_Item,
    Num,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | Input | [GetPictureBookList / Category](MIADatabaseFunctionLibrary.md#fn-getpicturebooklist) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [IsNewedPBCategory / Category](MIAFlagManagerSubsystem.md#fn-isnewedpbcategory) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [IsNewedPictureBook / Category](MIAFlagManagerSubsystem.md#fn-isnewedpicturebook) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [IsReleasedPictureBook / Category](MIAFlagManagerSubsystem.md#fn-isreleasedpicturebook) |
| [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) | Input | [NewPictureBookFlagOff / Category](MIAFlagManagerSubsystem.md#fn-newpicturebookflagoff) |
