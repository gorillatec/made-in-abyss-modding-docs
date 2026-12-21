# UMIAGimmickFunctionLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGimmickFunctionLibrary">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGimmickFunctionLibrary : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetGimmickLockRotation](#fn-setgimmicklockrotation) | callable; static |
| [SetGimmickLockPosition](#fn-setgimmicklockposition) | callable; static |
| [GetNorthVector](#fn-getnorthvector) | callable; static; world context |
| [GetGimmicksToMark](#fn-getgimmickstomark) | callable; static; world context |
| [GetGimmicksForHeightMap](#fn-getgimmicksforheightmap) | callable; static; world context |
| [GetGimmicksForDetailMap](#fn-getgimmicksfordetailmap) | callable; static; world context |
| [AddGimmick](#fn-addgimmick) | callable; static; world context |

<a id="fn-setgimmicklockrotation"></a>
### SetGimmickLockRotation

Header line 17 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetGimmickLockRotation(UPrimitiveComponent* Component, bool bX, bool bY, bool bZ);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Component` | Input | `UPrimitiveComponent*` | — |
| `bX` | Input | `bool` | — |
| `bY` | Input | `bool` | — |
| `bZ` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setgimmicklockposition"></a>
### SetGimmickLockPosition

Header line 20 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetGimmickLockPosition(UPrimitiveComponent* Component, bool bX, bool bY, bool bZ);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Component` | Input | `UPrimitiveComponent*` | — |
| `bX` | Input | `bool` | — |
| `bY` | Input | `bool` | — |
| `bZ` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getnorthvector"></a>
### GetNorthVector

Header line 23 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static FVector GetNorthVector(const UObject* WorldContextObject, FVector TargetLocation, FVector DefaultNorthVector);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `TargetLocation` | Input | `FVector` | — |
| `DefaultNorthVector` | Input | `FVector` | — |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getgimmickstomark"></a>
### GetGimmicksToMark

Header line 26 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void GetGimmicksToMark(const UObject* WorldContextObject, TArray<AMIAGimmickBase*>& Gimmicks);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `Gimmicks` | Output reference | `TArray<AMIAGimmickBase*>&` | [AMIAGimmickBase](MIAGimmickBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getgimmicksforheightmap"></a>
### GetGimmicksForHeightMap

Header line 29 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void GetGimmicksForHeightMap(const UObject* WorldContextObject, TArray<AMIAGimmickBase*>& Gimmicks);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `Gimmicks` | Output reference | `TArray<AMIAGimmickBase*>&` | [AMIAGimmickBase](MIAGimmickBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getgimmicksfordetailmap"></a>
### GetGimmicksForDetailMap

Header line 32 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void GetGimmicksForDetailMap(const UObject* WorldContextObject, TArray<AMIAGimmickBase*>& Gimmicks);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `Gimmicks` | Output reference | `TArray<AMIAGimmickBase*>&` | [AMIAGimmickBase](MIAGimmickBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addgimmick"></a>
### AddGimmick

Header line 35 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void AddGimmick(const UObject* WorldContextObject, AMIAGimmickBase* Gimmick, bool bImmediate);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `Gimmick` | Input | `AMIAGimmickBase*` | [AMIAGimmickBase](MIAGimmickBase.md) |
| `bImmediate` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
