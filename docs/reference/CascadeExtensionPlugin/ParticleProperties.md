# FParticleProperties

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Particle color, position, identity, age, rotation, size and velocity passed through providers.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.ParticleProperties">Open this type in the interactive class reference</a>

```cpp
struct CASCADEEXTENSIONPLUGIN_API FParticleProperties
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ParticleId


<!-- auto-summary:fields:ParticleId -->

> **Summary.** Identifier of this particle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ParticleId;
```

### RelativeTime


<!-- auto-summary:fields:RelativeTime -->

> **Summary.** Normalized particle lifetime.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RelativeTime;
```

### Location


<!-- auto-summary:fields:Location -->

> **Summary.** Current particle position.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Location;
```

### Velocity


<!-- auto-summary:fields:Velocity -->

> **Summary.** Current particle velocity.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Velocity;
```

### Size


<!-- auto-summary:fields:Size -->

> **Summary.** Current particle dimensions.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Size;
```

### Color


<!-- auto-summary:fields:Color -->

> **Summary.** Current particle color.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FLinearColor Color;
```

### Rotation


<!-- auto-summary:fields:Rotation -->

> **Summary.** Current particle angle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Rotation;
```

### RotationRate


<!-- auto-summary:fields:RotationRate -->

> **Summary.** Particle angular velocity.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RotationRate;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UParticleDataProvider](ParticleDataProvider.md) | Input | [SpawnParticle / currentParticleProperties](ParticleDataProvider.md#fn-spawnparticle) |
| [UParticleDataProvider](ParticleDataProvider.md) | Input | [UpdateParticle / currentParticleProperties](ParticleDataProvider.md#fn-updateparticle) |
| [UParticleDataProvider](ParticleDataProvider.md) | returns | [SpawnParticle](ParticleDataProvider.md#fn-spawnparticle) |
| [UParticleDataProvider](ParticleDataProvider.md) | returns | [UpdateParticle](ParticleDataProvider.md#fn-updateparticle) |
