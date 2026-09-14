# ULibLoadingScreen

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · LoadingScreen** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
class LOADINGSCREEN_API ULibLoadingScreen : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StopLoadingScreen](#fn-stoploadingscreen) | callable; static |
| [PlayLoadingScreen](#fn-playloadingscreen) | callable; static |

<a id="fn-stoploadingscreen"></a>
### StopLoadingScreen

Header line 12 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void StopLoadingScreen();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playloadingscreen"></a>
### PlayLoadingScreen

Header line 15 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void PlayLoadingScreen(const bool bPlayUntilStopped, const float PlayTime);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bPlayUntilStopped` | Input | `const bool` | — |
| `PlayTime` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
