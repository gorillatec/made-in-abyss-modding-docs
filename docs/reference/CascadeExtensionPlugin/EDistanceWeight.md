# Type

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Selects linear, inverse-linear, quadratic or inverse-quadratic distance weighting.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.EDistanceWeight">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
namespace EDistanceWeight {
    enum Type {
        LINEAR,
        INVERSE_LINEAR,
        QUADRATIC,
        INVERSE_QUAD,
        W_Max UMETA(Hidden),
    };
}
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAParticleSystemActor](../MadeInAbyss/MIAParticleSystemActor.md) | Input | [SpawnParticleAttached / LocationType](../MadeInAbyss/MIAParticleSystemActor.md#fn-spawnparticleattached) |
| [FForcePoints](ForcePoints.md) | property | `SeparationDistanceWeight` |
| [FMIACameraDelayParam](../MadeInAbyss/MIACameraDelayParam.md) | property | `EasingFunc` |
| [UCHButton](../MadeInAbyss/CHButton.md) | Input | [SetClickMethodCH / InClickMethod](../MadeInAbyss/CHButton.md#fn-setclickmethodch) |
| [UCHButton](../MadeInAbyss/CHButton.md) | Input | [SetPressMethodCH / InPressMethod](../MadeInAbyss/CHButton.md#fn-setpressmethodch) |
| [UCHButton](../MadeInAbyss/CHButton.md) | Input | [SetTouchMethodCH / InTouchMethod](../MadeInAbyss/CHButton.md#fn-settouchmethodch) |
| [UMIAANS_Move](../MadeInAbyss/MIAANS_Move.md) | property | `EasingFunc` |
| [UMIAAbilityTask_AIMoveTo](../MadeInAbyss/MIAAbilityTask_AIMoveTo.md) | Input | [OnMoveCompleted / MovementResult](../MadeInAbyss/MIAAbilityTask_AIMoveTo.md#fn-onmovecompleted) |
| [UMIAAbilityTask_UCelFade](../MadeInAbyss/MIAAbilityTask_UCelFade.md) | Input | [Fade / easeType](../MadeInAbyss/MIAAbilityTask_UCelFade.md#fn-fade) |
| [UMIAGA_Player_AbyssCursing_Bleeding](../MadeInAbyss/MIAGA_Player_AbyssCursing_Bleeding.md) | property | `EasingFunc` |
| [UMIAGA_RegRope_ActionBase](../MadeInAbyss/MIAGA_RegRope_ActionBase.md) | Input | [PhaseAIMoveTo_OnFailed / MovementResult](../MadeInAbyss/MIAGA_RegRope_ActionBase.md#fn-phaseaimoveto_onfailed) |
| [UMIAGA_RegRope_ActionBase](../MadeInAbyss/MIAGA_RegRope_ActionBase.md) | Input | [PhaseAIMoveTo_OnSuccessed / MovementResult](../MadeInAbyss/MIAGA_RegRope_ActionBase.md#fn-phaseaimoveto_onsuccessed) |
| [UParticleModuleColorTexture](ParticleModuleColorTexture.md) | property | `ParticleAxisToTextureX` |
| [UParticleModuleColorTexture](ParticleModuleColorTexture.md) | property | `ParticleAxisToTextureY` |
| [UParticleModuleForcePoints](ParticleModuleForcePoints.md) | property | `SeparationDistanceWeight` |
| [UParticleModuleSwarmMovement](ParticleModuleSwarmMovement.md) | property | `SeparationDistanceWeight` |
| [UParticleModuleSwarmMovement](ParticleModuleSwarmMovement.md) | property | `SteeringTargetDistanceWeight` |
