# UMIADatabaseFunctionLibrary

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides reusable database helper functions; extends blueprint function library.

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


<!-- auto-summary:methods:NotEqual_MIAItem -->

> **Summary.** The four comparisons are the inverse of EqualEqual_MIAItem.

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


<!-- auto-summary:methods:MakeMIAItem -->

> **Summary.** Creates an inventory item with ID, quantity and work value, then fills supported metadata.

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


<!-- auto-summary:methods:IsWeaponSlot -->

> **Summary.** Zero or missing ID returns false.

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


<!-- auto-summary:methods:IsTutorialGid -->

> **Summary.** Checks whether the tutorial ID is a valid tutorial record.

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


<!-- auto-summary:methods:IsSynthesizeItem -->

> **Summary.** Returns the matching skill ID.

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


<!-- auto-summary:methods:IsShowWeight -->

> **Summary.** Checks whether the item weight should be displayed.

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


<!-- auto-summary:methods:IsShowGetRareEffect -->

> **Summary.** Checks whether the item should show the rare-acquisition effect.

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


<!-- auto-summary:methods:IsShowBulletMark -->

> **Summary.** Zero or missing ID returns false.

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


<!-- auto-summary:methods:IsShopDisplayWhistle -->

> **Summary.** This check uses an exact release condition, including zero.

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


<!-- auto-summary:methods:IsSettingItem -->

> **Summary.** Zero or missing ID returns false.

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


<!-- auto-summary:methods:IsRelicItem -->

> **Summary.** Checks whether the item is a relic.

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


<!-- auto-summary:methods:IsPictureBookProtist -->

> **Summary.** Checks whether the protist appears in the picture book.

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


<!-- auto-summary:methods:IsItemThrownAway -->

> **Summary.** Zero or missing ID returns false.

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


<!-- auto-summary:methods:IsItemShowNumber -->

> **Summary.** Checks whether the item displays a stack count.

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


<!-- auto-summary:methods:IsInSubpack -->

> **Summary.** Reports whether in subpack is true.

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


<!-- auto-summary:methods:IsImportantItem -->

> **Summary.** Checks whether the item row is marked as an important item.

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


<!-- auto-summary:methods:IsExplorationUnionWhistle -->

> **Summary.** Checks whether a quest row matches the exploration-union term and requested whistle rank.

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


<!-- auto-summary:methods:IsExistCostumeData -->

> **Summary.** Both item kinds are checked for values 8 through 12.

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


<!-- auto-summary:methods:IsDurableValue -->

> **Summary.** Checks whether the item uses durability.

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


<!-- auto-summary:methods:IsCuisineItem -->

> **Summary.** Checks whether the item is a cuisine item.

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


<!-- auto-summary:methods:IsAcceEffectMultiply -->

> **Summary.** Identifies stamina and satiety accessory effects as multiplicative bonuses.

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


<!-- auto-summary:methods:InterpretIconMessage -->

> **Summary.** Parses @ plus two hex digits.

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


<!-- auto-summary:methods:GetWeaponOffensive -->

> **Summary.** Returns weapon offense.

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


<!-- auto-summary:methods:GetWeaponGideButtonIds -->

> **Summary.** Returns weapon gide button ids.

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


<!-- auto-summary:methods:GetTutorialListOfFlagNo -->

> **Summary.** Returns ids.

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


<!-- auto-summary:methods:GetTutorialList -->

> **Summary.** Returns tutorial list.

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


<!-- auto-summary:methods:GetTutorialInfo -->

> **Summary.** Returns tutorial info.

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


<!-- auto-summary:methods:GetTradePrice -->

> **Summary.** Returns trade price.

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


<!-- auto-summary:methods:GetSyntheticIdListByCategory -->

> **Summary.** Cuisine delegates to cooking recipes.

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


<!-- auto-summary:methods:GetSyntheticIdList -->

> **Summary.** DT_SyntheticItem in row order, projecting ID.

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


<!-- auto-summary:methods:GetSynthesizeItemIndex -->

> **Summary.** ID zero and missing rows both yield -1.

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


<!-- auto-summary:methods:GetSupporterVoiceTable -->

> **Summary.** Rebuilds 23 voice buckets by character, game mode and kind.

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


