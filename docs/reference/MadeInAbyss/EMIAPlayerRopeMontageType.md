# EMIAPlayerRopeMontageType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for emiaplayer rope montage type.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EMIAPlayerRopeMontageType">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMIAPlayerRopeMontageType : uint8 {
    StartTop,
    StartBottom,
    AirStartBottom,
    EndTop,
    EndBottom,
    AirEndBottom,
    SetRope,
    RemoveRopeTop,
    RemoveRopeBottom,
    JumpFastDownWall,
    JumpFastDownAir,
    JumpHop,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [GetRopeMontage / Type](MIAPlayerBase.md#fn-getropemontage) |
| [UMIAGA_Player_RopeClimbActionBase](MIAGA_Player_RopeClimbActionBase.md) | property | `RopeMontageType` |
