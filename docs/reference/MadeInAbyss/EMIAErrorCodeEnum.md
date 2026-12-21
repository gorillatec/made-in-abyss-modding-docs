# EMIAErrorCodeEnum

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Enum · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines emia error code enum choices such as succsess, failed.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.EMIAErrorCodeEnum">Open this type in the interactive class reference</a>

## Declaration

```cpp
UENUM(BlueprintType)
enum class EMIAErrorCodeEnum : uint8 {
    Succsess,
    Failed,
};
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | Output reference | [ComboNext / OutPin](MIAAICharacterBase.md#fn-combonext) |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | Output reference | [FindCircledLocation / OutPin](MIAAICharacterBase.md#fn-findcircledlocation) |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | Output reference | [GetDamageMontageAndSection / OutPin](MIAAICharacterBase.md#fn-getdamagemontageandsection) |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | Output reference | [GetEvadeMontage / OutPin](MIAAICharacterBase.md#fn-getevademontage) |
| [AMIACharacterBase](MIACharacterBase.md) | Output reference | [BranchHasAnyMatchingGameplayTags / OutPin](MIACharacterBase.md#fn-branchhasanymatchinggameplaytags) |
| [ULibDebug](LibDebug.md) | Output reference | [GetViewportPlayerController / OutPin](LibDebug.md#fn-getviewportplayercontroller) |
| [ULibDebug](LibDebug.md) | Output reference | [GetViewportPlayerPawn / OutPin](LibDebug.md#fn-getviewportplayerpawn) |
| [ULibLevel](LibLevel.md) | Output reference | [GetAngelScriptLevel / OutPin](LibLevel.md#fn-getangelscriptlevel) |
| [ULibMovement](LibMovement.md) | Output reference | [CheckConeAndDistance / OutPin](LibMovement.md#fn-checkconeanddistance) |
| [ULibMovement](LibMovement.md) | Output reference | [GetNavMeshLocation / OutPin](LibMovement.md#fn-getnavmeshlocation) |
| [ULibUtilities](LibUtilities.md) | Output reference | [ActorIsAlive / OutPin](LibUtilities.md#fn-actorisalive) |
| [ULibUtilities](LibUtilities.md) | Output reference | [IntTableToIndex / OutPin](LibUtilities.md#fn-inttabletoindex) |
| [ULibUtilities](LibUtilities.md) | Output reference | [StringTableToIndex / OutPin](LibUtilities.md#fn-stringtabletoindex) |
