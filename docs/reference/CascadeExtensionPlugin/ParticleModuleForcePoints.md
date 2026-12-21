# UParticleModuleForcePoints

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Applies configured or provider-supplied forces at particle locations.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.ParticleModuleForcePoints">Open this type in the interactive class reference</a>

```cpp
class UParticleModuleForcePoints : public UAbstractParticleModule
```

## Inheritance and interfaces

- [UAbstractParticleModule](AbstractParticleModule.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Intensity


<!-- auto-summary:fields:Intensity -->

> **Summary.** Overall strength of the force points.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Intensity;
```

### Points


<!-- auto-summary:fields:Points -->

> **Summary.** Configured force-point positions.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FVector> Points;
```

### SeparationDistanceWeight


<!-- auto-summary:fields:SeparationDistanceWeight -->

> **Summary.** Distance curve used for particle separation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TEnumAsByte<EDistanceWeight::Type> SeparationDistanceWeight;
```

Connected types: [Type](ESpaceAxis.md).

### DistanceScale


<!-- auto-summary:fields:DistanceScale -->

> **Summary.** Scale applied to distance-weight calculations.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DistanceScale;
```

### DynamicForcePointProviderName


<!-- auto-summary:fields:DynamicForcePointProviderName -->

> **Summary.** Named provider supplying force points at runtime.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName DynamicForcePointProviderName;
```
