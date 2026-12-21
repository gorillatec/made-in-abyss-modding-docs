# UMIAANS_Seeker_LyingPosCorrection

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ans seeker lying pos correction.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAANS_Seeker_LyingPosCorrection">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAANS_Seeker_LyingPosCorrection : public UAnimNotifyState
```

## Inheritance and interfaces

- `UAnimNotifyState` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### UpdateAttitudeMode


<!-- auto-summary:fields:UpdateAttitudeMode -->

> **Summary.** Category or mode used for update attitude mode.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAANS_LyingPosCorrection_UpdateAttitudeMode UpdateAttitudeMode;
```

Connected types: [EMIAANS_LyingPosCorrection_UpdateAttitudeMode](EMIAANS_LyingPosCorrection_UpdateAttitudeMode.md).

### AttitudeBlendIn


<!-- auto-summary:fields:AttitudeBlendIn -->

> **Summary.** Numeric value for attitude blend in.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttitudeBlendIn;
```

### AttitudeBlendOut


<!-- auto-summary:fields:AttitudeBlendOut -->

> **Summary.** Numeric value for attitude blend out.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttitudeBlendOut;
```
