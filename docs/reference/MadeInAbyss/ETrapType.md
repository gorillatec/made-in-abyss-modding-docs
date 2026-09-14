# ETrapType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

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
