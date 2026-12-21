# ULibCollision

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides reusable lib collision helper functions; extends blueprint function library.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.LibCollision">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API ULibCollision : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SphereExplosionHitCheck](#fn-sphereexplosionhitcheck) | callable; static; world context |
| [SetShapeCollisionEnabled](#fn-setshapecollisionenabled) | callable; static |
| [RingExplosionHitCheck](#fn-ringexplosionhitcheck) | callable; static; world context |
| [GetSurfaceTypeFromLocation](#fn-getsurfacetypefromlocation) | callable; static; world context |
| [GetSurfaceTypeFrom2Points](#fn-getsurfacetypefrom2points) | callable; static; world context |
| [GetSurfaceType](#fn-getsurfacetype) | callable; static; world context |
| [ApplyExplosionPointDamage](#fn-applyexplosionpointdamage) | callable; static; world context |

<a id="fn-sphereexplosionhitcheck"></a>
### SphereExplosionHitCheck


<!-- auto-summary:methods:SphereExplosionHitCheck -->

> **Summary.** Handles sphere explosion hit check.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static void SphereExplosionHitCheck(const UObject* WorldContext, TArray<AActor*>& OutActors, const FGameplayTagContainer TagContainer, FVector Center, float RadiusMin, float RadiusMax);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `OutActors` | Output reference | `TArray<AActor*>&` | — |
| `TagContainer` | Input | `const FGameplayTagContainer` | — |
| `Center` | Input | `FVector` | — |
| `RadiusMin` | Input | `float` | — |
| `RadiusMax` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setshapecollisionenabled"></a>
### SetShapeCollisionEnabled


<!-- auto-summary:methods:SetShapeCollisionEnabled -->

> **Summary.** Sets shape collision enabled.

```cpp
UFUNCTION(BlueprintCallable)
static void SetShapeCollisionEnabled(AActor* Actor, FName TagName, bool bEnable);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| `TagName` | Input | `FName` | — |
| `bEnable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ringexplosionhitcheck"></a>
### RingExplosionHitCheck


<!-- auto-summary:methods:RingExplosionHitCheck -->

> **Summary.** Handles ring explosion hit check.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static void RingExplosionHitCheck(const UObject* WorldContext, TArray<AActor*>& OutActors, const FGameplayTagContainer TagContainer, FVector Center, float RadiusMin, float RadiusMax, float Height, float RotationYaw, float Angle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `OutActors` | Output reference | `TArray<AActor*>&` | — |
| `TagContainer` | Input | `const FGameplayTagContainer` | — |
| `Center` | Input | `FVector` | — |
| `RadiusMin` | Input | `float` | — |
| `RadiusMax` | Input | `float` | — |
| `Height` | Input | `float` | — |
| `RotationYaw` | Input | `float` | — |
| `Angle` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsurfacetypefromlocation"></a>
### GetSurfaceTypeFromLocation


<!-- auto-summary:methods:GetSurfaceTypeFromLocation -->

> **Summary.** Visibility trace extends 50 units above and below the point.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static int32 GetSurfaceTypeFromLocation(const UObject* WorldContext, const FVector Location, const AActor* Actor);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `Location` | Input | `const FVector` | — |
| `Actor` | Input | `const AActor*` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsurfacetypefrom2points"></a>
### GetSurfaceTypeFrom2Points


<!-- auto-summary:methods:GetSurfaceTypeFrom2Points -->

> **Summary.** Returns index none.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static int32 GetSurfaceTypeFrom2Points(const UObject* WorldContext, const FVector StartLocation, const FVector EndLocation);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `StartLocation` | Input | `const FVector` | — |
| `EndLocation` | Input | `const FVector` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsurfacetype"></a>
### GetSurfaceType


<!-- auto-summary:methods:GetSurfaceType -->

> **Summary.** Returns surface type.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static int32 GetSurfaceType(const UObject* WorldContext, const AActor* Actor);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `Actor` | Input | `const AActor*` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-applyexplosionpointdamage"></a>
### ApplyExplosionPointDamage


<!-- auto-summary:methods:ApplyExplosionPointDamage -->

> **Summary.** Applies explosion point damage.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static void ApplyExplosionPointDamage(const UObject* WorldContext, AActor* Actor, AActor* Target, const float Damage, const FVector Position, const float Height);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `Actor` | Input | `AActor*` | — |
| `Target` | Input | `AActor*` | — |
| `Damage` | Input | `const float` | — |
| `Position` | Input | `const FVector` | — |
| `Height` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
