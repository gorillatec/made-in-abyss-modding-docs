# ULibMovement

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides reusable lib movement helper functions; extends blueprint function library.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.LibMovement">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API ULibMovement : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [TurnYourButt2D](#fn-turnyourbutt2d) | callable; static; world context |
| [TargetIsCircleInside](#fn-targetiscircleinside) | callable; static; world context |
| [RInterpToVector2D](#fn-rinterptovector2d) | callable; static; world context |
| [RInterpToActor2D](#fn-rinterptoactor2d) | callable; static; world context |
| [GetNavMeshLocation](#fn-getnavmeshlocation) | callable; static; world context |
| [GetLookAtTransform](#fn-getlookattransform) | callable; static |
| [GetLookAtTarget](#fn-getlookattarget) | callable; static |
| [GetDistanceToTarget](#fn-getdistancetotarget) | callable; static |
| [CheckConeAndDistance](#fn-checkconeanddistance) | callable; static |

<a id="fn-turnyourbutt2d"></a>
### TurnYourButt2D


<!-- auto-summary:methods:TurnYourButt2D -->

> **Summary.** Handles turn your butt 2 d.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static void TurnYourButt2D(const UObject* WorldContext, float& OutAbsYaw, AActor* MyActor, const AActor* TargetActor, float InterpSpeed);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `OutAbsYaw` | Output reference | `float&` | — |
| `MyActor` | Input | `AActor*` | — |
| `TargetActor` | Input | `const AActor*` | — |
| `InterpSpeed` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-targetiscircleinside"></a>
### TargetIsCircleInside


<!-- auto-summary:methods:TargetIsCircleInside -->

> **Summary.** Checks whether the target lies inside a circular area.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static bool TargetIsCircleInside(const UObject* WorldContext, const TSubclassOf<AActor> ActorClass, const FGameplayTagContainer TagContainer, FVector Center, float Radius);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `ActorClass` | Input | `const TSubclassOf<AActor>` | — |
| `TagContainer` | Input | `const FGameplayTagContainer` | — |
| `Center` | Input | `FVector` | — |
| `Radius` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-rinterptovector2d"></a>
### RInterpToVector2D


<!-- auto-summary:methods:RInterpToVector2D -->

> **Summary.** Handles r interp to vector 2 d.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static void RInterpToVector2D(const UObject* WorldContext, float& OutAbsYaw, float& OutYaw, AActor* MyActor, FVector TargetLocation, float InterpSpeed);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `OutAbsYaw` | Output reference | `float&` | — |
| `OutYaw` | Output reference | `float&` | — |
| `MyActor` | Input | `AActor*` | — |
| `TargetLocation` | Input | `FVector` | — |
| `InterpSpeed` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-rinterptoactor2d"></a>
### RInterpToActor2D


<!-- auto-summary:methods:RInterpToActor2D -->

> **Summary.** Handles r interp to actor 2 d.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static void RInterpToActor2D(const UObject* WorldContext, float& OutAbsYaw, float& OutYaw, AActor* MyActor, const AActor* TargetActor, float InterpSpeed);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `OutAbsYaw` | Output reference | `float&` | — |
| `OutYaw` | Output reference | `float&` | — |
| `MyActor` | Input | `AActor*` | — |
| `TargetActor` | Input | `const AActor*` | — |
| `InterpSpeed` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getnavmeshlocation"></a>
### GetNavMeshLocation


<!-- auto-summary:methods:GetNavMeshLocation -->

> **Summary.** Writes the result pin, result pin.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static FVector GetNavMeshLocation(const UObject* WorldContext, EMIAErrorCodeEnum& OutPin, const AActor* Actor, FVector TargetLocation);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `OutPin` | Output reference | `EMIAErrorCodeEnum&` | [EMIAErrorCodeEnum](EMIAErrorCodeEnum.md) |
| `Actor` | Input | `const AActor*` | — |
| `TargetLocation` | Input | `FVector` | — |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlookattransform"></a>
### GetLookAtTransform


<!-- auto-summary:methods:GetLookAtTransform -->

> **Summary.** Writes the out transform.

```cpp
UFUNCTION(BlueprintCallable)
static void GetLookAtTransform(FTransform& OutTransform, FVector StartLocation, FVector TargetLocation);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutTransform` | Output reference | `FTransform&` | — |
| `StartLocation` | Input | `FVector` | — |
| `TargetLocation` | Input | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlookattarget"></a>
### GetLookAtTarget


<!-- auto-summary:methods:GetLookAtTarget -->

> **Summary.** Clamp the reported distance only for positive limits.

```cpp
UFUNCTION(BlueprintCallable)
static bool GetLookAtTarget(FVector& LookAtVector, FVector& TargetLocation, float& Distance, const AActor* CenterActor, const AActor* TargetActor, float DistanceLimit);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `LookAtVector` | Output reference | `FVector&` | — |
| `TargetLocation` | Output reference | `FVector&` | — |
| `Distance` | Output reference | `float&` | — |
| `CenterActor` | Input | `const AActor*` | — |
| `TargetActor` | Input | `const AActor*` | — |
| `DistanceLimit` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdistancetotarget"></a>
### GetDistanceToTarget


<!-- auto-summary:methods:GetDistanceToTarget -->

> **Summary.** Returns distance to target.

```cpp
UFUNCTION(BlueprintCallable)
static float GetDistanceToTarget(const ACharacter* MyActor, const ACharacter* TargetActor, const bool bIncludeCapsuleRadius, const bool bDistance2D, const float ForwardOffset);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MyActor` | Input | `const ACharacter*` | — |
| `TargetActor` | Input | `const ACharacter*` | — |
| `bIncludeCapsuleRadius` | Input | `const bool` | — |
| `bDistance2D` | Input | `const bool` | — |
| `ForwardOffset` | Input | `const float` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkconeanddistance"></a>
### CheckConeAndDistance


<!-- auto-summary:methods:CheckConeAndDistance -->

> **Summary.** Checks cone and distance.

```cpp
UFUNCTION(BlueprintCallable)
static void CheckConeAndDistance(EMIAErrorCodeEnum& OutPin, float& Distance, float& Angle, const AActor* CenterActor, const AActor* TargetActor, float DistanceMin, float DistanceMax, float HalfAngle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIAErrorCodeEnum&` | [EMIAErrorCodeEnum](EMIAErrorCodeEnum.md) |
| `Distance` | Output reference | `float&` | — |
| `Angle` | Output reference | `float&` | — |
| `CenterActor` | Input | `const AActor*` | — |
| `TargetActor` | Input | `const AActor*` | — |
| `DistanceMin` | Input | `float` | — |
| `DistanceMax` | Input | `float` | — |
| `HalfAngle` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
