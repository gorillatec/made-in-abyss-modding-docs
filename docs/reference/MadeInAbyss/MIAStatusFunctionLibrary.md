# UMIAStatusFunctionLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides reusable status helper functions; extends blueprint function library.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAStatusFunctionLibrary">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAStatusFunctionLibrary : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetPlayerSkillRank](#fn-setplayerskillrank) | callable; static; world context |
| [SetAppearanceValue](#fn-setappearancevalue) | callable; static |
| [PlayerHasItemNum](#fn-playerhasitemnum) | callable; static; world context |
| [PlayerHasItemKind](#fn-playerhasitemkind) | callable; static; world context |
| [PlayerHasItem](#fn-playerhasitem) | callable; static; world context |
| [PlayerDecItem](#fn-playerdecitem) | callable; static; world context |
| [PlayerAddItem](#fn-playeradditem) | callable; static; world context |
| [NotEqual_EquipCostume](#fn-notequal_equipcostume) | pure; static |
| [NotEqual_CharacterAppearance](#fn-notequal_characterappearance) | pure; static |
| [GetRingMenuInfo](#fn-getringmenuinfo) | callable; static; world context |
| [GetPlayerStatusValue](#fn-getplayerstatusvalue) | callable; static; world context |
| [GetPlayerStatusInfo](#fn-getplayerstatusinfo) | callable; static; world context |
| [GetPlayerSkillRank](#fn-getplayerskillrank) | callable; static; world context |
| [GetPlayerParamaterInfo](#fn-getplayerparamaterinfo) | callable; static; world context |
| [GetPlayerExplorerInfo](#fn-getplayerexplorerinfo) | callable; static; world context |
| [GetMaximumMoney](#fn-getmaximummoney) | pure; static |
| [GetMaximumLevel](#fn-getmaximumlevel) | pure; static |
| [GetFuncOffBit](#fn-getfuncoffbit) | callable; static |
| [GetEquipCostumeFromAttribute](#fn-getequipcostumefromattribute) | pure; static |
| [GetAppearanceValue](#fn-getappearancevalue) | pure; static |
| [GetAppearanceEyeId2Cursor](#fn-getappearanceeyeid2cursor) | pure; static |
| [GetAppearanceEyeCursor2Id](#fn-getappearanceeyecursor2id) | pure; static |
| [ExpandPlayerHasItemKind](#fn-expandplayerhasitemkind) | callable; static; world context |
| [EqualEqual_EquipCostume](#fn-equalequal_equipcostume) | pure; static |
| [EqualEqual_CharacterAppearance](#fn-equalequal_characterappearance) | pure; static |
| [ConvMakingItemInfo](#fn-convmakingiteminfo) | callable; static |
| [ConvDisplayValueOfGauge](#fn-convdisplayvalueofgauge) | callable; static |
| [CalcHealthRate](#fn-calchealthrate) | callable; static |
| [CalcExplorerLv](#fn-calcexplorerlv) | callable; static |
| [AdjustmentName](#fn-adjustmentname) | callable; static |

<a id="fn-setplayerskillrank"></a>
### SetPlayerSkillRank


<!-- auto-summary:methods:SetPlayerSkillRank -->

> **Summary.** Sets or updates player skill rank.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void SetPlayerSkillRank(const UObject* WorldContextObject, const ESkillKind Kind, const int32 Rank, const bool bIsAbyss);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `Kind` | Input | `const ESkillKind` | [ESkillKind](ESkillKind.md) |
| `Rank` | Input | `const int32` | — |
| `bIsAbyss` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setappearancevalue"></a>
### SetAppearanceValue


<!-- auto-summary:methods:SetAppearanceValue -->

> **Summary.** Sets one appearance customization value using the selected making-item field.

```cpp
UFUNCTION(BlueprintCallable)
static void SetAppearanceValue(UPARAM(Ref) FMIACharacterAppearance& Appearance, const EMakingItem Item, const int32 Value);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Appearance` | Input reference (UPARAM Ref) | `FMIACharacterAppearance&` | [FMIACharacterAppearance](MIACharacterAppearance.md) |
| `Item` | Input | `const EMakingItem` | [EMakingItem](EMakingItem.md) |
| `Value` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playerhasitemnum"></a>
### PlayerHasItemNum


<!-- auto-summary:methods:PlayerHasItemNum -->

> **Summary.** Starts er has item num playback or behavior.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static int32 PlayerHasItemNum(const UObject* WorldContextObject, const int32 ID, const bool bIsAbyss, const bool bCheckItembox, const bool bCheckImportant);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `ID` | Input | `const int32` | — |
| `bIsAbyss` | Input | `const bool` | — |
| `bCheckItembox` | Input | `const bool` | — |
| `bCheckImportant` | Input | `const bool` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playerhasitemkind"></a>
### PlayerHasItemKind


<!-- auto-summary:methods:PlayerHasItemKind -->

> **Summary.** Starts er has item kind playback or behavior.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static bool PlayerHasItemKind(const UObject* WorldContextObject, const EItemKind InKind, const bool bIsAbyss, const bool bCheckItembox, const bool bCheckImportant);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `InKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| `bIsAbyss` | Input | `const bool` | — |
| `bCheckItembox` | Input | `const bool` | — |
| `bCheckImportant` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playerhasitem"></a>
### PlayerHasItem


<!-- auto-summary:methods:PlayerHasItem -->

> **Summary.** Starts er has item playback or behavior.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static bool PlayerHasItem(const UObject* WorldContextObject, const int32 ID, const bool bIsAbyss, const bool bCheckItembox, const bool bCheckImportant);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `ID` | Input | `const int32` | — |
| `bIsAbyss` | Input | `const bool` | — |
| `bCheckItembox` | Input | `const bool` | — |
| `bCheckImportant` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playerdecitem"></a>
### PlayerDecItem


<!-- auto-summary:methods:PlayerDecItem -->

> **Summary.** Returns dispatch success.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static bool PlayerDecItem(const UObject* WorldContextObject, const int32 ID, const int32 Num, const bool bIsAbyss);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `ID` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| `bIsAbyss` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playeradditem"></a>
### PlayerAddItem


<!-- auto-summary:methods:PlayerAddItem -->

> **Summary.** Routes important, local player and town additions.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static EStorageSite PlayerAddItem(const UObject* WorldContextObject, const int32 ID, const int32 Num, const bool bIsAbyss);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `ID` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| `bIsAbyss` | Input | `const bool` | — |
| Return value | Output | `EStorageSite` | [EStorageSite](EStorageSite.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-notequal_equipcostume"></a>
### NotEqual_EquipCostume


<!-- auto-summary:methods:NotEqual_EquipCostume -->

> **Summary.** Compares equip costume.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool NotEqual_EquipCostume(const FMIAEquipCostume& A, const FMIAEquipCostume& B);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `A` | Input | `const FMIAEquipCostume&` | [FMIAEquipCostume](MIAEquipCostume.md) |
| `B` | Input | `const FMIAEquipCostume&` | [FMIAEquipCostume](MIAEquipCostume.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-notequal_characterappearance"></a>
### NotEqual_CharacterAppearance


<!-- auto-summary:methods:NotEqual_CharacterAppearance -->

> **Summary.** Compares character appearance.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool NotEqual_CharacterAppearance(const FMIACharacterAppearance& A, const FMIACharacterAppearance& B);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `A` | Input | `const FMIACharacterAppearance&` | [FMIACharacterAppearance](MIACharacterAppearance.md) |
| `B` | Input | `const FMIACharacterAppearance&` | [FMIACharacterAppearance](MIACharacterAppearance.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getringmenuinfo"></a>
### GetRingMenuInfo


<!-- auto-summary:methods:GetRingMenuInfo -->

> **Summary.** Returns ring menu info.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static FMIAItemRingMenuInfo GetRingMenuInfo(const UObject* WorldContextObject, const bool bAbyss);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `bAbyss` | Input | `const bool` | — |
| Return value | Output | `FMIAItemRingMenuInfo` | [FMIAItemRingMenuInfo](MIAItemRingMenuInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplayerstatusvalue"></a>
### GetPlayerStatusValue


<!-- auto-summary:methods:GetPlayerStatusValue -->

> **Summary.** Returns player status value data or state.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static float GetPlayerStatusValue(const UObject* WorldContextObject, const ECharaStatusKind Kind, const bool BMax, const bool bAbyss);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `Kind` | Input | `const ECharaStatusKind` | [ECharaStatusKind](ECharaStatusKind.md) |
| `BMax` | Input | `const bool` | — |
| `bAbyss` | Input | `const bool` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplayerstatusinfo"></a>
### GetPlayerStatusInfo


<!-- auto-summary:methods:GetPlayerStatusInfo -->

> **Summary.** Writes the kind, value, rate.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void GetPlayerStatusInfo(const UObject* WorldContextObject, const ECharaStatusKind Kind, const bool bAbyss, float& Value, float& Max, float& Rate);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `Kind` | Input | `const ECharaStatusKind` | [ECharaStatusKind](ECharaStatusKind.md) |
| `bAbyss` | Input | `const bool` | — |
| `Value` | Output reference | `float&` | — |
| `Max` | Output reference | `float&` | — |
| `Rate` | Output reference | `float&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplayerskillrank"></a>
### GetPlayerSkillRank


<!-- auto-summary:methods:GetPlayerSkillRank -->

> **Summary.** Returns player skill rank data or state.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static int32 GetPlayerSkillRank(const UObject* WorldContextObject, const ESkillKind Kind, const bool bIsAbyss);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `Kind` | Input | `const ESkillKind` | [ESkillKind](ESkillKind.md) |
| `bIsAbyss` | Input | `const bool` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplayerparamaterinfo"></a>
### GetPlayerParamaterInfo


<!-- auto-summary:methods:GetPlayerParamaterInfo -->

> **Summary.** Returns player paramater info.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void GetPlayerParamaterInfo(const UObject* WorldContextObject, const bool bAbyss, int32& Atk, int32& AtkCorr, int32& Def, int32& DefCorr);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `bAbyss` | Input | `const bool` | — |
| `Atk` | Output reference | `int32&` | — |
| `AtkCorr` | Output reference | `int32&` | — |
| `Def` | Output reference | `int32&` | — |
| `DefCorr` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplayerexplorerinfo"></a>
### GetPlayerExplorerInfo


<!-- auto-summary:methods:GetPlayerExplorerInfo -->

> **Summary.** Returns player explorer info.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static void GetPlayerExplorerInfo(const UObject* WorldContextObject, const bool bAbyss, EWhistleRank& Whistle, int32& Lv, int32& Exp, int32& NeedExp);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `bAbyss` | Input | `const bool` | — |
| `Whistle` | Output reference | `EWhistleRank&` | [EWhistleRank](EWhistleRank.md) |
| `Lv` | Output reference | `int32&` | — |
| `Exp` | Output reference | `int32&` | — |
| `NeedExp` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmaximummoney"></a>
### GetMaximumMoney


<!-- auto-summary:methods:GetMaximumMoney -->

> **Summary.** Returns maximum money.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetMaximumMoney();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmaximumlevel"></a>
### GetMaximumLevel


<!-- auto-summary:methods:GetMaximumLevel -->

> **Summary.** Returns maximum level.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetMaximumLevel();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfuncoffbit"></a>
### GetFuncOffBit


<!-- auto-summary:methods:GetFuncOffBit -->

> **Summary.** Returns func off bit data or state.

```cpp
UFUNCTION(BlueprintCallable)
static int32 GetFuncOffBit(const TArray<int32> HelpIds, const int32 LimitBit);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `HelpIds` | Input | `const TArray<int32>` | — |
| `LimitBit` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getequipcostumefromattribute"></a>
### GetEquipCostumeFromAttribute


<!-- auto-summary:methods:GetEquipCostumeFromAttribute -->

> **Summary.** Returns equip costume from attribute.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FMIAEquipCostume GetEquipCostumeFromAttribute(const FMIACharacterAttribute InAttribute);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAttribute` | Input | `const FMIACharacterAttribute` | [FMIACharacterAttribute](MIACharacterAttribute.md) |
| Return value | Output | `FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getappearancevalue"></a>
### GetAppearanceValue


<!-- auto-summary:methods:GetAppearanceValue -->

> **Summary.** Returns appearance value.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetAppearanceValue(const EMakingItem Item, const FMIACharacterAppearance& Appearance);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const EMakingItem` | [EMakingItem](EMakingItem.md) |
| `Appearance` | Input | `const FMIACharacterAppearance&` | [FMIACharacterAppearance](MIACharacterAppearance.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getappearanceeyeid2cursor"></a>
### GetAppearanceEyeId2Cursor


<!-- auto-summary:methods:GetAppearanceEyeId2Cursor -->

> **Summary.** Returns appearance eye id 2 cursor.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetAppearanceEyeId2Cursor(const int32 Index);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getappearanceeyecursor2id"></a>
### GetAppearanceEyeCursor2Id


<!-- auto-summary:methods:GetAppearanceEyeCursor2Id -->

> **Summary.** Returns appearance eye cursor 2 id.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetAppearanceEyeCursor2Id(const int32 Value);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-expandplayerhasitemkind"></a>
### ExpandPlayerHasItemKind


<!-- auto-summary:methods:ExpandPlayerHasItemKind -->

> **Summary.** Performs expand player has item kind using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static bool ExpandPlayerHasItemKind(const UObject* WorldContextObject, const EItemKind InKind, const int32 InWork, const bool bIsAbyss, const bool bCheckItembox, const bool bCheckImportant);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `InKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| `InWork` | Input | `const int32` | — |
| `bIsAbyss` | Input | `const bool` | — |
| `bCheckItembox` | Input | `const bool` | — |
| `bCheckImportant` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-equalequal_equipcostume"></a>
### EqualEqual_EquipCostume


<!-- auto-summary:methods:EqualEqual_EquipCostume -->

> **Summary.** Compares two equip costume values for equality.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool EqualEqual_EquipCostume(const FMIAEquipCostume& A, const FMIAEquipCostume& B);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `A` | Input | `const FMIAEquipCostume&` | [FMIAEquipCostume](MIAEquipCostume.md) |
| `B` | Input | `const FMIAEquipCostume&` | [FMIAEquipCostume](MIAEquipCostume.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-equalequal_characterappearance"></a>
### EqualEqual_CharacterAppearance


<!-- auto-summary:methods:EqualEqual_CharacterAppearance -->

> **Summary.** Compares two character appearance values for equality.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool EqualEqual_CharacterAppearance(const FMIACharacterAppearance& A, const FMIACharacterAppearance& B);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `A` | Input | `const FMIACharacterAppearance&` | [FMIACharacterAppearance](MIACharacterAppearance.md) |
| `B` | Input | `const FMIACharacterAppearance&` | [FMIACharacterAppearance](MIACharacterAppearance.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-convmakingiteminfo"></a>
### ConvMakingItemInfo


<!-- auto-summary:methods:ConvMakingItemInfo -->

> **Summary.** Handles conv making item info.

```cpp
UFUNCTION(BlueprintCallable)
static void ConvMakingItemInfo(const EMakingItem Item, const int32 Cursor, EMakingItem& Kind, int32& Index);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const EMakingItem` | [EMakingItem](EMakingItem.md) |
| `Cursor` | Input | `const int32` | — |
| `Kind` | Output reference | `EMakingItem&` | [EMakingItem](EMakingItem.md) |
| `Index` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-convdisplayvalueofgauge"></a>
### ConvDisplayValueOfGauge


<!-- auto-summary:methods:ConvDisplayValueOfGauge -->

> **Summary.** Handles conv display value of gauge.

```cpp
UFUNCTION(BlueprintCallable)
static float ConvDisplayValueOfGauge(const float Value);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `const float` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calchealthrate"></a>
### CalcHealthRate


<!-- auto-summary:methods:CalcHealthRate -->

> **Summary.** Fractional positive health counts as at least one.

```cpp
UFUNCTION(BlueprintCallable)
static float CalcHealthRate(const float Health, const float MaxHealth);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Health` | Input | `const float` | — |
| `MaxHealth` | Input | `const float` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcexplorerlv"></a>
### CalcExplorerLv


<!-- auto-summary:methods:CalcExplorerLv -->

> **Summary.** Calculates explorer lv.

```cpp
UFUNCTION(BlueprintCallable)
static void CalcExplorerLv(const int32 OrgLv, const int32 OrgExp, const int32 AddExp, int32& ResultLv, int32& ResultExp);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OrgLv` | Input | `const int32` | — |
| `OrgExp` | Input | `const int32` | — |
| `AddExp` | Input | `const int32` | — |
| `ResultLv` | Output reference | `int32&` | — |
| `ResultExp` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-adjustmentname"></a>
### AdjustmentName


<!-- auto-summary:methods:AdjustmentName -->

> **Summary.** Returns a player name formatted for the selected display language.

```cpp
UFUNCTION(BlueprintCallable)
static void AdjustmentName(const FString& inString, bool& bCanSet, FString& OutString);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inString` | Input | `const FString&` | — |
| `bCanSet` | Output reference | `bool&` | — |
| `OutString` | Output reference | `FString&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
