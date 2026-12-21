# FMIAPlayerAbyssCursingMontageInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured player abyss cursing montage info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPlayerAbyssCursingMontageInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAPlayerAbyssCursingMontageInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Montages


<!-- auto-summary:fields:Montages -->

> **Summary.** Collection of montages values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UAnimMontage*> Montages;
```

### BlendSpaces


<!-- auto-summary:fields:BlendSpaces -->

> **Summary.** Collection of blend spaces values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UBlendSpace*> BlendSpaces;
```

### Lengths


<!-- auto-summary:fields:Lengths -->

> **Summary.** Collection of lengths values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> Lengths;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAPlayerAbyssCursingMontageInfoSet](MIAPlayerAbyssCursingMontageInfoSet.md) | property | `Infos` |
