# ESelectItemKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UENUM(BlueprintType)
enum class ESelectItemKind : uint8 {
    SIK_None,
    SIK_Carry,
    SIK_Costume,
    SIK_Accessory,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASelectItemInfo](MIASelectItemInfo.md) | property | `Kind` |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | Input | [GetCustomInfoFromSelect / Kind](MIAMenuFunctionLibrary.md#fn-getcustominfofromselect) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [CreateMenuTabInfos / InSelKind](MIAMenuItemListInfomation.md#fn-createmenutabinfos) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [GetTargetItem / Kind](MIAMenuItemListInfomation.md#fn-gettargetitem) |
