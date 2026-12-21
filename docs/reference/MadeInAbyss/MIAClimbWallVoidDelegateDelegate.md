# FMIAClimbWallVoidDelegate

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Delegate · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html">Browse the interactive class reference</a>

## Declaration

```cpp
UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE(FMIAClimbWallVoidDelegate);
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAClimbWallComponent](MIAClimbWallComponent.md) | property | `OnBeginFaceWallDelegate` |
| [UMIAClimbWallComponent](MIAClimbWallComponent.md) | property | `OnClimbingEndDelegate` |
| [UMIAClimbWallComponent](MIAClimbWallComponent.md) | property | `OnClimbingStartDelegate` |
| [UMIAClimbWallComponent](MIAClimbWallComponent.md) | property | `OnEndFaceWallDelegate` |
| [UMIAClimbWallComponent](MIAClimbWallComponent.md) | property | `OnEnterLedgeDelegate` |
| [UMIAClimbWallComponent](MIAClimbWallComponent.md) | property | `OnLeftBottomDelegate` |
| [UMIAClimbWallComponent](MIAClimbWallComponent.md) | property | `OnLeftLedgeDelegate` |
| [UMIAClimbWallComponent](MIAClimbWallComponent.md) | property | `OnPlayClimbMantleDownMontageDelegate` |
| [UMIAClimbWallComponent](MIAClimbWallComponent.md) | property | `OnSlippedDelegate` |
| [UMIAClimbWallComponent](MIAClimbWallComponent.md) | property | `OnStartMantleDownDelegate` |
| [UMIAClimbWallComponent](MIAClimbWallComponent.md) | property | `OnStartMantleMoveDelegate` |
| [UMIAClimbWallComponent](MIAClimbWallComponent.md) | property | `OnStartMantleUpDelegate` |
