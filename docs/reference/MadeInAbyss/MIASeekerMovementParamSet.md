# UMIASeekerMovementParamSet

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerMovementParamSet">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASeekerMovementParamSet : public UDataAsset
```

## Inheritance and interfaces

- `UDataAsset` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MovementSpeed

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerMovementParamSpeed MovementSpeed;
```

Connected types: [FMIASeekerMovementParamSpeed](MIASeekerMovementParamSpeed.md).

### ParamDash

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerMovementParamSkilledSpeed ParamDash;
```

Connected types: [FMIASeekerMovementParamSkilledSpeed](MIASeekerMovementParamSkilledSpeed.md).

### ParamMiddleWaist

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerMovementParamSkilledSpeed ParamMiddleWaist;
```

Connected types: [FMIASeekerMovementParamSkilledSpeed](MIASeekerMovementParamSkilledSpeed.md).

### ParamGunAim

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerMovementParamSkilledSpeed ParamGunAim;
```

Connected types: [FMIASeekerMovementParamSkilledSpeed](MIASeekerMovementParamSkilledSpeed.md).

### ParamBowAim

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerMovementParamSkilledSpeed ParamBowAim;
```

Connected types: [FMIASeekerMovementParamSkilledSpeed](MIASeekerMovementParamSkilledSpeed.md).

### ParamBowAimOffset

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerMovementParamSkilledSpeed ParamBowAimOffset;
```

Connected types: [FMIASeekerMovementParamSkilledSpeed](MIASeekerMovementParamSkilledSpeed.md).

### ClimbWall_AnimRate

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerClimbAnimRate ClimbWall_AnimRate;
```

Connected types: [FMIASeekerClimbAnimRate](MIASeekerClimbAnimRate.md).

### Rope_AnimRate

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerClimbAnimRate Rope_AnimRate;
```

Connected types: [FMIASeekerClimbAnimRate](MIASeekerClimbAnimRate.md).

### HalfHeight_MiddleWaist

Header line 38 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float HalfHeight_MiddleWaist;
```

### HalfHeight_Crouch

Header line 41 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float HalfHeight_Crouch;
```

### ParamJump

Header line 44 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASeekerMovementParamJump ParamJump;
```

Connected types: [FMIASeekerMovementParamJump](MIASeekerMovementParamJump.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIASeekerBase](MIASeekerBase.md) | property | `MovementParamSet` |
