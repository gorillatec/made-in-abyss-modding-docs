# UMIAUIFunctionLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 25 · C++ access: `public` · callable; static; world context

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

Header line 28 · C++ access: `public` · callable; static; world context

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

Header line 31 · C++ access: `public` · pure; static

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

Header line 34 · C++ access: `public` · pure; static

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

Header line 37 · C++ access: `public` · pure; static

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

Header line 40 · C++ access: `public` · pure; static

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

Header line 43 · C++ access: `public` · callable; static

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

Header line 46 · C++ access: `public` · pure; static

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

Header line 49 · C++ access: `public` · callable; static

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

Header line 52 · C++ access: `public` · callable; static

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

Header line 55 · C++ access: `public` · pure; static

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

Header line 58 · C++ access: `public` · pure; static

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

Header line 61 · C++ access: `public` · pure; static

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

Header line 64 · C++ access: `public` · pure; static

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

Header line 67 · C++ access: `public` · pure; static; world context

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

Header line 70 · C++ access: `public` · pure; static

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

Header line 73 · C++ access: `public` · pure; static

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

Header line 76 · C++ access: `public` · pure; static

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

Header line 79 · C++ access: `public` · callable; static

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

Header line 82 · C++ access: `public` · pure; static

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

Header line 85 · C++ access: `public` · pure; static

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

Header line 88 · C++ access: `public` · pure; static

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

Header line 91 · C++ access: `public` · pure; static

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

Header line 94 · C++ access: `public` · pure; static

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

Header line 97 · C++ access: `public` · callable; static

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

Header line 100 · C++ access: `public` · pure; static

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

Header line 103 · C++ access: `public` · pure; static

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

Header line 106 · C++ access: `public` · callable; static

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

Header line 109 · C++ access: `public` · callable; static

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

Header line 112 · C++ access: `public` · callable; static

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
