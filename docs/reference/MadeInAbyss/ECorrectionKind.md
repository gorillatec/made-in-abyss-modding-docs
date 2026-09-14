# ECorrectionKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class ECorrectionKind : uint8 {
    ECK_Offensive,
    ECK_Defensive,
    ECK_Life,
    ECK_R_BluePoison,
    ECK_R_RedPoison,
    ECK_R_Numbness,
    ECK_R_TamaPoison,
    ECK_R_ArmInjury,
    ECK_R_LegInjury,
    ECK_S_Stamina,
    ECK_S_Satiety,
    ECK_Critical,
    Num,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.
