# EItemRefineKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e item refine kind choices such as irk none, irk pickel, irk machete.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EItemRefineKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EItemRefineKind : uint8 {
    IRK_None,
    IRK_Pickel,
    IRK_Machete,
    IRK_Gun,
    IRK_Bow,
    IRK_Bullet,
    IRK_Arrow,
    IRK_Hat,
    IRK_Tops,
    IRK_Bottom,
    IRK_Gloves,
    IRK_Shoes,
    IRK_Accessory,
    IRK_Cuisine,
    IRK_Food,
    IRK_Seasoning,
    IRK_Medicine,
    IRK_Throwing,
    IRK_FishingRod,
    IRK_FishingBait,
    IRK_Rope,
    IRK_Haken,
    IRK_Material,
    IRK_Relic,
    IRK_Item,
    IRK_Multiple,
    IRK_Sell_Relic,
    IRK_NotRelic,
    IRK_CanEquip,
    Num,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | Output reference | [GetCustomInfoFromSelect / RefKind](MIAMenuFunctionLibrary.md#fn-getcustominfofromselect) |
| [UMIAMenuFunctionLibrary](MIAMenuFunctionLibrary.md) | returns | [GetRefineKindList](MIAMenuFunctionLibrary.md#fn-getrefinekindlist) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | property | `RefineKind` |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | property | `SubRefine` |
