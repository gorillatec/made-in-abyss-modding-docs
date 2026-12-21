# UMIAAN_PlayParticleEffect

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for an play particle effect.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAN_PlayParticleEffect">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAN_PlayParticleEffect : public UAnimNotify_PlayParticleEffect
```

## Inheritance and interfaces

- `UAnimNotify_PlayParticleEffect` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### HideByDistance


<!-- auto-summary:fields:HideByDistance -->

> **Summary.** Spatial limit or size for hide by distance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float HideByDistance;
```

### HideByMaps


<!-- auto-summary:fields:HideByMaps -->

> **Summary.** Collection of hide by maps values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> HideByMaps;
```

### IDTag


<!-- auto-summary:fields:IDTag -->

> **Summary.** Stored identifier tag value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName IDTag;
```

### OverrideLocationOffsets


<!-- auto-summary:fields:OverrideLocationOffsets -->

> **Summary.** Collection of override location offsets values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPlayParticleEffect_OverrideLocationOffset> OverrideLocationOffsets;
```

Connected types: [FMIAPlayParticleEffect_OverrideLocationOffset](MIAPlayParticleEffect_OverrideLocationOffset.md).

### OverrideRotationOffsets


<!-- auto-summary:fields:OverrideRotationOffsets -->

> **Summary.** Collection of override rotation offsets values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPlayParticleEffect_OverrideRotationOffset> OverrideRotationOffsets;
```

Connected types: [FMIAPlayParticleEffect_OverrideRotationOffset](MIAPlayParticleEffect_OverrideRotationOffset.md).

### OverrideScales


<!-- auto-summary:fields:OverrideScales -->

> **Summary.** Collection of override scales values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPlayParticleEffect_OverrideScale> OverrideScales;
```

Connected types: [FMIAPlayParticleEffect_OverrideScale](MIAPlayParticleEffect_OverrideScale.md).
