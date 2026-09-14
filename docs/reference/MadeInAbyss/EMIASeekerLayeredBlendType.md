# EMIASeekerLayeredBlendType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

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
