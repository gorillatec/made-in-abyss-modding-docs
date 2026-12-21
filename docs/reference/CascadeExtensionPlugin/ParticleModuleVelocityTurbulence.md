# UParticleModuleVelocityTurbulence

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds turbulent acceleration to particle velocity.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.ParticleModuleVelocityTurbulence">Open this type in the interactive class reference</a>

```cpp
class UParticleModuleVelocityTurbulence : public UAbstractParticleModule
```

## Inheritance and interfaces

- [UAbstractParticleModule](AbstractParticleModule.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Intensity


<!-- auto-summary:fields:Intensity -->

> **Summary.** Turbulence direction and strength.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Intensity;
```

### LengthScale


<!-- auto-summary:fields:LengthScale -->

> **Summary.** Spatial scale of turbulence changes.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LengthScale;
```

### Tightness


<!-- auto-summary:fields:Tightness -->

> **Summary.** How quickly turbulent forces vary over space.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Tightness;
```

### MaxAcceleration


<!-- auto-summary:fields:MaxAcceleration -->

> **Summary.** Maximum turbulence acceleration.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxAcceleration;
```

### MaxVelocity


<!-- auto-summary:fields:MaxVelocity -->

> **Summary.** Maximum speed after turbulence.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxVelocity;
```
