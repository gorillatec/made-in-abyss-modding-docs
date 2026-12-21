# EMIAKaginematsuArrowType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines emia kaginematsu arrow type choices such as rope top, rope bottom, hook point.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EMIAKaginematsuArrowType">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMIAKaginematsuArrowType : uint8 {
    RopeTop,
    RopeBottom,
    HookPoint,
    ApproachTop,
    HakenSet,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_RegRopeActionBase](MIAGA_Player_RegRopeActionBase.md) | property | `ApproachLocArrowType` |
| [UMIAGA_Player_RopeClimbActionBase](MIAGA_Player_RopeClimbActionBase.md) | property | `ApproachLocArrowType` |
| [UMIAGA_Player_RopeClimbBase](MIAGA_Player_RopeClimbBase.md) | Input | [BP_CheckLineTrace / arrowType](MIAGA_Player_RopeClimbBase.md#fn-bp_checklinetrace) |
| [UMIAGA_RegRope_ActionBase](MIAGA_RegRope_ActionBase.md) | property | `ApproachLocArrowType` |
| [UMIAKaginematsuInterface](MIAKaginematsuInterface.md) | Input | [GetArrow / Type](MIAKaginematsuInterface.md#fn-getarrow) |
