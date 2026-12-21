# UMIAANS_Move

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines ans move gameplay or editor data and behavior; extends anim notify state.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAANS_Move">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAANS_Move : public UAnimNotifyState
```

## Inheritance and interfaces

- `UAnimNotifyState` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MoveAxis


<!-- auto-summary:fields:MoveAxis -->

> **Summary.** Vector value for move axis.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector MoveAxis;
```

### MoveDistance


<!-- auto-summary:fields:MoveDistance -->

> **Summary.** Spatial limit or size for move distance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MoveDistance;
```

### EasingFunc


<!-- auto-summary:fields:EasingFunc -->

> **Summary.** Stored easing func value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TEnumAsByte<EEasingFunc::Type> EasingFunc;
```

Connected types: [Type](../CascadeExtensionPlugin/ESpaceAxis.md).

### bInAir


<!-- auto-summary:fields:bInAir -->

> **Summary.** Boolean flag for in air.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInAir;
```

### MaxWalkSpeed


<!-- auto-summary:fields:MaxWalkSpeed -->

> **Summary.** Rate or multiplier for max walk speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxWalkSpeed;
```

### MaxWalkAcceleration


<!-- auto-summary:fields:MaxWalkAcceleration -->

> **Summary.** Numeric value for max walk acceleration.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxWalkAcceleration;
```

### SpaceConvertType


<!-- auto-summary:fields:SpaceConvertType -->

> **Summary.** Category or mode used for space convert type.

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAMoveNotifySpaceConvertType SpaceConvertType;
```

Connected types: [EMIAMoveNotifySpaceConvertType](EMIAMoveNotifySpaceConvertType.md).

### IDTag


<!-- auto-summary:fields:IDTag -->

> **Summary.** Gameplay tag for identifier tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FGameplayTag IDTag;
```
