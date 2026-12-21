# FMIASeekerLayeredBlendIndividualInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured seeker layered blend individual info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerLayeredBlendIndividualInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerLayeredBlendIndividualInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Montage


<!-- auto-summary:fields:Montage -->

> **Summary.** Reference to the montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Montage;
```

### LayeredBlendType


<!-- auto-summary:fields:LayeredBlendType -->

> **Summary.** Category or mode used for layered blend type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIASeekerLayeredBlendType LayeredBlendType;
```

Connected types: [EMIASeekerLayeredBlendType](EMIASeekerLayeredBlendType.md).

### SubInfoF


<!-- auto-summary:fields:SubInfoF -->

> **Summary.** Stored sub information f value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerLayeredBlendIndividualSubInfo SubInfoF;
```

Connected types: [FMIASeekerLayeredBlendIndividualSubInfo](MIASeekerLayeredBlendIndividualSubInfo.md).

### SubInfoM


<!-- auto-summary:fields:SubInfoM -->

> **Summary.** Stored sub information m value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerLayeredBlendIndividualSubInfo SubInfoM;
```

Connected types: [FMIASeekerLayeredBlendIndividualSubInfo](MIASeekerLayeredBlendIndividualSubInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASeekerLayeredBlendInfo](MIASeekerLayeredBlendInfo.md) | property | `Normal` |
