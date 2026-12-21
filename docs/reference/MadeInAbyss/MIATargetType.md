# UMIATargetType

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines target type gameplay or editor data and behavior.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIATargetType">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIATargetType : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [GetTargets](#fn-gettargets) | overridable native event; pure (UE4 const/output rule) |

<a id="fn-gettargets"></a>
### GetTargets


<!-- auto-summary:methods:GetTargets -->

> **Summary.** Writes out hit results, out actors output values.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void GetTargets(AMIACharacterBase* TargetingCharacter, AActor* TargetingActor, FGameplayEventData EventData, TArray<FHitResult>& OutHitResults, TArray<AActor*>& OutActors) const;
```

**Target:** a live `UMIATargetType` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TargetingCharacter` | Input | `AMIACharacterBase*` | [AMIACharacterBase](MIACharacterBase.md) |
| `TargetingActor` | Input | `AActor*` | — |
| `EventData` | Input | `FGameplayEventData` | — |
| `OutHitResults` | Output reference | `TArray<FHitResult>&` | — |
| `OutActors` | Output reference | `TArray<AActor*>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAGameplayEffectContainer](MIAGameplayEffectContainer.md) | property | `TargetType` |
| [UMIATargetType_UseEventData](MIATargetType_UseEventData.md) | inherits | parent / interface |
| [UMIATargetType_UseOwner](MIATargetType_UseOwner.md) | inherits | parent / interface |
