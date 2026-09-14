# UMIAANS_Seeker_LyingPosCorrection

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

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

Header line 11 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAANS_LyingPosCorrection_UpdateAttitudeMode UpdateAttitudeMode;
```

Connected types: [EMIAANS_LyingPosCorrection_UpdateAttitudeMode](EMIAANS_LyingPosCorrection_UpdateAttitudeMode.md).

### AttitudeBlendIn

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttitudeBlendIn;
```

### AttitudeBlendOut

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AttitudeBlendOut;
```
