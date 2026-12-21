# EMIASeekerMoveSpeedType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines emia seeker move speed type choices such as normal, overweight, lock on.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EMIASeekerMoveSpeedType">Open this type in the interactive class reference</a>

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
