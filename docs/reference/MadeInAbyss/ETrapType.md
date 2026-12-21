# ETrapType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e trap type choices such as unknown, foothold, snare.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ETrapType">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class ETrapType : uint8 {
    Unknown,
    Foothold,
    Snare,
    SpidersThread,
    DrillBambooShoot,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACharacterBase](MIACharacterBase.md) | Input | [BindByTrap / TrapType](MIACharacterBase.md#fn-bindbytrap) |
| [AMIACharacterBase](MIACharacterBase.md) | Input | [GetBindTimeByTrap / TrapType](MIACharacterBase.md#fn-getbindtimebytrap) |
| [AMIACharacterBase](MIACharacterBase.md) | Input | [IsTrapTarget / TrapType](MIACharacterBase.md#fn-istraptarget) |
| [AMIACharacterBase](MIACharacterBase.md) | Input | [OnBindByTrap / TrapType](MIACharacterBase.md#fn-onbindbytrap) |
| [AMIACharacterBase](MIACharacterBase.md) | Input | [OnReleaseTrap / TrapType](MIACharacterBase.md#fn-onreleasetrap) |
| [AMIACharacterBase](MIACharacterBase.md) | Input | [ReleaseTrap / TrapType](MIACharacterBase.md#fn-releasetrap) |
