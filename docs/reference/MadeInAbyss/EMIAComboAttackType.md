# EMIAComboAttackType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines emia combo attack type choices such as normal, charge.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EMIAComboAttackType">Open this type in the interactive class reference</a>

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
