# UMIAMathLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines math library gameplay or editor data and behavior; extends blueprint function library.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMathLibrary">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAMathLibrary : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [IntersectCircleCircle](#fn-intersectcirclecircle) | callable; static |
| [IntersectCapsuleCapsule](#fn-intersectcapsulecapsule) | callable; static |

<a id="fn-intersectcirclecircle"></a>
### IntersectCircleCircle


<!-- auto-summary:methods:IntersectCircleCircle -->

> **Summary.** Performs intersect circle circle using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
static bool IntersectCircleCircle(const FVector2D& p0, float r0, const FVector2D& p1, float r1, FVector2D& out0, FVector2D& out1);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `p0` | Input | `const FVector2D&` | — |
| `r0` | Input | `float` | — |
| `p1` | Input | `const FVector2D&` | — |
| `r1` | Input | `float` | — |
| `out0` | Output reference | `FVector2D&` | — |
| `out1` | Output reference | `FVector2D&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-intersectcapsulecapsule"></a>
### IntersectCapsuleCapsule


<!-- auto-summary:methods:IntersectCapsuleCapsule -->

> **Summary.** Performs intersect capsule capsule using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
static bool IntersectCapsuleCapsule(UCapsuleComponent* capsule0, UCapsuleComponent* capsule1, FGeomResult& outResult);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `capsule0` | Input | `UCapsuleComponent*` | — |
| `capsule1` | Input | `UCapsuleComponent*` | — |
| `outResult` | Output reference | `FGeomResult&` | [FGeomResult](GeomResult.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
