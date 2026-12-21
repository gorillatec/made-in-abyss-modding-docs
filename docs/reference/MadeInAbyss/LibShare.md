# ULibShare

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.LibShare">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API ULibShare : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [EnableScreenShot](#fn-enablescreenshot) | callable; static |
| [EnableRecording](#fn-enablerecording) | callable; static |
| [EnableLiveStreaming](#fn-enablelivestreaming) | callable; static |

<a id="fn-enablescreenshot"></a>
### EnableScreenShot

Header line 12 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void EnableScreenShot(const bool flag);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `flag` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enablerecording"></a>
### EnableRecording

Header line 15 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void EnableRecording(const bool flag);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `flag` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enablelivestreaming"></a>
### EnableLiveStreaming

Header line 18 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void EnableLiveStreaming(const bool flag);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `flag` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
