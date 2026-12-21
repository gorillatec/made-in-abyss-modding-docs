# FMIASeekerMiddleWaistInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured seeker middle waist info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerMiddleWaistInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerMiddleWaistInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### IdleBS


<!-- auto-summary:fields:IdleBS -->

> **Summary.** Reference to the idle bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* IdleBS;
```

### OverweightBS


<!-- auto-summary:fields:OverweightBS -->

> **Summary.** Reference to the overweight bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* OverweightBS;
```

### ToMiddleWaist


<!-- auto-summary:fields:ToMiddleWaist -->

> **Summary.** Reference to the to middle waist object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* ToMiddleWaist;
```

### ToNormal


<!-- auto-summary:fields:ToNormal -->

> **Summary.** Reference to the to normal object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* ToNormal;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASeekerMiddleWaistInfoSet](MIASeekerMiddleWaistInfoSet.md) | property | `Infos` |
