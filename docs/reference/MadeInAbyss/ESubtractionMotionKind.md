# ESubtractionMotionKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e subtraction motion kind choices such as sbm wait, sbm walking, sbm climb.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ESubtractionMotionKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class ESubtractionMotionKind : uint8 {
    SBM_Wait,
    SBM_Walking,
    SBM_Climb,
    SBM_Rope,
    SBM_Jump,
    SBM_Avoidance,
    SBM_Attack,
    SBM_Damage,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAMotionSubtraction](MIAMotionSubtraction.md) | property | `Motion` |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [SetSubtractionMotion / Motion](MIACharacterStatus.md#fn-setsubtractionmotion) |
