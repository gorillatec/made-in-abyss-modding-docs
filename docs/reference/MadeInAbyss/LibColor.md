# ULibColor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.LibColor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API ULibColor : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [LinearColorToLabColor](#fn-linearcolortolabcolor) | pure; static |
| [LerpLabColorToLinearColor](#fn-lerplabcolortolinearcolor) | pure; static |
| [LerpColorUsingLab](#fn-lerpcolorusinglab) | pure; static |
| [LabColorToLinearColor](#fn-labcolortolinearcolor) | pure; static |

<a id="fn-linearcolortolabcolor"></a>
### LinearColorToLabColor

Header line 14 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FLabColor LinearColorToLabColor(const FLinearColor& InColor);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InColor` | Input | `const FLinearColor&` | — |
| Return value | Output | `FLabColor` | [FLabColor](LabColor.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-lerplabcolortolinearcolor"></a>
### LerpLabColorToLinearColor

Header line 17 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FLinearColor LerpLabColorToLinearColor(const FLabColor& A, const FLabColor& B, float Alpha);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `A` | Input | `const FLabColor&` | [FLabColor](LabColor.md) |
| `B` | Input | `const FLabColor&` | [FLabColor](LabColor.md) |
| `Alpha` | Input | `float` | — |
| Return value | Output | `FLinearColor` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-lerpcolorusinglab"></a>
### LerpColorUsingLab

Header line 20 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FLinearColor LerpColorUsingLab(const FLinearColor& A, const FLinearColor& B, float Alpha);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `A` | Input | `const FLinearColor&` | — |
| `B` | Input | `const FLinearColor&` | — |
| `Alpha` | Input | `float` | — |
| Return value | Output | `FLinearColor` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-labcolortolinearcolor"></a>
### LabColorToLinearColor

Header line 23 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FLinearColor LabColorToLinearColor(const FLabColor& InLab);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InLab` | Input | `const FLabColor&` | [FLabColor](LabColor.md) |
| Return value | Output | `FLinearColor` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
