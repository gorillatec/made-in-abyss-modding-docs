# EMIADamageReactType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines emia damage react type choices such as none, small forward, small back.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EMIADamageReactType">Open this type in the interactive class reference</a>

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
