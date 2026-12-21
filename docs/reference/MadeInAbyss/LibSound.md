# ULibSound

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.LibSound">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API ULibSound : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StopBgm](#fn-stopbgm) | callable; static |
| [StopActionVoice](#fn-stopactionvoice) | callable; static; world context |
| [PlaySystemSe](#fn-playsystemse) | callable; static |
| [PlayReactionVoice](#fn-playreactionvoice) | callable; static; world context |
| [PlayBgm](#fn-playbgm) | callable; static |
| [PlayActionVoice](#fn-playactionvoice) | callable; static; world context |
| [PlayActionSe](#fn-playactionse) | callable; static |

<a id="fn-stopbgm"></a>
### StopBgm

Header line 19 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void StopBgm(const float FadeSpeed, const int32 Handle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `FadeSpeed` | Input | `const float` | — |
| `Handle` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stopactionvoice"></a>
### StopActionVoice

Header line 22 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static void StopActionVoice(const UObject* WorldContext);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playsystemse"></a>
### PlaySystemSe

Header line 25 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static UAudioComponent* PlaySystemSe(ESystemSeKind Kind);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `ESystemSeKind` | [ESystemSeKind](ESystemSeKind.md) |
| Return value | Output | `UAudioComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playreactionvoice"></a>
### PlayReactionVoice

Header line 28 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static void PlayReactionVoice(const UObject* WorldContext, const ESupporterVoiceKind Kind, const float Delay);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `Kind` | Input | `const ESupporterVoiceKind` | [ESupporterVoiceKind](ESupporterVoiceKind.md) |
| `Delay` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playbgm"></a>
### PlayBgm

Header line 31 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 PlayBgm(const int32 BgmNo, const float Volume, const float FadeSpeed);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BgmNo` | Input | `const int32` | — |
| `Volume` | Input | `const float` | — |
| `FadeSpeed` | Input | `const float` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playactionvoice"></a>
### PlayActionVoice

Header line 34 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static UAudioComponent* PlayActionVoice(const UObject* WorldContext, const int32 VoiceNo);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `VoiceNo` | Input | `const int32` | — |
| Return value | Output | `UAudioComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playactionse"></a>
### PlayActionSe

Header line 37 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void PlayActionSe(AActor* Actor, EActionSeKind Kind, int32 WeaponType);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| `Kind` | Input | `EActionSeKind` | [EActionSeKind](EActionSeKind.md) |
| `WeaponType` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
