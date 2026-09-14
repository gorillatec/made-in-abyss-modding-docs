# EMIASeekerMoveSpeedType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMIASeekerMoveSpeedType : uint8 {
    Normal,
    Overweight,
    LockOn,
    InjuredArm,
    InjuredLeg,
    Watching,
    Dash,
    MiddleWaist,
    GunAim,
    BowAim,
    BowAimOffset,
    ClimbWall_Normal,
    ClimbWall_InjuredLeg,
    ClimbWall_InjuredArm,
    ClimbWall_InjuredBoth,
    Rope_Normal,
    Rope_InjuredLeg,
    Rope_InjuredArm,
    Rope_InjuredBoth,
    None,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.
