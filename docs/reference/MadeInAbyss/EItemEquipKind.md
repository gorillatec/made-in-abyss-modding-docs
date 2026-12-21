# EItemEquipKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e item equip kind choices such as iek carry, iek clothes, iek accessory.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EItemEquipKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EItemEquipKind : uint8 {
    IEK_Carry,
    IEK_Clothes,
    IEK_Accessory,
    IEK_Other,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Output reference | [GetEquipDetail / EquipKind](MIAMenuItemListInfomation.md#fn-getequipdetail) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | returns | [GetItemEquipKind](MIAMenuItemListInfomation.md#fn-getitemequipkind) |
