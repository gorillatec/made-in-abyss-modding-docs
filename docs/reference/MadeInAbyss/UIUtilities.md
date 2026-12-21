# UUIUtilities

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines user interface utilities gameplay or editor data and behavior; extends blueprint function library.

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


<!-- auto-summary:methods:SelectDPadAssignWithMask -->

> **Summary.** Selects a D-pad binding that matches the specified input mask.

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


<!-- auto-summary:methods:SelectDPadAssignWithLStickFlag -->

> **Summary.** Selects d pad assign with l stick flag.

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


<!-- auto-summary:methods:SelectDPadAssign -->

> **Summary.** Selects d pad assign.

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


<!-- auto-summary:methods:SelectDAnalogAssignWithMask -->

> **Summary.** Selects d analog assign with mask.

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


<!-- auto-summary:methods:SelectDAnalogAssign -->

> **Summary.** Chooses a D-pad analog assignment using all sixteen allowed mask bits.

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


<!-- auto-summary:methods:SelectButtonAssignWithMask -->

> **Summary.** Selects a key binding that matches the specified input mask.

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


<!-- auto-summary:methods:SelectButtonAssign -->

> **Summary.** Chooses a button assignment using all sixteen allowed mask bits.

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


<!-- auto-summary:methods:PressedButtonAssign -->

> **Summary.** The selected button maps to the input index by adding three before rejecting repeats.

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


<!-- auto-summary:methods:MeasureString -->

> **Summary.** The renderer measures the entire FString at scale 1.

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


<!-- auto-summary:methods:IsPressedKey -->

> **Summary.** Requires a key match and rejects repeated input.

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


<!-- auto-summary:methods:IsFocusCausedByWindowActivate -->

> **Summary.** Compares FFocusEvent cause against the corresponding UE4 enum value.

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


<!-- auto-summary:methods:IsFocusCausedByOtherWidgetLostFocus -->

> **Summary.** Compares FFocusEvent cause against the corresponding UE4 enum value.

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


<!-- auto-summary:methods:IsFocusCausedByNavigation -->

> **Summary.** Compares FFocusEvent cause against the corresponding UE4 enum value.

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


<!-- auto-summary:methods:IsFocusCausedByMouse -->

> **Summary.** Checks whether mouse input caused the focus change.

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


<!-- auto-summary:methods:IsFocusCausedByDirect -->

> **Summary.** Compares FFocusEvent cause against the corresponding UE4 enum value.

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


<!-- auto-summary:methods:IsFocusCausedByClear -->

> **Summary.** Compares FFocusEvent cause against the corresponding UE4 enum value.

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


<!-- auto-summary:methods:GetSortedDisplayedListViewWidgets -->

> **Summary.** Returns displayed.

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
