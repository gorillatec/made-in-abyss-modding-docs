# ESynthesizeResult

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class ESynthesizeResult : uint8 {
    SR_OK,
    SR_UnopenedSkill,
    SR_UnopenedRecipe,
    SR_ShortageMaterial,
    SR_Other,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.
