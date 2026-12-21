# FMIASeekerLayeredBlendIndividualSubInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured seeker layered blend individual sub data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerLayeredBlendIndividualSubInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerLayeredBlendIndividualSubInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### IdleBS1D


<!-- auto-summary:fields:IdleBS1D -->

> **Summary.** Reference to the idle bs1 d object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftObjectPtr<UBlendSpace1D> IdleBS1D;
```

### IdleWalkBS


<!-- auto-summary:fields:IdleWalkBS -->

> **Summary.** Reference to the idle walk bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftObjectPtr<UBlendSpace1D> IdleWalkBS;
```

### IdleRunBS


<!-- auto-summary:fields:IdleRunBS -->

> **Summary.** Reference to the idle run bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftObjectPtr<UBlendSpace1D> IdleRunBS;
```

### IdleOverweightBS


<!-- auto-summary:fields:IdleOverweightBS -->

> **Summary.** Reference to the idle overweight bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftObjectPtr<UBlendSpace1D> IdleOverweightBS;
```

### BoringIdle


<!-- auto-summary:fields:BoringIdle -->

> **Summary.** Reference to the boring idle object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftObjectPtr<UAnimMontage> BoringIdle;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASeekerLayeredBlendIndividualInfo](MIASeekerLayeredBlendIndividualInfo.md) | property | `SubInfoF` |
| [FMIASeekerLayeredBlendIndividualInfo](MIASeekerLayeredBlendIndividualInfo.md) | property | `SubInfoM` |
