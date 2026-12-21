# UMIACharacterMovementComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds character movement behavior to its owning actor; extends character movement component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACharacterMovementComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIACharacterMovementComponent : public UCharacterMovementComponent
```

## Inheritance and interfaces

- `UCharacterMovementComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### BrakingDecelerationClimbing


<!-- auto-summary:fields:BrakingDecelerationClimbing -->

> **Summary.** Numeric value for braking deceleration climbing.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BrakingDecelerationClimbing;
```

### bSkipMoveCheckWhenZeroDelta


<!-- auto-summary:fields:bSkipMoveCheckWhenZeroDelta -->

> **Summary.** Boolean flag for skip move check when zero delta.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSkipMoveCheckWhenZeroDelta;
```

### LimitJumpOffSpeed


<!-- auto-summary:fields:LimitJumpOffSpeed -->

> **Summary.** Rate or multiplier for limit jump off speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LimitJumpOffSpeed;
```
