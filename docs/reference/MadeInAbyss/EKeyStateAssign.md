# EKeyStateAssign

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e key state assign choices such as pad lu, pad ld, pad ll.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EKeyStateAssign">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EKeyStateAssign : uint8 {
    PAD_LU,
    PAD_LD,
    PAD_LL,
    PAD_LR,
    PAD_OK,
    PAD_CANCEL,
    PAD_RL,
    PAD_RU,
    PAD_L1,
    PAD_R1,
    PAD_L2,
    PAD_R2,
    PAD_L3,
    PAD_R3,
    PAD_SELECT,
    PAD_START,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerController](MIAPlayerController.md) | Input | [GetKeyStateDownTime / Assign](MIAPlayerController.md#fn-getkeystatedowntime) |
| [AMIAPlayerController](MIAPlayerController.md) | Input | [IsButtonEnabled / Assign](MIAPlayerController.md#fn-isbuttonenabled) |
| [AMIAPlayerController](MIAPlayerController.md) | Input | [IsButtonPressed / Assign](MIAPlayerController.md#fn-isbuttonpressed) |
| [AMIAPlayerController](MIAPlayerController.md) | Input | [IsButtonReleased / Assign](MIAPlayerController.md#fn-isbuttonreleased) |
| [AMIAPlayerController](MIAPlayerController.md) | Input | [IsButtonRepeated / Assign](MIAPlayerController.md#fn-isbuttonrepeated) |
| [AMIAPlayerController](MIAPlayerController.md) | Input | [IsRegdButtonEnabled / Assign](MIAPlayerController.md#fn-isregdbuttonenabled) |
| [AMIAPlayerController](MIAPlayerController.md) | Input | [IsRegdButtonPressed / Assign](MIAPlayerController.md#fn-isregdbuttonpressed) |
| [AMIAPlayerController](MIAPlayerController.md) | Input | [IsRegdButtonReleased / Assign](MIAPlayerController.md#fn-isregdbuttonreleased) |
| [UMIAUIFunctionLibrary](MIAUIFunctionLibrary.md) | Input | [GetKeyStateDownTime / Assign](MIAUIFunctionLibrary.md#fn-getkeystatedowntime) |
| [UMIAUIFunctionLibrary](MIAUIFunctionLibrary.md) | Input | [IsKeyStateEnabled / Assign](MIAUIFunctionLibrary.md#fn-iskeystateenabled) |
| [UMIAUIFunctionLibrary](MIAUIFunctionLibrary.md) | Input | [IsKeyStateRepeated / Assign](MIAUIFunctionLibrary.md#fn-iskeystaterepeated) |
