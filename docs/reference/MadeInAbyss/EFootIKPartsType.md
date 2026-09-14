# EFootIKPartsType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class EFootIKPartsType : uint8 {
    Left,
    Right,
    FrontLeft = Left,
    FrontRight = Right,
    HindLeft,
    HindRight,
    Left0 = Left,
    Right0 = Right,
    Left1 = HindLeft,
    Right1 = HindRight,
    Left2,
    Right2,
    Left3,
    Right3,
    Left4,
    Right4,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UFootIKComponent](FootIKComponent.md) | Input | [GetPlacement / PartsType](FootIKComponent.md#fn-getplacement) |
| [UFootIKComponent](FootIKComponent.md) | Input | [UpdateFootOffset / PartsType](FootIKComponent.md#fn-updatefootoffset) |
| [UFootIKComponent](FootIKComponent.md) | Input | [UpdateFootRotation / PartsType](FootIKComponent.md#fn-updatefootrotation) |
