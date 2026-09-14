# EMIAClimbCollisionType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMIAClimbCollisionType : uint8 {
    ForceMantleUp,
    DisableMantleUp,
    ForceReachedBottom,
    DisableReachedBottm,
    Wall_LV1,
    Wall_LV2,
    Wall_LV3,
    Wall_LV4,
    ForceStaggerBack,
    DisableStaggerBack,
    MantleMove,
    DisableMantleDown,
    Climbable_Ice,
    Climbable_None,
    TypeMax,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAClimbCollisionData](MIAClimbCollisionData.md) | property | `Type` |
| [UMIAAssetUD_ClimbCollision](MIAAssetUD_ClimbCollision.md) | property | `Type` |
