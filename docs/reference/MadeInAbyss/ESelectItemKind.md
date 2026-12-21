# ESelectItemKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e select item kind choices such as sik none, sik carry, sik costume.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ESelectItemKind">Open this type in the interactive class reference</a>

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
