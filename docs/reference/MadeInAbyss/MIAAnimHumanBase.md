# UMIAAnimHumanBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared anim human behavior and data; extends anim instance base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAnimHumanBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAnimHumanBase : public UMIAAnimInstanceBase
```

## Inheritance and interfaces

- [UMIAAnimInstanceBase](MIAAnimInstanceBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### IsInAir


<!-- auto-summary:fields:IsInAir -->

> **Summary.** Boolean value for is in air.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsInAir;
```

### IsMoving


<!-- auto-summary:fields:IsMoving -->

> **Summary.** Boolean value for is moving.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsMoving;
```

### Speed


<!-- auto-summary:fields:Speed -->

> **Summary.** Rate or multiplier for speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
float Speed;
```

### SpeedInterpSpeed


<!-- auto-summary:fields:SpeedInterpSpeed -->

> **Summary.** Rate or multiplier for speed interp speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SpeedInterpSpeed;
```

### OwningCharacter


<!-- auto-summary:fields:OwningCharacter -->

> **Summary.** Reference to the owning character object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIACharacterBase* OwningCharacter;
```

Connected types: [AMIACharacterBase](MIACharacterBase.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAAnimNPCBase](MIAAnimNPCBase.md) | inherits | parent / interface |
| [UMIAAnimSeekerBase](MIAAnimSeekerBase.md) | inherits | parent / interface |
