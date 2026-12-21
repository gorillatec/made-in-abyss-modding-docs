# FMIASeekerLockOnMoveStatus

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured seeker lock on move status data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerLockOnMoveStatus">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerLockOnMoveStatus
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Type


<!-- auto-summary:fields:Type -->

> **Summary.** Category or mode used for type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIALockOnMoveType Type;
```

Connected types: [EMIALockOnMoveType](EMIALockOnMoveType.md).

### bInputLever


<!-- auto-summary:fields:bInputLever -->

> **Summary.** Boolean flag for input lever.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInputLever;
```

### bLockOn


<!-- auto-summary:fields:bLockOn -->

> **Summary.** Boolean flag for lock on.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bLockOn;
```

### bJumpDodge


<!-- auto-summary:fields:bJumpDodge -->

> **Summary.** Boolean flag for jump dodge.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bJumpDodge;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIASeekerBase](MIASeekerBase.md) | returns | [GetCurrentLockOnMoveStatus](MIASeekerBase.md#fn-getcurrentlockonmovestatus) |
