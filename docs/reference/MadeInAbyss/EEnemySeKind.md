# EEnemySeKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e enemy se kind choices such as footstep, roar, dead.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EEnemySeKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EEnemySeKind : uint8 {
    FOOTSTEP,
    ROAR,
    DEAD,
    BODY_FALL,
    DAMAGE_BLOW,
    DAMAGE_SHOOTING,
    ACTION,
    ATTACK,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAEnemyBase](MIAEnemyBase.md) | Input | [PlayEnemySe / Kind](MIAEnemyBase.md#fn-playenemyse) |
| [UMIAANS_LoopEnemySe](MIAANS_LoopEnemySe.md) | property | `Kind` |
| [UMIAAN_PlayEnemySe](MIAAN_PlayEnemySe.md) | property | `Kind` |
