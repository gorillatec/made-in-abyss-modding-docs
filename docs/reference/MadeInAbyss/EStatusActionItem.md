# EStatusActionItem

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e status action item choices such as sai cooking, sai drink, sai sleep.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EStatusActionItem">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EStatusActionItem : uint8 {
    SAI_Cooking,
    SAI_Drink,
    SAI_Sleep,
    SAI_Excretion,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIACharacterStatus](MIACharacterStatus.md) | Input | [CanSelectActionMenu / Item](MIACharacterStatus.md#fn-canselectactionmenu) |
| [UMIAPlayerInterface](MIAPlayerInterface.md) | Input | [CanSelectStatusMenu / Item](MIAPlayerInterface.md#fn-canselectstatusmenu) |
