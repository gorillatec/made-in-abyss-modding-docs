# EUIWarningKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for euiwarning kind.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EUIWarningKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EUIWarningKind : uint8 {
    UWK_None,
    UWK_LackOfSleep,
    UWK_GoToBedAlready,
    UWK_OverworkDeath,
    UWK_Hungry,
    UWK_Hunger,
    UWK_Drowning,
    UWK_Water,
    UWK_Dehydration,
    UWK_ThirstDeath,
    UWK_Heatstroke,
    UWK_Hot,
    UWK_Warm,
    UWK_Cold,
    UWK_Freeze,
    UWK_Hypothermia,
    UWK_Excreta,
    UWK_FeelGood,
    UWK_FeelSick,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASubGaugeSetting](MIASubGaugeSetting.md) | property | `UIKind` |
