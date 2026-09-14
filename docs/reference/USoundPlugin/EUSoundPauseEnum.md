# EUSoundPauseEnum

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · USoundPlugin** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class EUSoundPauseEnum : uint8 {
    NONE,
    MUSIC,
    VOICE,
    SE = 4,
    VOWEL = 8,
    ALL = 255,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.
