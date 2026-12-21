# UParticleModuleSwarmMovement

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Steers particles using alignment, cohesion, separation and target weights.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.ParticleModuleSwarmMovement">Open this type in the interactive class reference</a>

```cpp
class UParticleModuleSwarmMovement : public UAbstractParticleModule
```

## Inheritance and interfaces

- [UAbstractParticleModule](AbstractParticleModule.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### PerceptionRadius


<!-- auto-summary:fields:PerceptionRadius -->

> **Summary.** Distance within which swarm neighbors are detected.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PerceptionRadius;
```

### MaxAcceleration


<!-- auto-summary:fields:MaxAcceleration -->

> **Summary.** Maximum steering acceleration.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxAcceleration;
```

### MaxVelocity


<!-- auto-summary:fields:MaxVelocity -->

> **Summary.** Maximum particle speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxVelocity;
```

### SeparationWeight


<!-- auto-summary:fields:SeparationWeight -->

> **Summary.** Strength of repulsion from nearby particles.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SeparationWeight;
```

### AlignmentWeight


<!-- auto-summary:fields:AlignmentWeight -->

> **Summary.** Strength of matching nearby particle direction.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AlignmentWeight;
```

### CohesionWeight


<!-- auto-summary:fields:CohesionWeight -->

> **Summary.** Strength of steering toward neighboring particles.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CohesionWeight;
```

### BlindspotAngleDeg


<!-- auto-summary:fields:BlindspotAngleDeg -->

> **Summary.** Angle excluded from neighbor detection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BlindspotAngleDeg;
```

### SeparationDistanceWeight


<!-- auto-summary:fields:SeparationDistanceWeight -->

> **Summary.** Distance curve weighting particle separation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TEnumAsByte<EDistanceWeight::Type> SeparationDistanceWeight;
```

Connected types: [Type](ESpaceAxis.md).

### SteeringTargets


<!-- auto-summary:fields:SteeringTargets -->

> **Summary.** Configured steering-point positions.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FVector> SteeringTargets;
```

### SteeringWeight


<!-- auto-summary:fields:SteeringWeight -->

> **Summary.** Strength of steering toward target points.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SteeringWeight;
```

### SteeringTargetDistanceWeight


<!-- auto-summary:fields:SteeringTargetDistanceWeight -->

> **Summary.** Distance curve weighting steering targets.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TEnumAsByte<EDistanceWeight::Type> SteeringTargetDistanceWeight;
```

Connected types: [Type](ESpaceAxis.md).

### DynamicSteeringPointProviderName


<!-- auto-summary:fields:DynamicSteeringPointProviderName -->

> **Summary.** Named provider supplying live steering targets.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName DynamicSteeringPointProviderName;
```
