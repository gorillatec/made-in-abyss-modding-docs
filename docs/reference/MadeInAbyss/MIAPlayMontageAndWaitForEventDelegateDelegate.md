# FMIAPlayMontageAndWaitForEventDelegate

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Delegate · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

## Declaration

```cpp
UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FMIAPlayMontageAndWaitForEventDelegate, FGameplayTag, EventTag, FGameplayEventData, EventData);
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAAbilityTask_PlayMontage](MIAAbilityTask_PlayMontage.md) | property | `EventReceived` |
| [UMIAAbilityTask_PlayMontage](MIAAbilityTask_PlayMontage.md) | property | `OnBlendOut` |
| [UMIAAbilityTask_PlayMontage](MIAAbilityTask_PlayMontage.md) | property | `OnCancelled` |
| [UMIAAbilityTask_PlayMontage](MIAAbilityTask_PlayMontage.md) | property | `OnCompleted` |
| [UMIAAbilityTask_PlayMontage](MIAAbilityTask_PlayMontage.md) | property | `OnInterrupted` |
