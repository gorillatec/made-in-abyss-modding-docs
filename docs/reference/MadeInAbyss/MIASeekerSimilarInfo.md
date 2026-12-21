# FMIASeekerSimilarInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups seeker similar information fields including similar tag into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerSimilarInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerSimilarInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SimilarTag


<!-- auto-summary:fields:SimilarTag -->

> **Summary.** Gameplay tag for similar tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag SimilarTag;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_ThrowingItemBase](MIAGA_Player_ThrowingItemBase.md) | property | `MotionSimilarInfos` |
| [UMIAHoldingItemMontageInfoSet](MIAHoldingItemMontageInfoSet.md) | property | `SimilarInfos` |
| [UMIAPlayerStumbleInfoSet](MIAPlayerStumbleInfoSet.md) | property | `SimilarInfos` |
| [UMIASeekerDamageReactInfoSet](MIASeekerDamageReactInfoSet.md) | property | `SimilarInfos` |
| [UMIASeekerDyingAndDeathInfoSet](MIASeekerDyingAndDeathInfoSet.md) | property | `SimilarInfos` |
| [UMIASeekerEvadeInfoSet](MIASeekerEvadeInfoSet.md) | property | `SimilarInfos` |
| [UMIASeekerJumpInfoSet](MIASeekerJumpInfoSet.md) | property | `SimilarInfos` |
| [UMIASeekerLayeredBlendInfoSet](MIASeekerLayeredBlendInfoSet.md) | property | `SimilarInfos` |
| [UMIASeekerLockOnInfoSet](MIASeekerLockOnInfoSet.md) | property | `SimilarInfos` |
| [UMIASeekerMiddleWaistInfoSet](MIASeekerMiddleWaistInfoSet.md) | property | `SimilarInfos` |
| [UMIAUseItemInfoSet](MIAUseItemInfoSet.md) | property | `SimilarInfos` |
