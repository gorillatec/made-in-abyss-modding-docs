# EMIAAttackCollisionGroup

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines emia attack collision group choices such as group0, group1, group2.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EMIAAttackCollisionGroup">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM()
enum class EMIAAttackCollisionGroup : int32 {
    Group0,
    Group1,
    Group2,
    Group3,
    GroupMax,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAHitCollision](MIAHitCollision.md) | property | `Group` |
| [UMIAAssetUD_AttackCollision](MIAAssetUD_AttackCollision.md) | property | `Group` |
