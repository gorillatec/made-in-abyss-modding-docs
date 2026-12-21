# EMIASeekerLayeredBlendType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines emia seeker layered blend type choices such as none, lower body, upper body.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EMIASeekerLayeredBlendType">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMIASeekerLayeredBlendType : uint8 {
    None,
    LowerBody,
    UpperBody,
    LeftArm,
    RightArm,
    PostUpperBody,
    TypeMax,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIASeekerBase](MIASeekerBase.md) | Input | [DisableLayer / BlendType](MIASeekerBase.md#fn-disablelayer) |
| [AMIASeekerBase](MIASeekerBase.md) | Input | [EnableLayer / BlendType](MIASeekerBase.md#fn-enablelayer) |
| [AMIASeekerBase](MIASeekerBase.md) | Input | [StopLayeredBlendMontage / BlendType](MIASeekerBase.md#fn-stoplayeredblendmontage) |
| [FMIASeekerLayeredBlendIndividualInfo](MIASeekerLayeredBlendIndividualInfo.md) | property | `LayeredBlendType` |
| [FMIASeekerLoadedLayeredBlend](MIASeekerLoadedLayeredBlend.md) | property | `BlendType` |
| [UMIAANS_Seeker_LayeredBlend](MIAANS_Seeker_LayeredBlend.md) | property | `LayeredBlendType` |
| [UMIAAnimSeekerBase](MIAAnimSeekerBase.md) | Input | [SetOverrideLayeredBlendTargetWeight / BlendType](MIAAnimSeekerBase.md#fn-setoverridelayeredblendtargetweight) |
| [UMIAAnimSeekerInterface](MIAAnimSeekerInterface.md) | Input | [DisableLayer / BlendType](MIAAnimSeekerInterface.md#fn-disablelayer) |
| [UMIAAnimSeekerInterface](MIAAnimSeekerInterface.md) | Input | [EnableLayer / BlendType](MIAAnimSeekerInterface.md#fn-enablelayer) |
| [UMIAAnimSeekerInterface](MIAAnimSeekerInterface.md) | Input | [StopLayeredBlendMontage / BlendType](MIAAnimSeekerInterface.md#fn-stoplayeredblendmontage) |
