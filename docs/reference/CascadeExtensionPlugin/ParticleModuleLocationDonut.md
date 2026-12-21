# UParticleModuleLocationDonut

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Spawns particles in a flat or volumetric donut region.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.ParticleModuleLocationDonut">Open this type in the interactive class reference</a>

```cpp
class UParticleModuleLocationDonut : public UAbstractParticleModule
```

## Inheritance and interfaces

- [UAbstractParticleModule](AbstractParticleModule.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Center


<!-- auto-summary:fields:Center -->

> **Summary.** Center of the donut-shaped spawn region.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Center;
```

### MinRadius


<!-- auto-summary:fields:MinRadius -->

> **Summary.** Inner radius excluded from spawning.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MinRadius;
```

### MaxRadius


<!-- auto-summary:fields:MaxRadius -->

> **Summary.** Outer radius of the spawn region.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxRadius;
```

### SurfaceOnly


<!-- auto-summary:fields:SurfaceOnly -->

> **Summary.** Spawns on the donut surface instead of its volume.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool SurfaceOnly;
```

### IsFlat


<!-- auto-summary:fields:IsFlat -->

> **Summary.** Restricts positions to a flat ring.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsFlat;
```
