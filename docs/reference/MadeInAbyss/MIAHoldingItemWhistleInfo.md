# FMIAHoldingItemWhistleInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups holding item whistle information fields including double, rank into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItemWhistleInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAHoldingItemWhistleInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Rank


<!-- auto-summary:fields:Rank -->

> **Summary.** Category or mode used for rank.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWhistleRank Rank;
```

Connected types: [EWhistleRank](EWhistleRank.md).

### Single


<!-- auto-summary:fields:Single -->

> **Summary.** Stored single value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHoldingItemWhistleIndividualInfo Single;
```

Connected types: [FMIAHoldingItemWhistleIndividualInfo](MIAHoldingItemWhistleIndividualInfo.md).

### Double


<!-- auto-summary:fields:Double -->

> **Summary.** Stored double value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHoldingItemWhistleIndividualInfo Double;
```

Connected types: [FMIAHoldingItemWhistleIndividualInfo](MIAHoldingItemWhistleIndividualInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAHoldingItemWhistleInfoSet](MIAHoldingItemWhistleInfoSet.md) | property | `Infos` |
