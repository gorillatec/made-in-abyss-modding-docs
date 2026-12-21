# FMIAPlayerClimbInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured player climb info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPlayerClimbInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAPlayerClimbInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Wall_MoveBS


<!-- auto-summary:fields:Wall_MoveBS -->

> **Summary.** Reference to the wall move bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* Wall_MoveBS;
```

### Roping_MoveBS


<!-- auto-summary:fields:Roping_MoveBS -->

> **Summary.** Reference to the roping move bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpace* Roping_MoveBS;
```

### Roping_AirBS


<!-- auto-summary:fields:Roping_AirBS -->

> **Summary.** Reference to the roping air bs object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* Roping_AirBS;
```

### Roping_UsingItem_IdleAnim


<!-- auto-summary:fields:Roping_UsingItem_IdleAnim -->

> **Summary.** Reference to the roping using item idle anim object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* Roping_UsingItem_IdleAnim;
```

### RopingAir_UsingItem_IdleAnim


<!-- auto-summary:fields:RopingAir_UsingItem_IdleAnim -->

> **Summary.** Reference to the roping air using item idle anim object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimSequence* RopingAir_UsingItem_IdleAnim;
```

### Wall_LeapOffMontage


<!-- auto-summary:fields:Wall_LeapOffMontage -->

> **Summary.** Reference to the wall leap off montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Wall_LeapOffMontage;
```

### Roping_LeapOffMontage


<!-- auto-summary:fields:Roping_LeapOffMontage -->

> **Summary.** Reference to the roping leap off montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* Roping_LeapOffMontage;
```

### RopingAir_LeapOffMontage


<!-- auto-summary:fields:RopingAir_LeapOffMontage -->

> **Summary.** Reference to the roping air leap off montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* RopingAir_LeapOffMontage;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAPlayerClimbInfoSet](MIAPlayerClimbInfoSet.md) | property | `Infos` |
