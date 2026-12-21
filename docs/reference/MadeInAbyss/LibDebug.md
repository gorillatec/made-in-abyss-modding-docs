# ULibDebug

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.LibDebug">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API ULibDebug : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [TArraySortByLabel](#fn-tarraysortbylabel) | callable; static |
| [SetVoiceLanguageForDebug](#fn-setvoicelanguagefordebug) | callable; static |
| [SetPlayerSubGauge](#fn-setplayersubgauge) | callable; static; world context |
| [SetPlayerSkillFlag](#fn-setplayerskillflag) | callable; static; world context |
| [SetPlayerHp](#fn-setplayerhp) | callable; static; world context |
| [SetPlayerExplorerLevel](#fn-setplayerexplorerlevel) | callable; static; world context |
| [SetHelpGuideForDebug](#fn-sethelpguidefordebug) | callable; static |
| [SetExplorationPreset](#fn-setexplorationpreset) | callable; static; world context |
| [SetDisplayLanguageForDebug](#fn-setdisplaylanguagefordebug) | callable; static |
| [MarkPackageDirty](#fn-markpackagedirty) | callable; static |
| [IsReleasedPlayerSkill](#fn-isreleasedplayerskill) | callable; static; world context |
| [GetViewportPlayerPawn](#fn-getviewportplayerpawn) | callable; static |
| [GetViewportPlayerController](#fn-getviewportplayercontroller) | callable; static |
| [GetStringMIAMenuItem](#fn-getstringmiamenuitem) | callable; static |
| [GetStringMIAItem](#fn-getstringmiaitem) | callable; static |
| [GetPlayerSubGauge](#fn-getplayersubgauge) | pure; static; world context |
| [GetPlayerHp](#fn-getplayerhp) | pure; static; world context |
| [GetPlayerExplorerLevel](#fn-getplayerexplorerlevel) | pure; static; world context |
| [DrawDebugFan](#fn-drawdebugfan) | callable; static; world context |
| [DebugDrawNavigationPath](#fn-debugdrawnavigationpath) | callable; static; world context |
| [DebugAreaCylinder](#fn-debugareacylinder) | callable; static; world context |
| [AddAllItemsToBox](#fn-addallitemstobox) | callable; static |

<a id="fn-tarraysortbylabel"></a>
### TArraySortByLabel

Header line 24 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void TArraySortByLabel(UPARAM(Ref) TArray<AActor*>& List);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `List` | Input reference (UPARAM Ref) | `TArray<AActor*>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setvoicelanguagefordebug"></a>
### SetVoiceLanguageForDebug

Header line 27 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetVoiceLanguageForDebug(uint8 Value);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `uint8` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setplayersubgauge"></a>
### SetPlayerSubGauge

Header line 30 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void SetPlayerSubGauge(const UObject* WorldContextObject, const ECharaStatusKind InKind, const float Value);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `InKind` | Input | `const ECharaStatusKind` | [ECharaStatusKind](ECharaStatusKind.md) |
| `Value` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setplayerskillflag"></a>
### SetPlayerSkillFlag

Header line 33 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void SetPlayerSkillFlag(const UObject* WorldContextObject, const int32 ID, const bool bFlag, const bool bIsAbyss);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `ID` | Input | `const int32` | — |
| `bFlag` | Input | `const bool` | — |
| `bIsAbyss` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setplayerhp"></a>
### SetPlayerHp

Header line 36 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void SetPlayerHp(const UObject* WorldContextObject, const int32 Value);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `Value` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setplayerexplorerlevel"></a>
### SetPlayerExplorerLevel

Header line 39 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void SetPlayerExplorerLevel(const UObject* WorldContextObject, const int32 Value, const bool bIsAbyss);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `Value` | Input | `const int32` | — |
| `bIsAbyss` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-sethelpguidefordebug"></a>
### SetHelpGuideForDebug

Header line 42 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetHelpGuideForDebug(uint8 Value);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `uint8` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setexplorationpreset"></a>
### SetExplorationPreset

Header line 45 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void SetExplorationPreset(const UObject* WorldContextObject, const int32 ID, const bool bIsAbyss);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `ID` | Input | `const int32` | — |
| `bIsAbyss` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setdisplaylanguagefordebug"></a>
### SetDisplayLanguageForDebug

Header line 48 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void SetDisplayLanguageForDebug(uint8 Value);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `uint8` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-markpackagedirty"></a>
### MarkPackageDirty

Header line 51 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void MarkPackageDirty(const AActor* Actor);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `const AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasedplayerskill"></a>
### IsReleasedPlayerSkill

Header line 54 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static bool IsReleasedPlayerSkill(const UObject* WorldContextObject, const int32 ID, const bool bIsAbyss);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `ID` | Input | `const int32` | — |
| `bIsAbyss` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getviewportplayerpawn"></a>
### GetViewportPlayerPawn

Header line 57 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static APawn* GetViewportPlayerPawn(EMIAErrorCodeEnum& OutPin);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIAErrorCodeEnum&` | [EMIAErrorCodeEnum](EMIAErrorCodeEnum.md) |
| Return value | Output | `APawn*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getviewportplayercontroller"></a>
### GetViewportPlayerController

Header line 60 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static APlayerController* GetViewportPlayerController(EMIAErrorCodeEnum& OutPin);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutPin` | Output reference | `EMIAErrorCodeEnum&` | [EMIAErrorCodeEnum](EMIAErrorCodeEnum.md) |
| Return value | Output | `APlayerController*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getstringmiamenuitem"></a>
### GetStringMIAMenuItem

Header line 63 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FString GetStringMIAMenuItem(const FMIAMenuItemInfo& Item);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const FMIAMenuItemInfo&` | [FMIAMenuItemInfo](MIAMenuItemInfo.md) |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getstringmiaitem"></a>
### GetStringMIAItem

Header line 66 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FString GetStringMIAItem(const FMIAItem& Item);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const FMIAItem&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplayersubgauge"></a>
### GetPlayerSubGauge

Header line 69 · C++ access: `public` · pure; static; world context

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
static float GetPlayerSubGauge(const UObject* WorldContextObject, const ECharaStatusKind InKind);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `InKind` | Input | `const ECharaStatusKind` | [ECharaStatusKind](ECharaStatusKind.md) |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplayerhp"></a>
### GetPlayerHp

Header line 72 · C++ access: `public` · pure; static; world context

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
static float GetPlayerHp(const UObject* WorldContextObject);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplayerexplorerlevel"></a>
### GetPlayerExplorerLevel

Header line 75 · C++ access: `public` · pure; static; world context

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
static int32 GetPlayerExplorerLevel(const UObject* WorldContextObject, const bool bIsAbyss);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `bIsAbyss` | Input | `const bool` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-drawdebugfan"></a>
### DrawDebugFan

Header line 78 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static void DrawDebugFan(const UObject* WorldContext, const FVector Center, float MinRadius, float MaxRadius, float Height, float StartAngle, float EndAngle, FLinearColor Color, float Duration);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `Center` | Input | `const FVector` | — |
| `MinRadius` | Input | `float` | — |
| `MaxRadius` | Input | `float` | — |
| `Height` | Input | `float` | — |
| `StartAngle` | Input | `float` | — |
| `EndAngle` | Input | `float` | — |
| `Color` | Input | `FLinearColor` | — |
| `Duration` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-debugdrawnavigationpath"></a>
### DebugDrawNavigationPath

Header line 81 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static void DebugDrawNavigationPath(const UObject* WorldContext, const UNavigationPath* Path, float Duration);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `Path` | Input | `const UNavigationPath*` | — |
| `Duration` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-debugareacylinder"></a>
### DebugAreaCylinder

Header line 84 · C++ access: `public` · callable; static; world context

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
static void DebugAreaCylinder(const UObject* WorldContext, AActor* Actor, float Radius, float Height, FLinearColor Color);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContext` | Input | `const UObject*` | — |
| `Actor` | Input | `AActor*` | — |
| `Radius` | Input | `float` | — |
| `Height` | Input | `float` | — |
| `Color` | Input | `FLinearColor` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addallitemstobox"></a>
### AddAllItemsToBox

Header line 87 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void AddAllItemsToBox();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
