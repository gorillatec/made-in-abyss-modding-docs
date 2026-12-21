# UUIUtilities

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.UIUtilities">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UUIUtilities : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SelectDPadAssignWithMask](#fn-selectdpadassignwithmask) | callable; static |
| [SelectDPadAssignWithLStickFlag](#fn-selectdpadassignwithlstickflag) | callable; static |
| [SelectDPadAssign](#fn-selectdpadassign) | callable; static |
| [SelectDAnalogAssignWithMask](#fn-selectdanalogassignwithmask) | callable; static |
| [SelectDAnalogAssign](#fn-selectdanalogassign) | callable; static |
| [SelectButtonAssignWithMask](#fn-selectbuttonassignwithmask) | callable; static |
| [SelectButtonAssign](#fn-selectbuttonassign) | callable; static |
| [PressedButtonAssign](#fn-pressedbuttonassign) | callable; static |
| [MeasureString](#fn-measurestring) | callable; static |
| [IsPressedKey](#fn-ispressedkey) | pure; static |
| [IsFocusCausedByWindowActivate](#fn-isfocuscausedbywindowactivate) | callable; static |
| [IsFocusCausedByOtherWidgetLostFocus](#fn-isfocuscausedbyotherwidgetlostfocus) | callable; static |
| [IsFocusCausedByNavigation](#fn-isfocuscausedbynavigation) | callable; static |
| [IsFocusCausedByMouse](#fn-isfocuscausedbymouse) | callable; static |
| [IsFocusCausedByDirect](#fn-isfocuscausedbydirect) | callable; static |
| [IsFocusCausedByClear](#fn-isfocuscausedbyclear) | callable; static |
| [GetSortedDisplayedListViewWidgets](#fn-getsorteddisplayedlistviewwidgets) | callable; static |

<a id="fn-selectdpadassignwithmask"></a>
### SelectDPadAssignWithMask

Header line 24 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SelectDPadAssignWithMask(const FKeyEvent KeyEvent, const int32 MaskFlag, EDPadAssign& DPadAssign);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyEvent` | Input | `const FKeyEvent` | — |
| `MaskFlag` | Input | `const int32` | — |
| `DPadAssign` | Output reference | `EDPadAssign&` | [EDPadAssign](EDPadAssign.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-selectdpadassignwithlstickflag"></a>
### SelectDPadAssignWithLStickFlag

Header line 27 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SelectDPadAssignWithLStickFlag(const FKeyEvent KeyEvent, const int32 MaskFlag, const bool bLeftStick, EDPadAssign& DPadAssign);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyEvent` | Input | `const FKeyEvent` | — |
| `MaskFlag` | Input | `const int32` | — |
| `bLeftStick` | Input | `const bool` | — |
| `DPadAssign` | Output reference | `EDPadAssign&` | [EDPadAssign](EDPadAssign.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-selectdpadassign"></a>
### SelectDPadAssign

Header line 30 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SelectDPadAssign(const FKeyEvent KeyEvent, EDPadAssign& DPadAssign);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyEvent` | Input | `const FKeyEvent` | — |
| `DPadAssign` | Output reference | `EDPadAssign&` | [EDPadAssign](EDPadAssign.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-selectdanalogassignwithmask"></a>
### SelectDAnalogAssignWithMask

Header line 33 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SelectDAnalogAssignWithMask(const FKeyEvent KeyEvent, const int32 MaskFlag, EDAnalogAssign& DAnalogAssign);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyEvent` | Input | `const FKeyEvent` | — |
| `MaskFlag` | Input | `const int32` | — |
| `DAnalogAssign` | Output reference | `EDAnalogAssign&` | [EDAnalogAssign](EDAnalogAssign.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-selectdanalogassign"></a>
### SelectDAnalogAssign

Header line 36 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SelectDAnalogAssign(const FKeyEvent KeyEvent, EDAnalogAssign& DAnalogAssign);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyEvent` | Input | `const FKeyEvent` | — |
| `DAnalogAssign` | Output reference | `EDAnalogAssign&` | [EDAnalogAssign](EDAnalogAssign.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-selectbuttonassignwithmask"></a>
### SelectButtonAssignWithMask

Header line 39 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SelectButtonAssignWithMask(const FKeyEvent KeyEvent, const int32 MaskFlag, EButtonAssign& ButtonAssign);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyEvent` | Input | `const FKeyEvent` | — |
| `MaskFlag` | Input | `const int32` | — |
| `ButtonAssign` | Output reference | `EButtonAssign&` | [EButtonAssign](EButtonAssign.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-selectbuttonassign"></a>
### SelectButtonAssign

Header line 42 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SelectButtonAssign(const FKeyEvent KeyEvent, EButtonAssign& ButtonAssign);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyEvent` | Input | `const FKeyEvent` | — |
| `ButtonAssign` | Output reference | `EButtonAssign&` | [EButtonAssign](EButtonAssign.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-pressedbuttonassign"></a>
### PressedButtonAssign

Header line 45 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void PressedButtonAssign(const FKeyEvent KeyEvent, const int32 MaskFlag, const TArray<FWidgetKeyState>& KeyStates, EButtonAssign& ButtonAssign);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyEvent` | Input | `const FKeyEvent` | — |
| `MaskFlag` | Input | `const int32` | — |
| `KeyStates` | Input | `const TArray<FWidgetKeyState>&` | [FWidgetKeyState](WidgetKeyState.md) |
| `ButtonAssign` | Output reference | `EButtonAssign&` | [EButtonAssign](EButtonAssign.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-measurestring"></a>
### MeasureString

Header line 48 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FVector2D MeasureString(const FString& Message, const FSlateFontInfo& Info);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Message` | Input | `const FString&` | — |
| `Info` | Input | `const FSlateFontInfo&` | — |
| Return value | Output | `FVector2D` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ispressedkey"></a>
### IsPressedKey

Header line 51 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsPressedKey(const FKeyEvent InKeyEvent, const FKey Key);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKeyEvent` | Input | `const FKeyEvent` | — |
| `Key` | Input | `const FKey` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isfocuscausedbywindowactivate"></a>
### IsFocusCausedByWindowActivate

Header line 54 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool IsFocusCausedByWindowActivate(const FFocusEvent Event);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Event` | Input | `const FFocusEvent` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isfocuscausedbyotherwidgetlostfocus"></a>
### IsFocusCausedByOtherWidgetLostFocus

Header line 57 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool IsFocusCausedByOtherWidgetLostFocus(const FFocusEvent Event);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Event` | Input | `const FFocusEvent` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isfocuscausedbynavigation"></a>
### IsFocusCausedByNavigation

Header line 60 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool IsFocusCausedByNavigation(const FFocusEvent Event);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Event` | Input | `const FFocusEvent` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isfocuscausedbymouse"></a>
### IsFocusCausedByMouse

Header line 63 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool IsFocusCausedByMouse(const FFocusEvent Event);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Event` | Input | `const FFocusEvent` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isfocuscausedbydirect"></a>
### IsFocusCausedByDirect

Header line 66 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool IsFocusCausedByDirect(const FFocusEvent Event);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Event` | Input | `const FFocusEvent` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isfocuscausedbyclear"></a>
### IsFocusCausedByClear

Header line 69 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool IsFocusCausedByClear(const FFocusEvent Event);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Event` | Input | `const FFocusEvent` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsorteddisplayedlistviewwidgets"></a>
### GetSortedDisplayedListViewWidgets

Header line 72 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<UUserWidget*> GetSortedDisplayedListViewWidgets(UListView* ListView);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ListView` | Input | `UListView*` | — |
| Return value | Output | `TArray<UUserWidget*>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
