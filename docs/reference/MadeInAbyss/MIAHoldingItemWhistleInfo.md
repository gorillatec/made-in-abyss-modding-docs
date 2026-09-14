# FMIAHoldingItemWhistleInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
struct FMIAHoldingItemWhistleInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Rank

Header line 11 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWhistleRank Rank;
```

Connected types: [EWhistleRank](EWhistleRank.md).

### Single

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHoldingItemWhistleIndividualInfo Single;
```

Connected types: [FMIAHoldingItemWhistleIndividualInfo](MIAHoldingItemWhistleIndividualInfo.md).

### Double

Header line 17 · C++ `public` · read/write in Blueprint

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
