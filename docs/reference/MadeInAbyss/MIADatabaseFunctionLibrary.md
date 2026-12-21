# UMIADatabaseFunctionLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIADatabaseFunctionLibrary">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIADatabaseFunctionLibrary : public UBlueprintFunctionLibrary
```

## Inheritance and interfaces

- `UBlueprintFunctionLibrary` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [NotEqual_MIAItem](#fn-notequal_miaitem) | pure; static |
| [MakeMIAItem](#fn-makemiaitem) | pure; static |
| [IsWeaponSlot](#fn-isweaponslot) | pure; static |
| [IsTutorialGid](#fn-istutorialgid) | pure; static |
| [IsSynthesizeItem](#fn-issynthesizeitem) | callable; static |
| [IsShowWeight](#fn-isshowweight) | pure; static |
| [IsShowGetRareEffect](#fn-isshowgetrareeffect) | pure; static |
| [IsShowBulletMark](#fn-isshowbulletmark) | pure; static |
| [IsShopDisplayWhistle](#fn-isshopdisplaywhistle) | pure; static |
| [IsSettingItem](#fn-issettingitem) | pure; static |
| [IsRelicItem](#fn-isrelicitem) | pure; static |
| [IsPictureBookProtist](#fn-ispicturebookprotist) | pure; static |
| [IsItemThrownAway](#fn-isitemthrownaway) | pure; static |
| [IsItemShowNumber](#fn-isitemshownumber) | pure; static |
| [IsInSubpack](#fn-isinsubpack) | callable; static |
| [IsImportantItem](#fn-isimportantitem) | callable; static |
| [IsExplorationUnionWhistle](#fn-isexplorationunionwhistle) | pure; static |
| [IsExistCostumeData](#fn-isexistcostumedata) | pure; static |
| [IsDurableValue](#fn-isdurablevalue) | pure; static |
| [IsCuisineItem](#fn-iscuisineitem) | pure; static |
| [IsAcceEffectMultiply](#fn-isacceeffectmultiply) | pure; static |
| [InterpretIconMessage](#fn-interpreticonmessage) | callable; static |
| [GetWeaponOffensive](#fn-getweaponoffensive) | pure; static |
| [GetWeaponGideButtonIds](#fn-getweapongidebuttonids) | callable; static |
| [GetTutorialListOfFlagNo](#fn-gettutoriallistofflagno) | callable; static |
| [GetTutorialList](#fn-gettutoriallist) | callable; static |
| [GetTutorialInfo](#fn-gettutorialinfo) | callable; static |
| [GetTradePrice](#fn-gettradeprice) | pure; static |
| [GetSyntheticIdListByCategory](#fn-getsyntheticidlistbycategory) | callable; static |
| [GetSyntheticIdList](#fn-getsyntheticidlist) | callable; static |
| [GetSynthesizeItemIndex](#fn-getsynthesizeitemindex) | callable; static |
| [GetSupporterVoiceTable](#fn-getsupportervoicetable) | callable; static |
| [GetSupporterName](#fn-getsupportername) | callable; static |
| [GetSupporterLvParameter](#fn-getsupporterlvparameter) | callable; static |
| [GetSkillIdList](#fn-getskillidlist) | callable; static |
| [GetSameMonsterList](#fn-getsamemonsterlist) | callable; static |
| [GetSameFishList](#fn-getsamefishlist) | callable; static |
| [GetRelicIdList](#fn-getrelicidlist) | callable; static |
| [GetRelicGradeIconId](#fn-getrelicgradeiconid) | pure; static |
| [GetQuestList](#fn-getquestlist) | callable; static |
| [GetProtistName](#fn-getprotistname) | pure; static |
| [GetPictureBookList](#fn-getpicturebooklist) | callable; static |
| [GetPictureBookItemList](#fn-getpicturebookitemlist) | callable; static |
| [GetNextLvNeedExp](#fn-getnextlvneedexp) | callable; static |
| [GetMonsterName](#fn-getmonstername) | pure; static |
| [GetMonsterList](#fn-getmonsterlist) | callable; static |
| [GetMIAThrowingEffect](#fn-getmiathrowingeffect) | callable; static |
| [GetMIASyntheticItemInfo](#fn-getmiasyntheticiteminfo) | callable; static |
| [GetMIASupporterInfo](#fn-getmiasupporterinfo) | callable; static |
| [GetMIASkillInfo](#fn-getmiaskillinfo) | callable; static |
| [GetMIAQuestInfo](#fn-getmiaquestinfo) | callable; static |
| [GetMIAPictureBookInfo](#fn-getmiapicturebookinfo) | callable; static |
| [GetMIAMonsterInfomation](#fn-getmiamonsterinfomation) | callable; static |
| [GetMIAModularCharaInfo](#fn-getmiamodularcharainfo) | callable; static |
| [GetMIAMapName](#fn-getmiamapname) | pure; static |
| [GetMIAMapInfomation](#fn-getmiamapinfomation) | callable; static |
| [GetMIALocationDescription](#fn-getmialocationdescription) | callable; static |
| [GetMIAItemInfomation](#fn-getmiaiteminfomation) | callable; static |
| [GetMIAItemBPInfo](#fn-getmiaitembpinfo) | callable; static |
| [GetMIAFishInfomation](#fn-getmiafishinfomation) | callable; static |
| [GetMIACookingRecipeInfo](#fn-getmiacookingrecipeinfo) | callable; static |
| [GetMIACharacterName](#fn-getmiacharactername) | callable; static |
| [GetMIACharacterInfomation](#fn-getmiacharacterinfomation) | callable; static |
| [GetMIAAccessoryEffect](#fn-getmiaaccessoryeffect) | callable; static |
| [GetMapPointDepth](#fn-getmappointdepth) | pure; static |
| [GetMappingAreaInfo](#fn-getmappingareainfo) | callable; static |
| [GetMapIdListInTheFloor](#fn-getmapidlistinthefloor) | pure; static |
| [GetMapChangeCost](#fn-getmapchangecost) | pure; static |
| [GetLvParameter](#fn-getlvparameter) | callable; static |
| [GetItemWeaponKind](#fn-getitemweaponkind) | callable; static |
| [GetItemRelicExp](#fn-getitemrelicexp) | pure; static |
| [GetItemRecoveryInfo](#fn-getitemrecoveryinfo) | callable; static |
| [GetItemName](#fn-getitemname) | pure; static |
| [GetItemIndex](#fn-getitemindex) | pure; static |
| [GetItemIdList](#fn-getitemidlist) | callable; static |
| [GetItemIconId](#fn-getitemiconid) | callable; static |
| [GetInterDeviceDefeatRewardList](#fn-getinterdevicedefeatrewardlist) | callable; static |
| [GetFishList](#fn-getfishlist) | callable; static |
| [GetFastTravelCost](#fn-getfasttravelcost) | pure; static |
| [GetEventMessage](#fn-geteventmessage) | callable; static |
| [GetEquipAccessoryMax](#fn-getequipaccessorymax) | pure; static |
| [GetEnemyBitingTime](#fn-getenemybitingtime) | callable; static |
| [GetDurableRate](#fn-getdurablerate) | pure; static |
| [GetDisplayItemList](#fn-getdisplayitemlist) | callable; static |
| [GetDetailIconItemKind](#fn-getdetailiconitemkind) | callable; static |
| [GetDefeatRewardList](#fn-getdefeatrewardlist) | callable; static |
| [GetDefeatRewardItemList](#fn-getdefeatrewarditemlist) | callable; static |
| [GetDefeatRewardIdList](#fn-getdefeatrewardidlist) | callable; static |
| [GetCookingRecipetList](#fn-getcookingrecipetlist) | callable; static |
| [GetCookingRecipeIndex](#fn-getcookingrecipeindex) | pure; static |
| [GetCookingMakeSeNo](#fn-getcookingmakeseno) | pure; static |
| [GetConvQuestExplanation](#fn-getconvquestexplanation) | callable; static |
| [GetCharacterList](#fn-getcharacterlist) | callable; static |
| [GetCharacterIndex](#fn-getcharacterindex) | pure; static |
| [EqualEqual_MIAItem](#fn-equalequal_miaitem) | pure; static |
| [ConvertItemKindFromWeaponKind](#fn-convertitemkindfromweaponkind) | callable; static |
| [CanUseItem](#fn-canuseitem) | pure; static |
| [CanCancelQuest](#fn-cancancelquest) | pure; static |

<a id="fn-notequal_miaitem"></a>
### NotEqual_MIAItem

Header line 44 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool NotEqual_MIAItem(const FMIAItem& A, const FMIAItem& B);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `A` | Input | `const FMIAItem&` | [FMIAItem](MIAItem.md) |
| `B` | Input | `const FMIAItem&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-makemiaitem"></a>
### MakeMIAItem

