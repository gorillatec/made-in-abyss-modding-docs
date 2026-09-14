# EMIADamageReactType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMIADamageReactType : uint8 {
    None,
    SmallForward,
    SmallBack,
    SmallLeft,
    SmallRight,
    SmallAbove,
    SmallBelow,
    MidiumForward,
    MidiumBack,
    LargeForward,
    ExLargeForward,
    ExLargeBack,
    ExLargeLeft,
    ExLargeRight,
    ExLargeAbove,
    ExLargeBelow,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIASeekerBase](MIASeekerBase.md) | Input | [BP_OnPostTakeDamage / reactType](MIASeekerBase.md#fn-bp_onposttakedamage) |
| [AMIASeekerBase](MIASeekerBase.md) | Input | [SetCurrentDamageReactType / Type](MIASeekerBase.md#fn-setcurrentdamagereacttype) |
| [AMIASeekerBase](MIASeekerBase.md) | returns | [GetCurrentDamageReactType](MIASeekerBase.md#fn-getcurrentdamagereacttype) |
| [UMIASeekerAbilityInterface](MIASeekerAbilityInterface.md) | Input | [OnPostTakeDamage / reactType](MIASeekerAbilityInterface.md#fn-onposttakedamage) |
