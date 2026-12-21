# EGimmickInput

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines e gimmick input choices such as activate, alt action, sp action.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EGimmickInput">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EGimmickInput : uint8 {
    Activate,
    AltAction,
    SpAction,
    Cancel,
    Num,
    Any,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAGimmickBase](MIAGimmickBase.md) | Input | [CancelHold / gimmickInput](MIAGimmickBase.md#fn-cancelhold) |
| [AMIAGimmickBase](MIAGimmickBase.md) | Input | [Interact / gimmickInput](MIAGimmickBase.md#fn-interact) |
| [AMIAGimmickBase](MIAGimmickBase.md) | Input | [IsInteractable / gimmickInput](MIAGimmickBase.md#fn-isinteractable) |
| [AMIAGimmickBase](MIAGimmickBase.md) | Input | [IsInteractableNow / gimmickInput](MIAGimmickBase.md#fn-isinteractablenow) |
| [AMIAPlayerBase](MIAPlayerBase.md) | Input | [CheckStartGimmickInteractAbility / gimmickInput](MIAPlayerBase.md#fn-checkstartgimmickinteractability) |
| [UMIAGimmickActionHelpInterface](MIAGimmickActionHelpInterface.md) | Input | [Show / gimmickInput](MIAGimmickActionHelpInterface.md#fn-show) |
| [UMIAGimmickHelperComponent](MIAGimmickHelperComponent.md) | Input | [BP_Interact / gimmickInput](MIAGimmickHelperComponent.md#fn-bp_interact) |
| [UMIAGimmickHelperComponent](MIAGimmickHelperComponent.md) | Input | [BP_IsInteractableNow / inInput](MIAGimmickHelperComponent.md#fn-bp_isinteractablenow) |
| [UMIAGimmickInteractionComponent](MIAGimmickInteractionComponent.md) | Input | [CancelHold / gimmickInput](MIAGimmickInteractionComponent.md#fn-cancelhold) |
| [UMIAGimmickInteractionComponent](MIAGimmickInteractionComponent.md) | Input | [Interact / gimmickInput](MIAGimmickInteractionComponent.md#fn-interact) |
