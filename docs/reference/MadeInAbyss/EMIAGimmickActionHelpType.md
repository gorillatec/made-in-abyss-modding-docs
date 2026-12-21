# EMIAGimmickActionHelpType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines emia gimmick action help type choices such as ok0, ru0, rl0.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EMIAGimmickActionHelpType">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMIAGimmickActionHelpType : uint8 {
    OK0,
    RU0,
    RL0,
    OK1,
    RU1,
    RL1,
    OK2,
    RU2,
    RL2,
    TypeMax,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGimmickHelperComponent](MIAGimmickHelperComponent.md) | Input | [BP_SetActionHelp / helpType](MIAGimmickHelperComponent.md#fn-bp_setactionhelp) |
