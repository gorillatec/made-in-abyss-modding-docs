# UParticleModuleLocationSpiral

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Places particles along an adjustable elliptical spiral.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.ParticleModuleLocationSpiral">Open this type in the interactive class reference</a>

```cpp
class UParticleModuleLocationSpiral : public UAbstractParticleModule
```

## Inheritance and interfaces

- [UAbstractParticleModule](AbstractParticleModule.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### StartLocation


<!-- auto-summary:fields:StartLocation -->

> **Summary.** Starting offset of the spiral.

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
FRawDistributionVector StartLocation;
```

### Radius


<!-- auto-summary:fields:Radius -->

> **Summary.** Distribution for spiral radius.

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
FRawDistributionFloat Radius;
```

### DeltaAngle


<!-- auto-summary:fields:DeltaAngle -->

> **Summary.** Angular step between spiral points.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DeltaAngle;
```

### EllipseA


<!-- auto-summary:fields:EllipseA -->

> **Summary.** First horizontal ellipse radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float EllipseA;
```

### EllipseB


<!-- auto-summary:fields:EllipseB -->

> **Summary.** Second horizontal ellipse radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float EllipseB;
```

### DiscHeight


<!-- auto-summary:fields:DiscHeight -->

> **Summary.** Distribution for vertical spiral height.

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
FRawDistributionFloat DiscHeight;
```

### FalloffFactor


<!-- auto-summary:fields:FalloffFactor -->

> **Summary.** Strength of radial falloff.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FalloffFactor;
```
