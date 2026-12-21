# UParticleModuleLocationHeightmap

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Places particles using texture heights across configured bounds.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.ParticleModuleLocationHeightmap">Open this type in the interactive class reference</a>

```cpp
class UParticleModuleLocationHeightmap : public UAbstractParticleModule
```

## Inheritance and interfaces

- [UAbstractParticleModule](AbstractParticleModule.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### HeightmapTexture


<!-- auto-summary:fields:HeightmapTexture -->

> **Summary.** Texture whose samples determine spawn height.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UTexture2D* HeightmapTexture;
```

### UpdateWithTick


<!-- auto-summary:fields:UpdateWithTick -->

> **Summary.** Refreshes positions from the heightmap each tick.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool UpdateWithTick;
```

### SmoothUpdate


<!-- auto-summary:fields:SmoothUpdate -->

> **Summary.** Smooths changes in heightmap-driven positions.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool SmoothUpdate;
```

### MapBounds


<!-- auto-summary:fields:MapBounds -->

> **Summary.** World-space area covered by the heightmap.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FBox MapBounds;
```

### Intensity


<!-- auto-summary:fields:Intensity -->

> **Summary.** Scale applied to sampled height.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Intensity;
```
