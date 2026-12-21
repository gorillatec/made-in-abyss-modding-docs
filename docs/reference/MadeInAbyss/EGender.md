# EGender

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e gender choices such as ecg male, ecg female.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EGender">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EGender : uint8 {
    ECG_Male,
    ECG_Female,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIACharacterAppearance](MIACharacterAppearance.md) | property | `Gender` |
| [FMIASupporterInfo](MIASupporterInfo.md) | property | `Gender` |
| [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) | Input | [ChangePartsMesh / Gender](MIAModularCharacterComponent.md#fn-changepartsmesh) |
| [UMIAPartsMeshManager](MIAPartsMeshManager.md) | property | `PartsGender` |
| [UMIASeekerInterface](MIASeekerInterface.md) | returns | [GetGender](MIASeekerInterface.md#fn-getgender) |
