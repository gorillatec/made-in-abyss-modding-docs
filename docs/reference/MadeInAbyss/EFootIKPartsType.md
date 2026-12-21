# EFootIKPartsType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e foot item kind parts type choices such as left, right, front left.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EFootIKPartsType">Open this type in the interactive class reference</a>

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
