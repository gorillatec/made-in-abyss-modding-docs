# EAccEffectKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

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
