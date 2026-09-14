# EMIAPlayerStaminaType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMIAPlayerStaminaType : uint8 {
    None,
    Climbing_Dyno_Up,
    Climbing_Dyno_Move,
    Climbing_SuperDyno_Up,
    Climbing_SuperDyno_Move,
    Climbing_Up,
    Climbing_Move,
    Roping_Jump,
    Roping_Up,
    Dash,
    Dodge,
    NormalAttack_Machete,
    NormalAttack_Pickel,
    ChargeAttack_Machete,
    ChargeAttack_Pickel,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.
