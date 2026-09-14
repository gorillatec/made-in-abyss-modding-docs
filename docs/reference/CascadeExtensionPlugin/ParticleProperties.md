# FParticleProperties

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · CascadeExtensionPlugin** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
struct CASCADEEXTENSIONPLUGIN_API FParticleProperties
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ParticleId

Header line 11 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ParticleId;
```

### RelativeTime

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RelativeTime;
```

### Location

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Location;
```

### Velocity

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Velocity;
```

### Size

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Size;
```

### Color

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FLinearColor Color;
```

### Rotation

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Rotation;
```

### RotationRate

Header line 32 · C++ `public` · read/write in Blueprint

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
