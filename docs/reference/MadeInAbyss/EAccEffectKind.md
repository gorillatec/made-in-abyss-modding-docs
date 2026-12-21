# EAccEffectKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for eacc effect kind.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EAccEffectKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EAccEffectKind : uint8 {
    AEK_None,
    AEK_R_BluePoison,
    AEK_R_RedPoison,
    AEK_R_Numbness,
    AEK_R_TamaPoison,
    AEK_R_ArmInjury,
    AEK_R_LegInjury,
    AEK_S_Stamina,
    AEK_S_Satiety,
    AEK_Critical,
    AEK_Life,
    AEK_Offensive,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAAccessoryEffect](MIAAccessoryEffect.md) | property | `Effect` |
| [FMIAAccessoryEffect](MIAAccessoryEffect.md) | property | `Effect2` |
| [UMIADatabaseFunctionLibrary](MIADatabaseFunctionLibrary.md) | Input | [IsAcceEffectMultiply / Effect](MIADatabaseFunctionLibrary.md#fn-isacceeffectmultiply) |
