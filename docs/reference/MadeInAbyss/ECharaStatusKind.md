# ECharaStatusKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e chara status kind choices such as csk satiety, csk stamina, csk life.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ECharaStatusKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class ECharaStatusKind : uint8 {
    CSK_Satiety,
    CSK_Stamina,
    CSK_Life,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [ULibDebug](LibDebug.md) | Input | [GetPlayerSubGauge / InKind](LibDebug.md#fn-getplayersubgauge) |
| [ULibDebug](LibDebug.md) | Input | [SetPlayerSubGauge / InKind](LibDebug.md#fn-setplayersubgauge) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [DecSubGauge / InKind](MIACharacterStatus.md#fn-decsubgauge) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetRecoveryInfo / Kind](MIACharacterStatus.md#fn-getrecoveryinfo) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetStatusInfo / Kind](MIACharacterStatus.md#fn-getstatusinfo) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetSubGaugeRate / InKind](MIACharacterStatus.md#fn-getsubgaugerate) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [GetSubGaugeValue / InKind](MIACharacterStatus.md#fn-getsubgaugevalue) |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [RecoverySubGauge / InKind](MIACharacterStatus.md#fn-recoverysubgauge) |
| [UMIACookingControl](MIACookingControl.md) | Input | [GetRecoverySubgaugeInfo / Kind](MIACookingControl.md#fn-getrecoverysubgaugeinfo) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [GetPlayerStatusInfo / Kind](MIAStatusFunctionLibrary.md#fn-getplayerstatusinfo) |
| [UMIAStatusFunctionLibrary](MIAStatusFunctionLibrary.md) | Input | [GetPlayerStatusValue / Kind](MIAStatusFunctionLibrary.md#fn-getplayerstatusvalue) |
