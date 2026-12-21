# UParticleModuleCustomData

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Copies selected color, transform, size and velocity values from a named provider.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.ParticleModuleCustomData">Open this type in the interactive class reference</a>

```cpp
class UParticleModuleCustomData : public UAbstractParticleModule
```

## Inheritance and interfaces

- [UAbstractParticleModule](AbstractParticleModule.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### DataProviderParameterName


<!-- auto-summary:fields:DataProviderParameterName -->

> **Summary.** Named parameter on the custom particle-data provider.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName DataProviderParameterName;
```

### UpdatedSpawnedParticles


<!-- auto-summary:fields:UpdatedSpawnedParticles -->

> **Summary.** Copies provider values to newly spawned particles.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UpdatedSpawnedParticles;
```

### UpdatedTickedParticles


<!-- auto-summary:fields:UpdatedTickedParticles -->

> **Summary.** Refreshes existing particle values from the provider.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UpdatedTickedParticles;
```

### UseLocationFromProvider


<!-- auto-summary:fields:UseLocationFromProvider -->

> **Summary.** Copies particle position from the provider.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UseLocationFromProvider;
```

### UseVelocityFromProvider


<!-- auto-summary:fields:UseVelocityFromProvider -->

> **Summary.** Copies particle velocity from the provider.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UseVelocityFromProvider;
```

### UseSizeFromProvider


<!-- auto-summary:fields:UseSizeFromProvider -->

> **Summary.** Copies particle size from the provider.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UseSizeFromProvider;
```

### UseColorFromProvider


<!-- auto-summary:fields:UseColorFromProvider -->

> **Summary.** Copies particle color from the provider.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UseColorFromProvider;
```

### UseRotationFromProvider


<!-- auto-summary:fields:UseRotationFromProvider -->

> **Summary.** Copies particle rotation from the provider.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UseRotationFromProvider;
```

### UseRotationRateFromProvider


<!-- auto-summary:fields:UseRotationRateFromProvider -->

> **Summary.** Copies particle rotation speed from the provider.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UseRotationRateFromProvider;
```
