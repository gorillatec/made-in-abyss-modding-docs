# EItemEquipKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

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
