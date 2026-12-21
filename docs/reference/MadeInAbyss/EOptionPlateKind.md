# EOptionPlateKind

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for eoption plate kind.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EOptionPlateKind">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EOptionPlateKind : uint8 {
    OPK_Gauge,
    OPK_Switch,
    OPK_MessageSpeed,
    OPK_DisplayLanguage,
    OPK_VoiceLanguage,
    OPK_ScreenMode,
    OPK_Resolution,
    OPK_Quality,
    OPK_HelpGuide,
    OPK_Difficulty,
    OPK_KeyConfig,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAOptionControl](MIAOptionControl.md) | Output reference | [GetDisplayLanguagePlateInfo / Kind](MIAOptionControl.md#fn-getdisplaylanguageplateinfo) |
| [UMIAOptionControl](MIAOptionControl.md) | Output reference | [GetPlateInfoFromItem / Kind](MIAOptionControl.md#fn-getplateinfofromitem) |
| [UMIAOptionControl](MIAOptionControl.md) | Output reference | [GetResolutionPlateInfo / Kind](MIAOptionControl.md#fn-getresolutionplateinfo) |
| [UMIAOptionControl](MIAOptionControl.md) | returns | [GetPlateKindFromItem](MIAOptionControl.md#fn-getplatekindfromitem) |
