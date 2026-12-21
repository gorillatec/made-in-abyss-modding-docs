# UParticleModuleDecalComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Creates particle decals with configured material, rotation, scale and sort order.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.ParticleModuleDecalComponent">Open this type in the interactive class reference</a>

```cpp
class UParticleModuleDecalComponent : public UAbstractParticleModule
```

## Inheritance and interfaces

- [UAbstractParticleModule](AbstractParticleModule.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### DecalMaterials


<!-- auto-summary:fields:DecalMaterials -->

> **Summary.** Materials available to spawned decals.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UMaterialInterface*> DecalMaterials;
```

### DecalScale


<!-- auto-summary:fields:DecalScale -->

> **Summary.** Distribution of decal scales.

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
FRawDistributionVector DecalScale;
```

### ScaleWithParticleSize


<!-- auto-summary:fields:ScaleWithParticleSize -->

> **Summary.** Scales the decal from particle size.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool ScaleWithParticleSize;
```

### DecalRotation


<!-- auto-summary:fields:DecalRotation -->

> **Summary.** Distribution of decal rotations.

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
FRawDistributionVector DecalRotation;
```

### RotateToParticleVelocity


<!-- auto-summary:fields:RotateToParticleVelocity -->

> **Summary.** Aligns decal rotation to particle travel.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool RotateToParticleVelocity;
```

### SortOrder


<!-- auto-summary:fields:SortOrder -->

> **Summary.** Draw order assigned to spawned decals.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SortOrder;
```

### OptimizeDecalComponentUsage


<!-- auto-summary:fields:OptimizeDecalComponentUsage -->

> **Summary.** Enables decal-component reuse optimization.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool OptimizeDecalComponentUsage;
```

### MaterialColorParameter


<!-- auto-summary:fields:MaterialColorParameter -->

> **Summary.** Material parameter name receiving particle color.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName MaterialColorParameter;
```
