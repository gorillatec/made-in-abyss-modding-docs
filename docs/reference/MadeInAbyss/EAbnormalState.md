# EAbnormalState

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for eabnormal state.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EAbnormalState">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EAbnormalState : uint8 {
    AS_BluePoison,
    AS_RedPoison,
    AS_TamaPoison,
    AS_Numbness,
    AS_ArmInjury,
    AS_LegInjury,
    Num,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [BP_OnDetrimentalEffectAdd / State](MIAPlayerBase.md#fn-bp_ondetrimentaleffectadd) |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [BP_OnDetrimentalEffectRemove / State](MIAPlayerBase.md#fn-bp_ondetrimentaleffectremove) |
| [UMIAAbnormalState](MIAAbnormalState.md) | Input | [IsAbnormalState / State](MIAAbnormalState.md#fn-isabnormalstate) |
| [UMIAAbnormalState](MIAAbnormalState.md) | Input | [RecoveryAbnormalState / State](MIAAbnormalState.md#fn-recoveryabnormalstate) |
| [UMIAAbnormalState](MIAAbnormalState.md) | Input | [SetAbnormalState / State](MIAAbnormalState.md#fn-setabnormalstate) |
