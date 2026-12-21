# FMIASeekerVoidDelegate

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Delegate · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html">Browse the interactive class reference</a>

## Declaration

```cpp
UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE(FMIASeekerVoidDelegate);
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnActionAimEnd_EndDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnActionAimEnd_StartDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnActionAimStart_EndDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnActionAimStart_StartDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnAilmentChangeStateDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnAttackedDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnComboEndDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnComboMotionPlayEndDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnComboMotionPlayStartDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnPostBeginPlayDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnStateAiming_EndDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnStateAiming_StartDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnStateClimbing_EndDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnStateClimbing_StartDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnStateLockOnEndDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnStateLockOnStartDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnStateThrowing_EndDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnStateThrowing_StartDelegate` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `OnUpdatedMaxWalkSpeedDelegate` |
