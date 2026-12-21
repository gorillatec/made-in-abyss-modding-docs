# UMIAUIFunctionLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides reusable user interface helper functions; extends blueprint function library.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAUIFunctionLibrary">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAUIFunctionLibrary : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [ShowAllWidgets](#fn-showallwidgets) | callable; static; world context |
| [SetHUDOffsetDepth](#fn-sethudoffsetdepth) | callable; static; world context |
| [NotEqual_Option](#fn-notequal_option) | pure; static |
| [IsKeyStateRepeated](#fn-iskeystaterepeated) | pure; static |
| [IsKeyStateEnabled](#fn-iskeystateenabled) | pure; static |
| [IsDecideRR](#fn-isdeciderr) | pure; static |
| [GetUIHelpText](#fn-getuihelptext) | callable; static |
| [GetTutorialPictureSoftObject](#fn-gettutorialpicturesoftobject) | pure; static |
| [GetSystemText](#fn-getsystemtext) | callable; static |
| [GetSimpleTextTable](#fn-getsimpletexttable) | callable; static |
| [GetPlatformTextureKind](#fn-getplatformtexturekind) | pure; static |
| [GetPictureTextureSoftPath](#fn-getpicturetexturesoftpath) | pure; static |
| [GetPadIconId](#fn-getpadiconid) | pure; static |
| [GetMouseRotateCoefficient](#fn-getmouserotatecoefficient) | pure; static |
| [GetKeyStateDownTime](#fn-getkeystatedowntime) | pure; static; world context |
| [GetKeyConfigIconId](#fn-getkeyconfigiconid) | pure; static |
| [GetKeyboardIconId](#fn-getkeyboardiconid) | pure; static |
| [GetItemTextureSoftPath](#fn-getitemtexturesoftpath) | pure; static |
| [GetEventPictureWidgetClass](#fn-geteventpicturewidgetclass) | callable; static |
| [GetEventPictureSoftObject](#fn-geteventpicturesoftobject) | pure; static |
| [GetCopyrightIndex](#fn-getcopyrightindex) | pure; static |
| [GetButtonTextureKindFromGuide](#fn-getbuttontexturekindfromguide) | pure; static |
| [GetButtonTextureKind](#fn-getbuttontexturekind) | pure; static |
| [EqualEqual_Option](#fn-equalequal_option) | pure; static |
| [DeleteRubyString](#fn-deleterubystring) | callable; static |
| [ConvertQTEKeyboardId](#fn-convertqtekeyboardid) | pure; static |
| [ConvDefaultKeyboardId](#fn-convdefaultkeyboardid) | pure; static |
| [CalcDepthMeter](#fn-calcdepthmeter) | callable; static |
| [CalcDepthIcon](#fn-calcdepthicon) | callable; static |
| [AddToPlayerScreen](#fn-addtoplayerscreen) | callable; static |

<a id="fn-showallwidgets"></a>
### ShowAllWidgets


<!-- auto-summary:methods:ShowAllWidgets -->

> **Summary.** Enumerates top-level user widgets.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static void ShowAllWidgets(const UObject* WorldContext, bool bShow);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `bShow` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-sethudoffsetdepth"></a>
### SetHUDOffsetDepth


<!-- auto-summary:methods:SetHUDOffsetDepth -->

> **Summary.** Dispatches the offset event to the first local MIA player controller.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void SetHUDOffsetDepth(const UObject* WorldContextObject, const int32 InDepth);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `InDepth` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-notequal_option"></a>
### NotEqual_Option


<!-- auto-summary:methods:NotEqual_Option -->

> **Summary.** Compares option.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool NotEqual_Option(const FMIAOption& A, const FMIAOption& B);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `A` | Input | `const FMIAOption&` | [FMIAOption](MIAOption.md) |
| `B` | Input | `const FMIAOption&` | [FMIAOption](MIAOption.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-iskeystaterepeated"></a>
### IsKeyStateRepeated


<!-- auto-summary:methods:IsKeyStateRepeated -->

> **Summary.** The packed input array uses EKeyStateAssign as its zero-based index.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsKeyStateRepeated(const TArray<FWidgetKeyState>& KeyStates, const EKeyStateAssign Assign);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyStates` | Input | `const TArray<FWidgetKeyState>&` | [FWidgetKeyState](WidgetKeyState.md) |
| `Assign` | Input | `const EKeyStateAssign` | [EKeyStateAssign](EKeyStateAssign.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-iskeystateenabled"></a>
### IsKeyStateEnabled


<!-- auto-summary:methods:IsKeyStateEnabled -->

> **Summary.** The packed input array uses EKeyStateAssign as its zero-based index.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsKeyStateEnabled(const TArray<FWidgetKeyState>& KeyStates, const EKeyStateAssign Assign);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `KeyStates` | Input | `const TArray<FWidgetKeyState>&` | [FWidgetKeyState](WidgetKeyState.md) |
| `Assign` | Input | `const EKeyStateAssign` | [EKeyStateAssign](EKeyStateAssign.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isdeciderr"></a>
### IsDecideRR


<!-- auto-summary:methods:IsDecideRR -->

> **Summary.** Checks whether the right controller face button is the confirm button.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsDecideRR();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getuihelptext"></a>
### GetUIHelpText


<!-- auto-summary:methods:GetUIHelpText -->

> **Summary.** Returns user interface help text.

```cpp
UFUNCTION(BlueprintCallable)
static FText GetUIHelpText(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettutorialpicturesoftobject"></a>
### GetTutorialPictureSoftObject


<!-- auto-summary:methods:GetTutorialPictureSoftObject -->

> **Summary.** Returns tutorial picture soft object.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static TSoftObjectPtr<UTexture2D> GetTutorialPictureSoftObject(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `TSoftObjectPtr<UTexture2D>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsystemtext"></a>
### GetSystemText


<!-- auto-summary:methods:GetSystemText -->

> **Summary.** Looks up a system message by key and returns empty text when absent.

```cpp
UFUNCTION(BlueprintCallable)
static FText GetSystemText(const FString& Key);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Key` | Input | `const FString&` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsimpletexttable"></a>
### GetSimpleTextTable


<!-- auto-summary:methods:GetSimpleTextTable -->

> **Summary.** Returns simple text table.

```cpp
UFUNCTION(BlueprintCallable)
static FText GetSimpleTextTable(UDataTable* Table, const FString& Label);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Table` | Input | `UDataTable*` | — |
| `Label` | Input | `const FString&` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplatformtexturekind"></a>
### GetPlatformTextureKind


<!-- auto-summary:methods:GetPlatformTextureKind -->

> **Summary.** Returns platform texture kind.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static EPlatformTextureKind GetPlatformTextureKind();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `EPlatformTextureKind` | [EPlatformTextureKind](EPlatformTextureKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpicturetexturesoftpath"></a>
### GetPictureTextureSoftPath


<!-- auto-summary:methods:GetPictureTextureSoftPath -->

> **Summary.** Writes the kind, kind.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FString GetPictureTextureSoftPath(const EPictureTexKind Kind, const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EPictureTexKind` | [EPictureTexKind](EPictureTexKind.md) |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpadiconid"></a>
### GetPadIconId


<!-- auto-summary:methods:GetPadIconId -->

> **Summary.** Maps a gamepad key to its UI icon ID, with 0 for unknown keys.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetPadIconId(const FKey InKey);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKey` | Input | `const FKey` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmouserotatecoefficient"></a>
### GetMouseRotateCoefficient


<!-- auto-summary:methods:GetMouseRotateCoefficient -->

> **Summary.** Returns mouse rotate coefficient.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static float GetMouseRotateCoefficient();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getkeystatedowntime"></a>
### GetKeyStateDownTime


<!-- auto-summary:methods:GetKeyStateDownTime -->

> **Summary.** Returns elapsed real time since a valid enabled key state began.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
static float GetKeyStateDownTime(const UObject* WorldContextObject, const TArray<FWidgetKeyState>& KeyStates, const EKeyStateAssign Assign);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `KeyStates` | Input | `const TArray<FWidgetKeyState>&` | [FWidgetKeyState](WidgetKeyState.md) |
| `Assign` | Input | `const EKeyStateAssign` | [EKeyStateAssign](EKeyStateAssign.md) |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getkeyconfigiconid"></a>
### GetKeyConfigIconId


<!-- auto-summary:methods:GetKeyConfigIconId -->

> **Summary.** Returns an icon ID for the configured button action and device.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetKeyConfigIconId(const EButtonIconId Button, const bool bMain, const bool bGamePad);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Button` | Input | `const EButtonIconId` | [EButtonIconId](EButtonIconId.md) |
| `bMain` | Input | `const bool` | — |
| `bGamePad` | Input | `const bool` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getkeyboardiconid"></a>
### GetKeyboardIconId


<!-- auto-summary:methods:GetKeyboardIconId -->

> **Summary.** Maps a keyboard or mouse key to its UI icon ID.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetKeyboardIconId(const FKey InKey);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKey` | Input | `const FKey` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemtexturesoftpath"></a>
### GetItemTextureSoftPath


<!-- auto-summary:methods:GetItemTextureSoftPath -->

> **Summary.** Aliases 4915 to 3001 and 4910 to 4370 before formatting both names.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FString GetItemTextureSoftPath(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-geteventpicturewidgetclass"></a>
### GetEventPictureWidgetClass


<!-- auto-summary:methods:GetEventPictureWidgetClass -->

> **Summary.** Returns event picture widget class.

```cpp
UFUNCTION(BlueprintCallable)
static TSoftClassPtr<UObject> GetEventPictureWidgetClass(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `TSoftClassPtr<UObject>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-geteventpicturesoftobject"></a>
### GetEventPictureSoftObject


<!-- auto-summary:methods:GetEventPictureSoftObject -->

> **Summary.** Returns event picture soft object.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static TSoftObjectPtr<UTexture2D> GetEventPictureSoftObject(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `TSoftObjectPtr<UTexture2D>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcopyrightindex"></a>
### GetCopyrightIndex


<!-- auto-summary:methods:GetCopyrightIndex -->

> **Summary.** Returns copyright index.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetCopyrightIndex();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbuttontexturekindfromguide"></a>
### GetButtonTextureKindFromGuide


<!-- auto-summary:methods:GetButtonTextureKindFromGuide -->

> **Summary.** Returns button texture kind from guide.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static EButtonTextureKind GetButtonTextureKindFromGuide(const int32 Value);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `const int32` | — |
| Return value | Output | `EButtonTextureKind` | [EButtonTextureKind](EButtonTextureKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbuttontexturekind"></a>
### GetButtonTextureKind


<!-- auto-summary:methods:GetButtonTextureKind -->

> **Summary.** Returns button texture kind.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static EButtonTextureKind GetButtonTextureKind();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `EButtonTextureKind` | [EButtonTextureKind](EButtonTextureKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-equalequal_option"></a>
### EqualEqual_Option


<!-- auto-summary:methods:EqualEqual_Option -->

> **Summary.** Compares the option fields and both resolution coordinates individually.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool EqualEqual_Option(const FMIAOption& A, const FMIAOption& B);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `A` | Input | `const FMIAOption&` | [FMIAOption](MIAOption.md) |
| `B` | Input | `const FMIAOption&` | [FMIAOption](MIAOption.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-deleterubystring"></a>
### DeleteRubyString


<!-- auto-summary:methods:DeleteRubyString -->

> **Summary.** Removes ruby-reading annotations while preserving their visible base text.

```cpp
UFUNCTION(BlueprintCallable)
static FString DeleteRubyString(const FString& Message);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Message` | Input | `const FString&` | — |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-convertqtekeyboardid"></a>
### ConvertQTEKeyboardId


<!-- auto-summary:methods:ConvertQTEKeyboardId -->

> **Summary.** Converts quick-time event keyboard id.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 ConvertQTEKeyboardId(const int32 ButtonId);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ButtonId` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-convdefaultkeyboardid"></a>
### ConvDefaultKeyboardId


<!-- auto-summary:methods:ConvDefaultKeyboardId -->

> **Summary.** Handles conv default keyboard id.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 ConvDefaultKeyboardId(const int32 ButtonId, const bool bMain);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ButtonId` | Input | `const int32` | — |
| `bMain` | Input | `const bool` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcdepthmeter"></a>
### CalcDepthMeter


<!-- auto-summary:methods:CalcDepthMeter -->

> **Summary.** Uses the UE4 SSE floor transform and signed division with remainder.

```cpp
UFUNCTION(BlueprintCallable)
static void CalcDepthMeter(const float InDepth, float& Analog, int32& Remaining);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InDepth` | Input | `const float` | — |
| `Analog` | Output reference | `float&` | — |
| `Remaining` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcdepthicon"></a>
### CalcDepthIcon


<!-- auto-summary:methods:CalcDepthIcon -->

> **Summary.** Calculates depth icon.

```cpp
UFUNCTION(BlueprintCallable)
static void CalcDepthIcon(const int32 Value, const int32 Old, const bool bAddition, int32& ConvVal, int32& ConvOld, int32& Inheriting);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `const int32` | — |
| `Old` | Input | `const int32` | — |
| `bAddition` | Input | `const bool` | — |
| `ConvVal` | Output reference | `int32&` | — |
| `ConvOld` | Output reference | `int32&` | — |
| `Inheriting` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addtoplayerscreen"></a>
### AddToPlayerScreen


<!-- auto-summary:methods:AddToPlayerScreen -->

> **Summary.** Adds to player screen.

```cpp
UFUNCTION(BlueprintCallable)
static bool AddToPlayerScreen(UUserWidget* Widget, int32 ZOrder);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Widget` | Input | `UUserWidget*` | — |
| `ZOrder` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
