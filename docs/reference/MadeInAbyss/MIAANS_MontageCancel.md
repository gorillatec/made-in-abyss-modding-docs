# UMIAANS_MontageCancel

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines ans montage cancel gameplay or editor data and behavior; extends anim notify state.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAANS_MontageCancel">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAANS_MontageCancel : public UAnimNotifyState
```

## Inheritance and interfaces

- `UAnimNotifyState` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### BlendOutTime


<!-- auto-summary:fields:BlendOutTime -->

> **Summary.** Timing value for blend out time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BlendOutTime;
```

### bCancelByInAir


<!-- auto-summary:fields:bCancelByInAir -->

> **Summary.** Indicates whether cel by in air is allowed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCancelByInAir;
```

### bCancelByMoving


<!-- auto-summary:fields:bCancelByMoving -->

> **Summary.** Indicates whether cel by moving is allowed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCancelByMoving;
```

### bCancelByJump


<!-- auto-summary:fields:bCancelByJump -->

> **Summary.** Indicates whether cel by jump is allowed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCancelByJump;
```

### bCancelByAttack


<!-- auto-summary:fields:bCancelByAttack -->

> **Summary.** Indicates whether cel by attack is allowed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCancelByAttack;
```

### bCancelByLever


<!-- auto-summary:fields:bCancelByLever -->

> **Summary.** Indicates whether cel by lever is allowed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCancelByLever;
```

### bCancelByCombo


<!-- auto-summary:fields:bCancelByCombo -->

> **Summary.** Indicates whether cel by combo is allowed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCancelByCombo;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `CurrentMontageCancel` |
| [UMIAMontageCancelInterface](MIAMontageCancelInterface.md) | Input | [MontageCancelNotifyBegin / ans](MIAMontageCancelInterface.md#fn-montagecancelnotifybegin) |
| [UMIAMontageCancelInterface](MIAMontageCancelInterface.md) | Input | [MontageCancelNotifyEnd / ans](MIAMontageCancelInterface.md#fn-montagecancelnotifyend) |
| [UMIAMontageCancelInterface](MIAMontageCancelInterface.md) | Input | [MontageCancelNotifyTick / ans](MIAMontageCancelInterface.md#fn-montagecancelnotifytick) |
| [UMIAMontageCancelInterface](MIAMontageCancelInterface.md) | Input | [OnMontageCancelled / ans](MIAMontageCancelInterface.md#fn-onmontagecancelled) |
