# ESupporterVoiceKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class ESupporterVoiceKind : uint8 {
    Wait,
    Walk,
    Run,
    Worried_Wait,
    Worried_Walk,
    Worried_Run,
    Z_Move,
    Abnormal,
    Down,
    Dead,
    Revive,
    Warp,
    CollectRes,
    GlassRes,
    InBattleRes,
    IsLockonRes,
    GoodHpDamageRes,
    AverageHpDamageRes,
    PoorHpDamageRes,
    AboutToFallRes,
    AbnormalRes,
    CurseRes,
    DeadRes,
    EnumMax,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAGameModeBase](MIAGameModeBase.md) | Input | [PlayReactionVoice / Kind](MIAGameModeBase.md#fn-playreactionvoice) |
| [FMIASupporterVoiceInfo](MIASupporterVoiceInfo.md) | property | `Kind` |
| [ULibSound](LibSound.md) | Input | [PlayReactionVoice / Kind](LibSound.md#fn-playreactionvoice) |
| [UMIAActionVoiceComponent](MIAActionVoiceComponent.md) | Input | [GetSupportVoice / Kind](MIAActionVoiceComponent.md#fn-getsupportvoice) |
| [UMIAActionVoiceComponent](MIAActionVoiceComponent.md) | Input | [PlayLotVoice / Kind](MIAActionVoiceComponent.md#fn-playlotvoice) |
