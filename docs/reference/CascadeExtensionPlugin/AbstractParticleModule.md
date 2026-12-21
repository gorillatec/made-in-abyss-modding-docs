# UAbstractParticleModule

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · CascadeExtensionPlugin** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.AbstractParticleModule">Open this type in the interactive class reference</a>

```cpp
class UAbstractParticleModule : public UParticleModule
```

## Inheritance and interfaces

- `UParticleModule` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RandomSeedInfo

Header line 11 · C++ `public` · no Blueprint read/write flag

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
FParticleRandomSeedInfo RandomSeedInfo;
```

### StartDelay

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 StartDelay;
```

### MaxDuration

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MaxDuration;
```

### LoopAfter

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 LoopAfter;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UParticleModuleColorTexture](ParticleModuleColorTexture.md) | inherits | parent / interface |
| [UParticleModuleCustomData](ParticleModuleCustomData.md) | inherits | parent / interface |
| [UParticleModuleDecalComponent](ParticleModuleDecalComponent.md) | inherits | parent / interface |
| [UParticleModuleForcePoints](ParticleModuleForcePoints.md) | inherits | parent / interface |
| [UParticleModuleLocationDonut](ParticleModuleLocationDonut.md) | inherits | parent / interface |
| [UParticleModuleLocationHeightmap](ParticleModuleLocationHeightmap.md) | inherits | parent / interface |
| [UParticleModuleLocationJiggle](ParticleModuleLocationJiggle.md) | inherits | parent / interface |
| [UParticleModuleLocationMesh](ParticleModuleLocationMesh.md) | inherits | parent / interface |
| [UParticleModuleLocationSpiral](ParticleModuleLocationSpiral.md) | inherits | parent / interface |
| [UParticleModuleSizeBySpeedOverTime](ParticleModuleSizeBySpeedOverTime.md) | inherits | parent / interface |
| [UParticleModuleSortOrder](ParticleModuleSortOrder.md) | inherits | parent / interface |
| [UParticleModuleSwarmMovement](ParticleModuleSwarmMovement.md) | inherits | parent / interface |
| [UParticleModuleVelocityTurbulence](ParticleModuleVelocityTurbulence.md) | inherits | parent / interface |
