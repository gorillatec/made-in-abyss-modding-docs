# EMIAComboAttackType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMIAComboAttackType : uint8 {
    Normal,
    Charge,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAHoldingItem_MeleeWeaponBase](MIAHoldingItem_MeleeWeaponBase.md) | Input | [BP_OnComboStart / atkType](MIAHoldingItem_MeleeWeaponBase.md#fn-bp_oncombostart) |
| [AMIAHoldingItem_MeleeWeaponBase](MIAHoldingItem_MeleeWeaponBase.md) | Input | [OnComboStart / atkType](MIAHoldingItem_MeleeWeaponBase.md#fn-oncombostart) |
| [AMIASeekerBase](MIASeekerBase.md) | Input | [GetCurrentMeleeAttackInfo / firstAttackType](MIASeekerBase.md#fn-getcurrentmeleeattackinfo) |
| [AMIASeekerBase](MIASeekerBase.md) | Input | [OnComboStart / attackType](MIASeekerBase.md#fn-oncombostart) |
| [AMIASeekerBase](MIASeekerBase.md) | returns | [GetCurrentComboAttackType](MIASeekerBase.md#fn-getcurrentcomboattacktype) |
