# EDAnalogAssign

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines ed analog assign choices such as none, pad analog ru, pad analog rd.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EDAnalogAssign">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EDAnalogAssign : uint8 {
    None,
    PAD_ANALOG_RU,
    PAD_ANALOG_RD,
    PAD_ANALOG_RL,
    PAD_ANALOG_RR,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UUIUtilities](UIUtilities.md) | Output reference | [SelectDAnalogAssign / DAnalogAssign](UIUtilities.md#fn-selectdanalogassign) |
| [UUIUtilities](UIUtilities.md) | Output reference | [SelectDAnalogAssignWithMask / DAnalogAssign](UIUtilities.md#fn-selectdanalogassignwithmask) |