<!-- auto-summary:methods:GetSupporterName -->

> **Summary.** Returns supporter name.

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


<!-- auto-summary:methods:GetSupporterLvParameter -->

> **Summary.** Returns supporter lv parameter.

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


<!-- auto-summary:methods:GetSkillIdList -->

> **Summary.** Returns ids.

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


<!-- auto-summary:methods:GetSameMonsterList -->

> **Summary.** Returns the paired alias IDs for monsters 1370 and 1371.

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


<!-- auto-summary:methods:GetSameFishList -->

> **Summary.** Returns database-group fish aliases, or the requested ID when no group exists.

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


<!-- auto-summary:methods:GetRelicIdList -->

> **Summary.** DT_ItemInfomation in row order, projecting ID.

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


<!-- auto-summary:methods:GetRelicGradeIconId -->

> **Summary.** Maps a relic grade to its interface icon identifier.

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


<!-- auto-summary:methods:GetQuestList -->

> **Summary.** DT_QuestInfomation in row order, projecting ID.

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


<!-- auto-summary:methods:GetProtistName -->

> **Summary.** Monster lookup falls back to character 560.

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


<!-- auto-summary:methods:GetPictureBookList -->

> **Summary.** Categories 0 and 1 enumerate protist and character rows.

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


<!-- auto-summary:methods:GetPictureBookItemList -->

> **Summary.** DT_ItemInfomation in row order, projecting ID.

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


<!-- auto-summary:methods:GetNextLvNeedExp -->

> **Summary.** Returns next lv need exp.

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


<!-- auto-summary:methods:GetMonsterName -->

> **Summary.** Returns monster name.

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


<!-- auto-summary:methods:GetMonsterList -->

> **Summary.** DT_MonsterInfomation in row order, projecting ID.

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


<!-- auto-summary:methods:GetMIAThrowingEffect -->

> **Summary.** Returns the throwing-effect row for an item ID, or a default row.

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


<!-- auto-summary:methods:GetMIASyntheticItemInfo -->

> **Summary.** Returns mia synthetic item info.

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


<!-- auto-summary:methods:GetMIASupporterInfo -->

> **Summary.** Returns mia supporter info.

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


<!-- auto-summary:methods:GetMIASkillInfo -->

> **Summary.** Returns mia skill info.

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


<!-- auto-summary:methods:GetMIAQuestInfo -->

> **Summary.** Returns mia quest info.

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


<!-- auto-summary:methods:GetMIAPictureBookInfo -->

> **Summary.** ID 1000 switches to the protist table.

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


<!-- auto-summary:methods:GetMIAMonsterInfomation -->

> **Summary.** Returns mia monster infomation.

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


<!-- auto-summary:methods:GetMIAModularCharaInfo -->

> **Summary.** Returns mia modular chara info.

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


<!-- auto-summary:methods:GetMIAMapName -->

> **Summary.** Returns mia map name.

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


<!-- auto-summary:methods:GetMIAMapInfomation -->

> **Summary.** Returns mia map infomation.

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


<!-- auto-summary:methods:GetMIALocationDescription -->

> **Summary.** Returns mia location description.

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


<!-- auto-summary:methods:GetMIAItemInfomation -->

> **Summary.** Returns mia item infomation.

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


<!-- auto-summary:methods:GetMIAItemBPInfo -->

> **Summary.** Copies the full item Blueprint row including the soft class reference, or its defaults.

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


<!-- auto-summary:methods:GetMIAFishInfomation -->

> **Summary.** Returns mia fish infomation.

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


<!-- auto-summary:methods:GetMIACookingRecipeInfo -->

> **Summary.** Returns mia cooking recipe info.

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


<!-- auto-summary:methods:GetMIACharacterName -->

> **Summary.** Returns mia character name.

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


<!-- auto-summary:methods:GetMIACharacterInfomation -->

> **Summary.** Returns mia character infomation.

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


<!-- auto-summary:methods:GetMIAAccessoryEffect -->

> **Summary.** Returns mia accessory effect.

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


<!-- auto-summary:methods:GetMapPointDepth -->

> **Summary.** Returns map point depth.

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


<!-- auto-summary:methods:GetMappingAreaInfo -->

