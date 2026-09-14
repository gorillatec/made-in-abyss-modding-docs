# EActionSeKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class EActionSeKind : uint8 {
    ACTION_MOVE,
    ACTION_ROPE,
    ACTION_ITEM,
    ACTION_DAMAGE,
    ACTION_WEAPON,
    ACTION_GIMMICK,
    ACTION_WHISTLE,
    ACTION_REG,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [ULibSound](LibSound.md) | Input | [PlayActionSe / Kind](LibSound.md#fn-playactionse) |
| [UMIAAN_SeekerActionSe](MIAAN_SeekerActionSe.md) | property | `Kind` |
