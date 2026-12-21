# UParticleModuleColorTexture

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Maps particle color or alpha from a texture within configured bounds.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.ParticleModuleColorTexture">Open this type in the interactive class reference</a>

```cpp
class UParticleModuleColorTexture : public UAbstractParticleModule
```

## Inheritance and interfaces

- [UAbstractParticleModule](AbstractParticleModule.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ColorIndexTexture


<!-- auto-summary:fields:ColorIndexTexture -->

> **Summary.** Texture sampled to choose particle color or alpha.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UTexture2D* ColorIndexTexture;
```

### UpdateWithTick


<!-- auto-summary:fields:UpdateWithTick -->

> **Summary.** Refreshes texture mapping each tick.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UpdateWithTick;
```

### MapBounds


<!-- auto-summary:fields:MapBounds -->

> **Summary.** World-space area mapped to the texture.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FBox MapBounds;
```

### ParticleAxisToTextureX


<!-- auto-summary:fields:ParticleAxisToTextureX -->

> **Summary.** Axis mapped to texture X.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TEnumAsByte<ESpaceAxis::Type> ParticleAxisToTextureX;
```

Connected types: [Type](ESpaceAxis.md).

### ParticleAxisToTextureY


<!-- auto-summary:fields:ParticleAxisToTextureY -->

> **Summary.** Axis mapped to texture Y.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TEnumAsByte<ESpaceAxis::Type> ParticleAxisToTextureY;
```

Connected types: [Type](ESpaceAxis.md).

### Intensity


<!-- auto-summary:fields:Intensity -->

> **Summary.** Strength of the texture effect.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Intensity;
```

### UseTextureAlpha


<!-- auto-summary:fields:UseTextureAlpha -->

> **Summary.** Applies sampled texture alpha to particles.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UseTextureAlpha;
```
