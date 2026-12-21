# UMIAFishAnimBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared fish anim behavior and data; extends anim instance.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAFishAnimBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAFishAnimBase : public UAnimInstance
```

## Inheritance and interfaces

- `UAnimInstance` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OwningCharacter


<!-- auto-summary:fields:OwningCharacter -->

> **Summary.** Reference to the owning character object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAFishBase* OwningCharacter;
```

Connected types: [AMIAFishBase](MIAFishBase.md).

### IdleSwim


<!-- auto-summary:fields:IdleSwim -->

> **Summary.** Reference to the idle swim object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* IdleSwim;
```

### IdleStartPosition


<!-- auto-summary:fields:IdleStartPosition -->

> **Summary.** Spatial value for idle start position.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float IdleStartPosition;
```

### SwimSpeed


<!-- auto-summary:fields:SwimSpeed -->

> **Summary.** Rate or multiplier for swim speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SwimSpeed;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAFishBase](MIAFishBase.md) | property | `RefAnim` |