> **Summary.** Returns mapping area info.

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


<!-- auto-summary:methods:GetMapIdListInTheFloor -->

> **Summary.** Returns map id list in the floor.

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


<!-- auto-summary:methods:GetMapChangeCost -->

> **Summary.** Returns cost.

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


<!-- auto-summary:methods:GetLvParameter -->

> **Summary.** Returns level parameters for the requested level, or default values when unavailable.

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


<!-- auto-summary:methods:GetItemWeaponKind -->

> **Summary.** Returns item weapon kind data or state.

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


<!-- auto-summary:methods:GetItemRelicExp -->

> **Summary.** Returns item relic exp.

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


<!-- auto-summary:methods:GetItemRecoveryInfo -->

> **Summary.** Cuisine or property bit 5 permits copying the four recipe recovery fields.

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


<!-- auto-summary:methods:GetItemName -->

> **Summary.** Returns item name.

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


<!-- auto-summary:methods:GetItemIndex -->

> **Summary.** Returns item index data or state.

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


<!-- auto-summary:methods:GetItemIdList -->

> **Summary.** DT_ItemInfomation in row order, projecting ID.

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


<!-- auto-summary:methods:GetItemIconId -->

> **Summary.** Returns item icon id.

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


<!-- auto-summary:methods:GetInterDeviceDefeatRewardList -->

> **Summary.** Rolls use the sum of all probabilities and local mutable row limits.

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


<!-- auto-summary:methods:GetFishList -->

> **Summary.** Returns fish IDs in data-table row order.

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


<!-- auto-summary:methods:GetFastTravelCost -->

> **Summary.** Returns fast travel cost.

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


<!-- auto-summary:methods:GetEventMessage -->

> **Summary.** Returns event message.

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


<!-- auto-summary:methods:GetEquipAccessoryMax -->

> **Summary.** Whistle values 2 through 6 map to the five explicit capacity constants.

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


<!-- auto-summary:methods:GetEnemyBitingTime -->

> **Summary.** Bait row format and -1 missing-row return confirmed in native code.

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


<!-- auto-summary:methods:GetDurableRate -->

> **Summary.** Writes the information.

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


<!-- auto-summary:methods:GetDisplayItemList -->

> **Summary.** DT_ItemInfomation in row order, projecting ID.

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


<!-- auto-summary:methods:GetDetailIconItemKind -->

> **Summary.** Returns the requested value.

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


<!-- auto-summary:methods:GetDefeatRewardList -->

> **Summary.** Samples with replacement, merging matching IDs into the first stack in draw order.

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


<!-- auto-summary:methods:GetDefeatRewardItemList -->

> **Summary.** Returns defeat reward item list.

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


<!-- auto-summary:methods:GetDefeatRewardIdList -->

> **Summary.** DT_DefeatReward in row order, projecting ItemId.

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


<!-- auto-summary:methods:GetCookingRecipetList -->

> **Summary.** DT_CookingRecipe in row order, projecting ID.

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


<!-- auto-summary:methods:GetCookingRecipeIndex -->

> **Summary.** Returns cooking recipe index data or state.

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


<!-- auto-summary:methods:GetCookingMakeSeNo -->

> **Summary.** Returns cooking make se no.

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


<!-- auto-summary:methods:GetConvQuestExplanation -->

> **Summary.** Returns conv quest explanation.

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


<!-- auto-summary:methods:GetCharacterList -->

> **Summary.** DT_CharaInfomation in row order, projecting ID.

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


<!-- auto-summary:methods:GetCharacterIndex -->

> **Summary.** ID zero and missing rows both yield -1.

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


<!-- auto-summary:methods:EqualEqual_MIAItem -->

> **Summary.** Compares four 32-bit fields including the unreflected equipment reservation.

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


<!-- auto-summary:methods:ConvertItemKindFromWeaponKind -->

> **Summary.** Maps weapon-kind enum values to inventory item kinds; unsupported values return IK_Not.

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


<!-- auto-summary:methods:CanUseItem -->

> **Summary.** Checks whether use item is allowed.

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


<!-- auto-summary:methods:CanCancelQuest -->

> **Summary.** Checks whether cancel quest is allowed.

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
