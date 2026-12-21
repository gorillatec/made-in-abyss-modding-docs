# FMIASeekerJumpIndividualInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured seeker jump individual info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerJumpIndividualInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerJumpIndividualInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### StartMontage


<!-- auto-summary:fields:StartMontage -->

> **Summary.** Reference to the start montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* StartMontage;
```

### LoopMontage


<!-- auto-summary:fields:LoopMontage -->

> **Summary.** Reference to the loop montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* LoopMontage;
```

### EndMontage


<!-- auto-summary:fields:EndMontage -->

> **Summary.** Reference to the end montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* EndMontage;
```

### StartFromStaggerMontage


<!-- auto-summary:fields:StartFromStaggerMontage -->

> **Summary.** Reference to the start from stagger montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* StartFromStaggerMontage;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIASeekerJumpBehaviorInfo](MIASeekerJumpBehaviorInfo.md) | property | `LockOnBackJump` |
| [FMIASeekerJumpBehaviorInfo](MIASeekerJumpBehaviorInfo.md) | property | `LockOnForwardJump` |
| [FMIASeekerJumpBehaviorInfo](MIASeekerJumpBehaviorInfo.md) | property | `LockOnLeftJump` |
| [FMIASeekerJumpBehaviorInfo](MIASeekerJumpBehaviorInfo.md) | property | `LockOnRightJump` |
| [FMIASeekerJumpBehaviorInfo](MIASeekerJumpBehaviorInfo.md) | property | `LongJump` |
| [FMIASeekerJumpBehaviorInfo](MIASeekerJumpBehaviorInfo.md) | property | `VerticalJump` |
