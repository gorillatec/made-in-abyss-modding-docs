# ESkillCategory

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e skill category choices such as skc none, skc battle, skc exploration.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ESkillCategory">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class ESkillCategory : uint8 {
    SKC_None,
    SKC_Battle,
    SKC_Exploration,
    SKC_Craft,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASkillInfomation](MIASkillInfomation.md) | property | `Category` |
