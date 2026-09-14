# EDAnalogAssign

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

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