Header line 47 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FMIAItem MakeMIAItem(const int32 ID, const int32 Num, const int32 Work);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| `Work` | Input | `const int32` | — |
| Return value | Output | `FMIAItem` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isweaponslot"></a>
### IsWeaponSlot

Header line 50 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsWeaponSlot(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-istutorialgid"></a>
### IsTutorialGid

Header line 53 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsTutorialGid(const int32 Gid);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Gid` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-issynthesizeitem"></a>
### IsSynthesizeItem

Header line 56 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 IsSynthesizeItem(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isshowweight"></a>
### IsShowWeight

Header line 59 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsShowWeight(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isshowgetrareeffect"></a>
### IsShowGetRareEffect

Header line 62 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsShowGetRareEffect(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isshowbulletmark"></a>
### IsShowBulletMark

Header line 65 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsShowBulletMark(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isshopdisplaywhistle"></a>
### IsShopDisplayWhistle

Header line 68 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsShopDisplayWhistle(const ERetailersKind Retailers, const EWhistleRank Whistle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Retailers` | Input | `const ERetailersKind` | [ERetailersKind](ERetailersKind.md) |
| `Whistle` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-issettingitem"></a>
### IsSettingItem

Header line 71 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsSettingItem(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isrelicitem"></a>
### IsRelicItem

Header line 74 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsRelicItem(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ispicturebookprotist"></a>
### IsPictureBookProtist

Header line 77 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsPictureBookProtist(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isitemthrownaway"></a>
### IsItemThrownAway

Header line 80 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsItemThrownAway(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isitemshownumber"></a>
### IsItemShowNumber

Header line 83 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsItemShowNumber(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isinsubpack"></a>
### IsInSubpack

Header line 86 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool IsInSubpack(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isimportantitem"></a>
### IsImportantItem

Header line 89 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static bool IsImportantItem(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isexplorationunionwhistle"></a>
### IsExplorationUnionWhistle

Header line 92 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsExplorationUnionWhistle(const EWhistleRank Whistle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Whistle` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isexistcostumedata"></a>
### IsExistCostumeData

Header line 95 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsExistCostumeData(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isdurablevalue"></a>
### IsDurableValue

Header line 98 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsDurableValue(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-iscuisineitem"></a>
### IsCuisineItem

Header line 101 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsCuisineItem(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isacceeffectmultiply"></a>
### IsAcceEffectMultiply

Header line 104 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool IsAcceEffectMultiply(const EAccEffectKind Effect);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Effect` | Input | `const EAccEffectKind` | [EAccEffectKind](EAccEffectKind.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-interpreticonmessage"></a>
### InterpretIconMessage

Header line 107 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<FIconMessageInfomation> InterpretIconMessage(const FString& Message);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Message` | Input | `const FString&` | — |
| Return value | Output | `TArray<FIconMessageInfomation>` | [FIconMessageInfomation](IconMessageInfomation.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getweaponoffensive"></a>
### GetWeaponOffensive

Header line 110 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static float GetWeaponOffensive(const int32 ID, const int32 BulletID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `BulletID` | Input | `const int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getweapongidebuttonids"></a>
### GetWeaponGideButtonIds

Header line 113 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetWeaponGideButtonIds(const int32 ID, const bool bAttention);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `bAttention` | Input | `const bool` | — |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettutoriallistofflagno"></a>
### GetTutorialListOfFlagNo

Header line 116 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetTutorialListOfFlagNo(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettutoriallist"></a>
### GetTutorialList

Header line 119 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetTutorialList();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettutorialinfo"></a>
### GetTutorialInfo

Header line 122 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIATutorialInfo GetTutorialInfo(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIATutorialInfo` | [FMIATutorialInfo](MIATutorialInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettradeprice"></a>
### GetTradePrice

Header line 125 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetTradePrice(const int32 ID, const bool bSell);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `bSell` | Input | `const bool` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsyntheticidlistbycategory"></a>
### GetSyntheticIdListByCategory

Header line 128 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetSyntheticIdListByCategory(const ESyntheticCategory Category);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Category` | Input | `const ESyntheticCategory` | [ESyntheticCategory](ESyntheticCategory.md) |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsyntheticidlist"></a>
### GetSyntheticIdList

Header line 131 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetSyntheticIdList();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsynthesizeitemindex"></a>
### GetSynthesizeItemIndex

Header line 134 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 GetSynthesizeItemIndex(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsupportervoicetable"></a>
### GetSupporterVoiceTable

Header line 137 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static void GetSupporterVoiceTable(FMIASupporterVoiceTable& VoiceTable, const int32 CharaID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `VoiceTable` | Output reference | `FMIASupporterVoiceTable&` | [FMIASupporterVoiceTable](MIASupporterVoiceTable.md) |
| `CharaID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsupportername"></a>
### GetSupporterName

Header line 140 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FText GetSupporterName(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsupporterlvparameter"></a>
### GetSupporterLvParameter

Header line 143 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIALvParameter GetSupporterLvParameter(const int32 ID, const int32 Level);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Level` | Input | `const int32` | — |
| Return value | Output | `FMIALvParameter` | [FMIALvParameter](MIALvParameter.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getskillidlist"></a>
### GetSkillIdList

Header line 146 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetSkillIdList();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsamemonsterlist"></a>
### GetSameMonsterList

Header line 149 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetSameMonsterList(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsamefishlist"></a>
### GetSameFishList

Header line 152 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetSameFishList(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getrelicidlist"></a>
### GetRelicIdList

Header line 155 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetRelicIdList();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getrelicgradeiconid"></a>
### GetRelicGradeIconId

Header line 158 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetRelicGradeIconId(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getquestlist"></a>
### GetQuestList

Header line 161 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetQuestList();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getprotistname"></a>
### GetProtistName

Header line 164 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FText GetProtistName(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpicturebooklist"></a>
### GetPictureBookList

Header line 167 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetPictureBookList(const EPBCategory Category);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Category` | Input | `const EPBCategory` | [EPBCategory](EPBCategory.md) |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpicturebookitemlist"></a>
### GetPictureBookItemList

Header line 170 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetPictureBookItemList(const bool bRelic);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bRelic` | Input | `const bool` | — |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getnextlvneedexp"></a>
### GetNextLvNeedExp

Header line 173 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 GetNextLvNeedExp(const int32 Lv);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Lv` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmonstername"></a>
### GetMonsterName

Header line 176 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FText GetMonsterName(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmonsterlist"></a>
### GetMonsterList

Header line 179 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetMonsterList();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiathrowingeffect"></a>
### GetMIAThrowingEffect

Header line 182 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIAThrowingEffect GetMIAThrowingEffect(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIAThrowingEffect` | [FMIAThrowingEffect](MIAThrowingEffect.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiasyntheticiteminfo"></a>
### GetMIASyntheticItemInfo

Header line 185 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIASyntheticItemInfo GetMIASyntheticItemInfo(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIASyntheticItemInfo` | [FMIASyntheticItemInfo](MIASyntheticItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiasupporterinfo"></a>
### GetMIASupporterInfo

Header line 188 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIASupporterInfo GetMIASupporterInfo(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIASupporterInfo` | [FMIASupporterInfo](MIASupporterInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiaskillinfo"></a>
### GetMIASkillInfo

Header line 191 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIASkillInfomation GetMIASkillInfo(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIASkillInfomation` | [FMIASkillInfomation](MIASkillInfomation.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiaquestinfo"></a>
### GetMIAQuestInfo

Header line 194 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIAQuestInfo GetMIAQuestInfo(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIAQuestInfo` | [FMIAQuestInfo](MIAQuestInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiapicturebookinfo"></a>
### GetMIAPictureBookInfo

Header line 197 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIAPictureBookInfo GetMIAPictureBookInfo(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIAPictureBookInfo` | [FMIAPictureBookInfo](MIAPictureBookInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiamonsterinfomation"></a>
### GetMIAMonsterInfomation

Header line 200 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIAMonsterInfomation GetMIAMonsterInfomation(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIAMonsterInfomation` | [FMIAMonsterInfomation](MIAMonsterInfomation.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiamodularcharainfo"></a>
### GetMIAModularCharaInfo

Header line 203 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIAModularCharaInfo GetMIAModularCharaInfo(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIAModularCharaInfo` | [FMIAModularCharaInfo](MIAModularCharaInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiamapname"></a>
### GetMIAMapName

Header line 206 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FText GetMIAMapName(const int32 ID, const int32 SubId);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `SubId` | Input | `const int32` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiamapinfomation"></a>
### GetMIAMapInfomation

Header line 209 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIAMapInfomation GetMIAMapInfomation(const int32 ID, const int32 SubId);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `SubId` | Input | `const int32` | — |
| Return value | Output | `FMIAMapInfomation` | [FMIAMapInfomation](MIAMapInfomation.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmialocationdescription"></a>
### GetMIALocationDescription

Header line 212 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FText GetMIALocationDescription(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiaiteminfomation"></a>
### GetMIAItemInfomation

Header line 215 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIAItemInfomation GetMIAItemInfomation(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIAItemInfomation` | [FMIAItemInfomation](MIAItemInfomation.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiaitembpinfo"></a>
### GetMIAItemBPInfo

Header line 218 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIAItemBPInfo GetMIAItemBPInfo(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIAItemBPInfo` | [FMIAItemBPInfo](MIAItemBPInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiafishinfomation"></a>
### GetMIAFishInfomation

Header line 221 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIAFishInfomation GetMIAFishInfomation(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIAFishInfomation` | [FMIAFishInfomation](MIAFishInfomation.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiacookingrecipeinfo"></a>
### GetMIACookingRecipeInfo

Header line 224 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIACookingRecipeInfo GetMIACookingRecipeInfo(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIACookingRecipeInfo` | [FMIACookingRecipeInfo](MIACookingRecipeInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiacharactername"></a>
### GetMIACharacterName

Header line 227 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FText GetMIACharacterName(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiacharacterinfomation"></a>
### GetMIACharacterInfomation

Header line 230 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIACharacterInfomation GetMIACharacterInfomation(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIACharacterInfomation` | [FMIACharacterInfomation](MIACharacterInfomation.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiaaccessoryeffect"></a>
### GetMIAAccessoryEffect

Header line 233 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIAAccessoryEffect GetMIAAccessoryEffect(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIAAccessoryEffect` | [FMIAAccessoryEffect](MIAAccessoryEffect.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmappointdepth"></a>
### GetMapPointDepth

Header line 236 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetMapPointDepth(const int32 CurMapID, const int32 NextMapID, const int32 NextSubID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `CurMapID` | Input | `const int32` | — |
| `NextMapID` | Input | `const int32` | — |
| `NextSubID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmappingareainfo"></a>
### GetMappingAreaInfo

Header line 239 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIAMappingAreaInfo GetMappingAreaInfo(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIAMappingAreaInfo` | [FMIAMappingAreaInfo](MIAMappingAreaInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmapidlistinthefloor"></a>
### GetMapIdListInTheFloor

Header line 242 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static void GetMapIdListInTheFloor(TArray<int32>& MapIdList, const int32 Floor);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapIdList` | Output reference | `TArray<int32>&` | — |
| `Floor` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmapchangecost"></a>
### GetMapChangeCost

Header line 245 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FMIAMapChangeCost GetMapChangeCost(const int32 CurMapID, const int32 NextMapID, const int32 NextSubID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `CurMapID` | Input | `const int32` | — |
| `NextMapID` | Input | `const int32` | — |
| `NextSubID` | Input | `const int32` | — |
| Return value | Output | `FMIAMapChangeCost` | [FMIAMapChangeCost](MIAMapChangeCost.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlvparameter"></a>
### GetLvParameter

Header line 248 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIALvParameter GetLvParameter(const int32 Lv);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Lv` | Input | `const int32` | — |
| Return value | Output | `FMIALvParameter` | [FMIALvParameter](MIALvParameter.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemweaponkind"></a>
### GetItemWeaponKind

Header line 251 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static EWeaponKind GetItemWeaponKind(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `EWeaponKind` | [EWeaponKind](EWeaponKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemrelicexp"></a>
### GetItemRelicExp

Header line 254 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetItemRelicExp(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemrecoveryinfo"></a>
### GetItemRecoveryInfo

Header line 257 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIARecoveryInfo GetItemRecoveryInfo(const FMIAItem& Item);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const FMIAItem&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `FMIARecoveryInfo` | [FMIARecoveryInfo](MIARecoveryInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemname"></a>
### GetItemName

Header line 260 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FText GetItemName(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemindex"></a>
### GetItemIndex

Header line 263 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetItemIndex(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemidlist"></a>
### GetItemIdList

Header line 266 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetItemIdList();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemiconid"></a>
### GetItemIconId

Header line 269 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static int32 GetItemIconId(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getinterdevicedefeatrewardlist"></a>
### GetInterDeviceDefeatRewardList

Header line 272 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<FMIAItem> GetInterDeviceDefeatRewardList(const int32 Num);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Num` | Input | `const int32` | — |
| Return value | Output | `TArray<FMIAItem>` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfishlist"></a>
### GetFishList

Header line 275 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetFishList();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfasttravelcost"></a>
### GetFastTravelCost

Header line 278 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static FMIAMapChangeCost GetFastTravelCost(const int32 Layer);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Layer` | Input | `const int32` | — |
| Return value | Output | `FMIAMapChangeCost` | [FMIAMapChangeCost](MIAMapChangeCost.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-geteventmessage"></a>
### GetEventMessage

Header line 281 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FMIAEventMessage GetEventMessage(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIAEventMessage` | [FMIAEventMessage](MIAEventMessage.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getequipaccessorymax"></a>
### GetEquipAccessoryMax

Header line 284 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetEquipAccessoryMax(const EWhistleRank Whistle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Whistle` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getenemybitingtime"></a>
### GetEnemyBitingTime

Header line 287 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static float GetEnemyBitingTime(const int32 ItemId);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdurablerate"></a>
### GetDurableRate

Header line 290 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static float GetDurableRate(const FMIAItem& Item);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const FMIAItem&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdisplayitemlist"></a>
### GetDisplayItemList

Header line 293 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetDisplayItemList(const ERetailersKind ShopKind, const EWhistleRank Whistle);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ShopKind` | Input | `const ERetailersKind` | [ERetailersKind](ERetailersKind.md) |
| `Whistle` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdetailiconitemkind"></a>
### GetDetailIconItemKind

Header line 296 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static EItemKind GetDetailIconItemKind(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `EItemKind` | [EItemKind](EItemKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdefeatrewardlist"></a>
### GetDefeatRewardList

Header line 299 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<FMIAItem> GetDefeatRewardList(const int32 Floor, const int32 Num);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Floor` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| Return value | Output | `TArray<FMIAItem>` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdefeatrewarditemlist"></a>
### GetDefeatRewardItemList

Header line 302 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<FMIAItem> GetDefeatRewardItemList(const EDefeatRewardKind Kind, const int32 Floor, const int32 Num);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EDefeatRewardKind` | [EDefeatRewardKind](EDefeatRewardKind.md) |
| `Floor` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| Return value | Output | `TArray<FMIAItem>` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdefeatrewardidlist"></a>
### GetDefeatRewardIdList

Header line 305 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetDefeatRewardIdList(const int32 Floor);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Floor` | Input | `const int32` | — |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcookingrecipetlist"></a>
### GetCookingRecipetList

Header line 308 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetCookingRecipetList();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcookingrecipeindex"></a>
### GetCookingRecipeIndex

Header line 311 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetCookingRecipeIndex(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcookingmakeseno"></a>
### GetCookingMakeSeNo

Header line 314 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetCookingMakeSeNo(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getconvquestexplanation"></a>
### GetConvQuestExplanation

Header line 317 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static FText GetConvQuestExplanation(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcharacterlist"></a>
### GetCharacterList

Header line 320 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static TArray<int32> GetCharacterList();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcharacterindex"></a>
### GetCharacterIndex

Header line 323 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static int32 GetCharacterIndex(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-equalequal_miaitem"></a>
### EqualEqual_MIAItem

Header line 326 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool EqualEqual_MIAItem(const FMIAItem& A, const FMIAItem& B);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `A` | Input | `const FMIAItem&` | [FMIAItem](MIAItem.md) |
| `B` | Input | `const FMIAItem&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-convertitemkindfromweaponkind"></a>
### ConvertItemKindFromWeaponKind

Header line 329 · C++ access: `public` · callable; static

```cpp
UFUNCTION(BlueprintCallable)
static EItemKind ConvertItemKindFromWeaponKind(const EWeaponKind WpKind);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WpKind` | Input | `const EWeaponKind` | [EWeaponKind](EWeaponKind.md) |
| Return value | Output | `EItemKind` | [EItemKind](EItemKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canuseitem"></a>
### CanUseItem

Header line 332 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool CanUseItem(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cancancelquest"></a>
### CanCancelQuest

Header line 335 · C++ access: `public` · pure; static

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static bool CanCancelQuest(const int32 ID);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
