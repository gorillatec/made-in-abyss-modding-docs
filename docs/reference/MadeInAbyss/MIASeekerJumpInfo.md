# FMIASeekerJumpInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured seeker jump info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerJumpInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerJumpInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Normal


<!-- auto-summary:fields:Normal -->

> **Summary.** Stored normal value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerJumpBehaviorInfo Normal;
```

Connected types: [FMIASeekerJumpBehaviorInfo](MIASeekerJumpBehaviorInfo.md).

### FatalLoopMontage


<!-- auto-summary:fields:FatalLoopMontage -->

> **Summary.** Reference to the fatal loop montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* FatalLoopMontage;
```

### FatalEndMontage


<!-- auto-summary:fields:FatalEndMontage -->

> **Summary.** Reference to the fatal end montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* FatalEndMontage;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASeekerJumpInfoSet](MIASeekerJumpInfoSet.md) | property | `Infos` |
