# FMIAPlayerVoidDelegate

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Delegate · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE(FMIAPlayerVoidDelegate);
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `OnAbyssCursedDelegate` |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `OnApplyLoadData` |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `OnClosedDebugMenuDelegate` |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `OnClosedOptionMenuDelegate` |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `OnClosedRingMenuDelegate` |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `OnCompletedGeneratePartsMeshDelegate` |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `OnOpenedRingMenuDelegate` |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `OnStaminaPenaltyBeginDelegate` |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `OnStaminaPenaltyEndDelegate` |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `OnWeaponBrokenDelegate` |
