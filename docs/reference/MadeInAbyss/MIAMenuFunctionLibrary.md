# UMIAMenuFunctionLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides reusable menu helper functions; extends blueprint function library.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMenuFunctionLibrary">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAMenuFunctionLibrary : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [ItemRingListShowControl](#fn-itemringlistshowcontrol) | callable; static |
| [InitSynthesizeInfo](#fn-initsynthesizeinfo) | callable; static |
| [InitEvacuateInfo](#fn-initevacuateinfo) | callable; static |
| [GetTabKindFromStorageSite](#fn-gettabkindfromstoragesite) | pure; static |
| [GetSupporterParameter](#fn-getsupporterparameter) | callable; static |
| [GetSupporterInfomation](#fn-getsupporterinfomation) | callable; static |
| [GetStorageSiteFromTabKind](#fn-getstoragesitefromtabkind) | pure; static |
| [GetSkillIconId](#fn-getskilliconid) | pure; static |
| [GetRingMenuMouseDeadZone](#fn-getringmenumousedeadzone) | pure; static |
| [GetRefineKindNum](#fn-getrefinekindnum) | pure; static |
| [GetRefineKindList](#fn-getrefinekindlist) | callable; static |
| [GetProtistHabitatText](#fn-getprotisthabitattext) | callable; static |
| [GetLogMessage](#fn-getlogmessage) | callable; static |
| [GetItemDetailCategory](#fn-getitemdetailcategory) | callable; static |
| [GetCustomInfoFromSelect](#fn-getcustominfofromselect) | pure; static |
| [GetCompareParam](#fn-getcompareparam) | callable; static |
| [ConvSkillKindFromCharacteristicIconId](#fn-convskillkindfromcharacteristiciconid) | pure; static |
| [ConvertMoveItem](#fn-convertmoveitem) | pure; static |
| [Conv_MIAItemToMIAMenuItemInfo](#fn-conv_miaitemtomiamenuiteminfo) | pure; static |
| [CanClearQuest](#fn-canclearquest) | callable; static; world context |
| [CalcRingFocusIndexForMouse](#fn-calcringfocusindexformouse) | callable; static |
| [CalcRingFocusIndex](#fn-calcringfocusindex) | callable; static |
| [CalcMouseAmount](#fn-calcmouseamount) | callable; static |
| [AppendTexts](#fn-appendtexts) | callable; static |

<a id="fn-itemringlistshowcontrol"></a>
### ItemRingListShowControl


<!-- auto-summary:methods:ItemRingListShowControl -->

> **Summary.** Handles item ring list show control.

```cpp
UFUNCTION(BlueprintCallable)
static void ItemRingListShowControl(const int32 ItemId, const FMIAItemRingMenuInfo& MenuInfo, bool& bIsList, EItemKind& itemKind, TArray<FMIAItem>& ListItems);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| `MenuInfo` | Input | `const FMIAItemRingMenuInfo&` | [FMIAItemRingMenuInfo](MIAItemRingMenuInfo.md) |
| `bIsList` | Output reference | `bool&` | — |
| `itemKind` | Output reference | `EItemKind&` | [EItemKind](EItemKind.md) |
| `ListItems` | Output reference | `TArray<FMIAItem>&` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initsynthesizeinfo"></a>
### InitSynthesizeInfo


<!-- auto-summary:methods:InitSynthesizeInfo -->

> **Summary.** Moves a freshly initialized synthetic entry into the output.

```cpp
UFUNCTION(BlueprintCallable)
static void InitSynthesizeInfo(UPARAM(Ref) FMIASyntheticInfo& Info);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Info` | Input reference (UPARAM Ref) | `FMIASyntheticInfo&` | [FMIASyntheticInfo](MIASyntheticInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initevacuateinfo"></a>
### InitEvacuateInfo


<!-- auto-summary:methods:InitEvacuateInfo -->

> **Summary.** Resets the tab index and releases both arrays.

```cpp
UFUNCTION(BlueprintCallable)
static void InitEvacuateInfo(UPARAM(Ref) FMIAEvacuateItemList& Info);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Info` | Input reference (UPARAM Ref) | `FMIAEvacuateItemList&` | [FMIAEvacuateItemList](MIAEvacuateItemList.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettabkindfromstoragesite"></a>
### GetTabKindFromStorageSite


<!-- auto-summary:methods:GetTabKindFromStorageSite -->

> **Summary.** Returns tab kind from storage site.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static EMenuItemTabKind GetTabKindFromStorageSite(const EStorageSite Site);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Site` | Input | `const EStorageSite` | [EStorageSite](EStorageSite.md) |
| Return value | Output | `EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsupporterparameter"></a>
### GetSupporterParameter


<!-- auto-summary:methods:GetSupporterParameter -->

> **Summary.** Live supporter attributes take precedence over the level row.

```cpp
UFUNCTION(BlueprintCallable)
static void GetSupporterParameter(const int32 ID, const AActor* Actor, float& MaxHealth, float& Health, float& Rate, int32& Offensive, int32& AddOffensive, int32& Defensive, int32& AddDefensive);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Actor` | Input | `const AActor*` | — |
| `MaxHealth` | Output reference | `float&` | — |
| `Health` | Output reference | `float&` | — |
| `Rate` | Output reference | `float&` | — |
| `Offensive` | Output reference | `int32&` | — |
| `AddOffensive` | Output reference | `int32&` | — |
| `Defensive` | Output reference | `int32&` | — |
| `AddDefensive` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsupporterinfomation"></a>
### GetSupporterInfomation


<!-- auto-summary:methods:GetSupporterInfomation -->

> **Summary.** Returns supporter infomation.

```cpp
UFUNCTION(BlueprintCallable)
static void GetSupporterInfomation(const int32 ID, const AActor* Actor, FText& Name, int32& CharaID, EWhistleRank& Whistle, int32& skillId, int32& Level, int32& Exp, int32& NextExp);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Actor` | Input | `const AActor*` | — |
| `Name` | Output reference | `FText&` | — |
| `CharaID` | Output reference | `int32&` | — |
| `Whistle` | Output reference | `EWhistleRank&` | [EWhistleRank](EWhistleRank.md) |
| `skillId` | Output reference | `int32&` | — |
| `Level` | Output reference | `int32&` | — |
| `Exp` | Output reference | `int32&` | — |
| `NextExp` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getstoragesitefromtabkind"></a>
### GetStorageSiteFromTabKind


<!-- auto-summary:methods:GetStorageSiteFromTabKind -->

> **Summary.** Returns storage site from tab kind.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static EStorageSite GetStorageSiteFromTabKind(const EMenuItemTabKind Kind);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| Return value | Output | `EStorageSite` | [EStorageSite](EStorageSite.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getskilliconid"></a>
### GetSkillIconId


<!-- auto-summary:methods:GetSkillIconId -->

> **Summary.** Returns skill icon id.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetSkillIconId(const ESkillSubCategory SubCate);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SubCate` | Input | `const ESkillSubCategory` | [ESkillSubCategory](ESkillSubCategory.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getringmenumousedeadzone"></a>
### GetRingMenuMouseDeadZone


<!-- auto-summary:methods:GetRingMenuMouseDeadZone -->

> **Summary.** Returns ring menu mouse dead zone.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static float GetRingMenuMouseDeadZone();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getrefinekindnum"></a>
### GetRefineKindNum


<!-- auto-summary:methods:GetRefineKindNum -->

> **Summary.** Returns refine kind num.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetRefineKindNum();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getrefinekindlist"></a>
### GetRefineKindList


<!-- auto-summary:methods:GetRefineKindList -->

> **Summary.** Returns found.

```cpp
UFUNCTION(BlueprintCallable)
static TArray<EItemRefineKind> GetRefineKindList(const TArray<uint8>& Bits);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Bits` | Input | `const TArray<uint8>&` | — |
| Return value | Output | `TArray<EItemRefineKind>` | [EItemRefineKind](EItemRefineKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getprotisthabitattext"></a>
### GetProtistHabitatText


<!-- auto-summary:methods:GetProtistHabitatText -->

> **Summary.** Shows up to ShowNum map names, retaining the language-dependent separator on wrapped lines.

```cpp
UFUNCTION(BlueprintCallable)
static TArray<FText> GetProtistHabitatText(const TArray<int32>& Habitat, const int32 ShowNum, const int32 LineMax);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Habitat` | Input | `const TArray<int32>&` | — |
| `ShowNum` | Input | `const int32` | — |
| `LineMax` | Input | `const int32` | — |
| Return value | Output | `TArray<FText>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlogmessage"></a>
### GetLogMessage


<!-- auto-summary:methods:GetLogMessage -->

> **Summary.** Returns log.

```cpp
UFUNCTION(BlueprintCallable)
static FMIABacklog GetLogMessage(const int32 ID, const int32 Work);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Work` | Input | `const int32` | — |
| Return value | Output | `FMIABacklog` | [FMIABacklog](MIABacklog.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemdetailcategory"></a>
### GetItemDetailCategory


<!-- auto-summary:methods:GetItemDetailCategory -->

> **Summary.** Writes the kind.

```cpp
UFUNCTION(BlueprintCallable)
static EItemDetailCategory GetItemDetailCategory(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `EItemDetailCategory` | [EItemDetailCategory](EItemDetailCategory.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcustominfofromselect"></a>
### GetCustomInfoFromSelect


<!-- auto-summary:methods:GetCustomInfoFromSelect -->

> **Summary.** Writes the kind, kind.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static void GetCustomInfoFromSelect(const ESelectItemKind Kind, const int32 Index, EItemRefineKind& RefKind, EItemSortKind& SortKind, EItemSortOrder& Order);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const ESelectItemKind` | [ESelectItemKind](ESelectItemKind.md) |
| `Index` | Input | `const int32` | — |
| `RefKind` | Output reference | `EItemRefineKind&` | [EItemRefineKind](EItemRefineKind.md) |
| `SortKind` | Output reference | `EItemSortKind&` | [EItemSortKind](EItemSortKind.md) |
| `Order` | Output reference | `EItemSortOrder&` | [EItemSortOrder](EItemSortOrder.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcompareparam"></a>
### GetCompareParam


<!-- auto-summary:methods:GetCompareParam -->

> **Summary.** Returns compare param.

```cpp
UFUNCTION(BlueprintCallable)
static float GetCompareParam(const int32 OrgId, const int32 TrgId);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OrgId` | Input | `const int32` | — |
| `TrgId` | Input | `const int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-convskillkindfromcharacteristiciconid"></a>
### ConvSkillKindFromCharacteristicIconId


<!-- auto-summary:methods:ConvSkillKindFromCharacteristicIconId -->

> **Summary.** Handles conv skill kind from characteristic icon id.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static ESkillKind ConvSkillKindFromCharacteristicIconId(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `ESkillKind` | [ESkillKind](ESkillKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-convertmoveitem"></a>
### ConvertMoveItem


<!-- auto-summary:methods:ConvertMoveItem -->

> **Summary.** Converts move item.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FMIAItem ConvertMoveItem(const FMIAMenuItemInfo& MenuItem, const int32 Num);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MenuItem` | Input | `const FMIAMenuItemInfo&` | [FMIAMenuItemInfo](MIAMenuItemInfo.md) |
| `Num` | Input | `const int32` | — |
| Return value | Output | `FMIAItem` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-conv_miaitemtomiamenuiteminfo"></a>
### Conv_MIAItemToMIAMenuItemInfo


<!-- auto-summary:methods:Conv_MIAItemToMIAMenuItemInfo -->

> **Summary.** Handles conv mia item to mia menu item info.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FMIAItem Conv_MIAItemToMIAMenuItemInfo(const FMIAMenuItemInfo& MenuItem);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MenuItem` | Input | `const FMIAMenuItemInfo&` | [FMIAMenuItemInfo](MIAMenuItemInfo.md) |
| Return value | Output | `FMIAItem` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canclearquest"></a>
### CanClearQuest


<!-- auto-summary:methods:CanClearQuest -->

> **Summary.** Only collection quests qualify.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static bool CanClearQuest(const UObject* WorldContextObject, const int32 ID, const bool bAbyss);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `const UObject*` | — |
| `ID` | Input | `const int32` | — |
| `bAbyss` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcringfocusindexformouse"></a>
### CalcRingFocusIndexForMouse


<!-- auto-summary:methods:CalcRingFocusIndexForMouse -->

> **Summary.** Calculates ring focus index for mouse.

```cpp
UFUNCTION(BlueprintCallable)
static int32 CalcRingFocusIndexForMouse(const float Deg, const TArray<float>& Angles);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Deg` | Input | `const float` | — |
| `Angles` | Input | `const TArray<float>&` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcringfocusindex"></a>
### CalcRingFocusIndex


<!-- auto-summary:methods:CalcRingFocusIndex -->

> **Summary.** Calculates ring focus index.

```cpp
UFUNCTION(BlueprintCallable)
static int32 CalcRingFocusIndex(const float Deg, const TArray<float>& Angles);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Deg` | Input | `const float` | — |
| `Angles` | Input | `const TArray<float>&` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calcmouseamount"></a>
### CalcMouseAmount


<!-- auto-summary:methods:CalcMouseAmount -->

> **Summary.** Calculates mouse amount.

```cpp
UFUNCTION(BlueprintCallable)
static FVector2D CalcMouseAmount(const FVector2D Amount);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Amount` | Input | `const FVector2D` | — |
| Return value | Output | `FVector2D` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-appendtexts"></a>
### AppendTexts


<!-- auto-summary:methods:AppendTexts -->

> **Summary.** Handles append texts.

```cpp
UFUNCTION(BlueprintCallable)
static FText AppendTexts(const TArray<FText>& InTexts, const int32 ShowMax);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InTexts` | Input | `const TArray<FText>&` | — |
| `ShowMax` | Input | `const int32` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
