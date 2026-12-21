# ULibFade

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides reusable lib fade helper functions; extends blueprint function library.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.LibFade">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API ULibFade : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetWhiteOut](#fn-setwhiteout) | callable; static; world context |
| [SetFadeIn](#fn-setfadein) | callable; static; world context |
| [SetBlackOut](#fn-setblackout) | callable; static; world context |
| [IsWhiteOut](#fn-iswhiteout) | pure; static; world context |
| [IsFadeOut](#fn-isfadeout) | pure; static; world context |
| [IsFaded](#fn-isfaded) | pure; static; world context |
| [IsBlackOut](#fn-isblackout) | pure; static; world context |
| [InitFade_WhiteOut](#fn-initfade_whiteout) | callable; static; world context |
| [InitFade_BlackOut](#fn-initfade_blackout) | callable; static; world context |
| [BindEndedFadeEvent](#fn-bindendedfadeevent) | callable; static; world context |

<a id="fn-setwhiteout"></a>
### SetWhiteOut


<!-- auto-summary:methods:SetWhiteOut -->

> **Summary.** Sets white out.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void SetWhiteOut(const UObject* WorldContextObject, const float Seconds);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `Seconds` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setfadein"></a>
### SetFadeIn


<!-- auto-summary:methods:SetFadeIn -->

> **Summary.** Sets fade in.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void SetFadeIn(const UObject* WorldContextObject, const float Seconds);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `Seconds` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setblackout"></a>
### SetBlackOut


<!-- auto-summary:methods:SetBlackOut -->

> **Summary.** Sets black out.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void SetBlackOut(const UObject* WorldContextObject, const float Seconds);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `Seconds` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-iswhiteout"></a>
### IsWhiteOut


<!-- auto-summary:methods:IsWhiteOut -->

> **Summary.** Reports whether white out is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
static bool IsWhiteOut(const UObject* WorldContextObject);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isfadeout"></a>
### IsFadeOut


<!-- auto-summary:methods:IsFadeOut -->

> **Summary.** Checks whether the viewport is currently fading out.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
static bool IsFadeOut(const UObject* WorldContextObject);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isfaded"></a>
### IsFaded


<!-- auto-summary:methods:IsFaded -->

> **Summary.** Checks whether the fade widget is currently visible or active.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
static bool IsFaded(const UObject* WorldContextObject);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isblackout"></a>
### IsBlackOut


<!-- auto-summary:methods:IsBlackOut -->

> **Summary.** Checks whether the viewport is fully blacked out.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
static bool IsBlackOut(const UObject* WorldContextObject);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initfade_whiteout"></a>
### InitFade_WhiteOut


<!-- auto-summary:methods:InitFade_WhiteOut -->

> **Summary.** Initializes fade white out.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void InitFade_WhiteOut(const UObject* WorldContextObject);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initfade_blackout"></a>
### InitFade_BlackOut


<!-- auto-summary:methods:InitFade_BlackOut -->

> **Summary.** Initializes fade black out.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void InitFade_BlackOut(const UObject* WorldContextObject);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bindendedfadeevent"></a>
### BindEndedFadeEvent


<!-- auto-summary:methods:BindEndedFadeEvent -->

> **Summary.** Handles bind ended fade event.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void BindEndedFadeEvent(const UObject* WorldContextObject, FMIAEndedFadeDelegate Event);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `Event` | Input | `FMIAEndedFadeDelegate` | [FMIAEndedFadeDelegate](MIAEndedFadeDelegateDelegate.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
