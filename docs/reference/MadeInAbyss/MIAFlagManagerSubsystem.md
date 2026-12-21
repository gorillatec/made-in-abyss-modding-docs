# UMIAFlagManagerSubsystem

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores map progress, unlock flags, picture-book discoveries, and collection state.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAFlagManagerSubsystem">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAFlagManagerSubsystem : public UGameInstanceSubsystem
```

## Inheritance and interfaces

- `UGameInstanceSubsystem` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateNewDisplay](#fn-updatenewdisplay) | callable |
| [UpdateCaveUnionRank](#fn-updatecaveunionrank) | callable |
| [UnmarkPoint](#fn-unmarkpoint) | callable |
| [TriggerRisingLoad](#fn-triggerrisingload) | callable |
| [SyntheticFlagOn](#fn-syntheticflagon) | callable |
| [StageFlagOn](#fn-stageflagon) | callable |
| [SetShopDisplayWhistle](#fn-setshopdisplaywhistle) | callable |
| [SetReleaseMonsterWeakness](#fn-setreleasemonsterweakness) | callable |
| [SetOrthPlaceRelease](#fn-setorthplacerelease) | callable |
| [SetOrthPlaceEventMark](#fn-setorthplaceeventmark) | callable |
| [SetMappingLink](#fn-setmappinglink) | callable |
| [SetEncounteMonster](#fn-setencountemonster) | callable |
| [SetCaveUnionWhistle](#fn-setcaveunionwhistle) | callable |
| [ReturnOrth](#fn-returnorth) | callable |
| [ReleaseRecipe](#fn-releaserecipe) | callable |
| [ReleaseProtistAllInfo](#fn-releaseprotistallinfo) | callable |
| [ReleaseFish](#fn-releasefish) | callable |
| [ReleasedAllPictureBook](#fn-releasedallpicturebook) | callable |
| [ReleaseCollectMonsterInfo](#fn-releasecollectmonsterinfo) | callable |
| [ReleaseCharacter](#fn-releasecharacter) | callable |
| [ObtainItemFlagOn](#fn-obtainitemflagon) | callable |
| [NewSynthesizedItemFlagOff](#fn-newsynthesizeditemflagoff) | callable |
| [NewRecipeFlagOff](#fn-newrecipeflagoff) | callable |
| [NewQuestFlagOff](#fn-newquestflagoff) | callable |
| [NewPictureBookFlagOff](#fn-newpicturebookflagoff) | callable |
| [NewItemFlagOff](#fn-newitemflagoff) | callable |
| [MarkPoint](#fn-markpoint) | callable |
| [IsTriggeredRisingLoad](#fn-istriggeredrisingload) | pure |
| [IsSynthesizedItem](#fn-issynthesizeditem) | pure |
| [IsReleasedRecipe](#fn-isreleasedrecipe) | pure |
| [IsReleasedProtistInfo](#fn-isreleasedprotistinfo) | pure |
| [IsReleasedPictureBook](#fn-isreleasedpicturebook) | pure |
| [IsReleasedOrthPlace](#fn-isreleasedorthplace) | pure |
| [IsReleasedMonsterWeakness](#fn-isreleasedmonsterweakness) | pure |
| [IsReleasedFish](#fn-isreleasedfish) | pure |
| [IsReleasedCollectMonsterKind](#fn-isreleasedcollectmonsterkind) | pure |
| [IsReleasedCollectMonsterInfo](#fn-isreleasedcollectmonsterinfo) | pure |
| [IsReleasedCharacter](#fn-isreleasedcharacter) | pure |
| [IsReleasedAllFeatures](#fn-isreleasedallfeatures) | pure |
| [IsObtainedItem](#fn-isobtaineditem) | pure |
| [IsNewedSynthesizedItem](#fn-isnewedsynthesizeditem) | pure |
| [IsNewedRecipe](#fn-isnewedrecipe) | pure |
| [IsNewedQuest](#fn-isnewedquest) | pure |
| [IsNewedPictureBook](#fn-isnewedpicturebook) | pure |
| [IsNewedPBCategory](#fn-isnewedpbcategory) | pure |
| [IsNewedPBAll](#fn-isnewedpball) | pure |
| [IsNewedItem](#fn-isneweditem) | pure |
| [IsNewDisplayPlace](#fn-isnewdisplayplace) | pure |
| [IsMarkedPoint](#fn-ismarkedpoint) | pure |
| [IsMappingLink](#fn-ismappinglink) | pure |
| [IsEnteredStage](#fn-isenteredstage) | pure |
| [IsEnteredFloor](#fn-isenteredfloor) | pure |
| [IsEncountedMonster](#fn-isencountedmonster) | pure |
| [IsCrossedStage](#fn-iscrossedstage) | pure |
| [IsCompletedAllMonster](#fn-iscompletedallmonster) | pure |
| [IsClearedQuest](#fn-isclearedquest) | pure |
| [InitOrthPlaceEventMark](#fn-initorthplaceeventmark) | callable |
| [InitFlagManager](#fn-initflagmanager) | callable |
| [GetShopDisplayWhistle](#fn-getshopdisplaywhistle) | pure |
| [GetReleasedCharacterInfo](#fn-getreleasedcharacterinfo) | pure |
| [GetOrthPlaceEventMark](#fn-getorthplaceeventmark) | pure |
| [GetMonsterCollectInfo](#fn-getmonstercollectinfo) | pure |
| [GetMapMenuFastTravelDestination](#fn-getmapmenufasttraveldestination) | pure |
| [GetAbyssGateDestination](#fn-getabyssgatedestination) | pure |
| [ExplorerLatterRandomRelease](#fn-explorerlatterrandomrelease) | callable |
| [CollectMonsterInfo](#fn-collectmonsterinfo) | callable |
| [ClearQuestFlagOn](#fn-clearquestflagon) | callable |
| [CaughtFish](#fn-caughtfish) | callable |
| [AddMiningRelicCount](#fn-addminingreliccount) | callable |

<a id="fn-updatenewdisplay"></a>
### UpdateNewDisplay


<!-- auto-summary:methods:UpdateNewDisplay -->

> **Summary.** Updates new display.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateNewDisplay(const EShopKind eKind);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `eKind` | Input | `const EShopKind` | [EShopKind](EShopKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updatecaveunionrank"></a>
### UpdateCaveUnionRank


<!-- auto-summary:methods:UpdateCaveUnionRank -->

> **Summary.** Updates cave union rank.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateCaveUnionRank();
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-unmarkpoint"></a>
### UnmarkPoint


<!-- auto-summary:methods:UnmarkPoint -->

> **Summary.** Handles unmark point.

```cpp
UFUNCTION(BlueprintCallable)
void UnmarkPoint(const int32 MapId, const EMappingPointType PointType, const int32 PointIndex);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapId` | Input | `const int32` | — |
| `PointType` | Input | `const EMappingPointType` | [EMappingPointType](EMappingPointType.md) |
| `PointIndex` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-triggerrisingload"></a>
### TriggerRisingLoad


<!-- auto-summary:methods:TriggerRisingLoad -->

> **Summary.** Performs trigger rising load using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void TriggerRisingLoad(const int32 Floor);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Floor` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-syntheticflagon"></a>
### SyntheticFlagOn


<!-- auto-summary:methods:SyntheticFlagOn -->

> **Summary.** Byte-indexed SyntheticItemFlags with low three bits selecting the flag.

```cpp
UFUNCTION(BlueprintCallable)
void SyntheticFlagOn(const int32 ID);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stageflagon"></a>
### StageFlagOn


<!-- auto-summary:methods:StageFlagOn -->

> **Summary.** Performs stage flag on using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void StageFlagOn(const int32 ID);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setshopdisplaywhistle"></a>
### SetShopDisplayWhistle


<!-- auto-summary:methods:SetShopDisplayWhistle -->

> **Summary.** Sets or updates shop display whistle.

```cpp
UFUNCTION(BlueprintCallable)
void SetShopDisplayWhistle(const EShopKind eKind, const EWhistleRank Whistle, const bool bForce);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `eKind` | Input | `const EShopKind` | [EShopKind](EShopKind.md) |
| `Whistle` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bForce` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setreleasemonsterweakness"></a>
### SetReleaseMonsterWeakness


<!-- auto-summary:methods:SetReleaseMonsterWeakness -->

> **Summary.** Uses CollectIndex and the separate info, weakness and feature bytes.

```cpp
UFUNCTION(BlueprintCallable)
void SetReleaseMonsterWeakness(const int32 ID, const int32 Index);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Index` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setorthplacerelease"></a>
### SetOrthPlaceRelease


<!-- auto-summary:methods:SetOrthPlaceRelease -->

> **Summary.** Sets or updates orth place release.

```cpp
UFUNCTION(BlueprintCallable)
void SetOrthPlaceRelease(const EOrthSelectPlace Place, const bool bFlag);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Place` | Input | `const EOrthSelectPlace` | [EOrthSelectPlace](EOrthSelectPlace.md) |
| `bFlag` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setorthplaceeventmark"></a>
### SetOrthPlaceEventMark


<!-- auto-summary:methods:SetOrthPlaceEventMark -->

> **Summary.** Sets or updates orth place event mark.

```cpp
UFUNCTION(BlueprintCallable)
void SetOrthPlaceEventMark(const EOrthSelectPlace Place, const EMappingEventType Type);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Place` | Input | `const EOrthSelectPlace` | [EOrthSelectPlace](EOrthSelectPlace.md) |
| `Type` | Input | `const EMappingEventType` | [EMappingEventType](EMappingEventType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmappinglink"></a>
### SetMappingLink


<!-- auto-summary:methods:SetMappingLink -->

> **Summary.** Sets mapping link.

```cpp
UFUNCTION(BlueprintCallable)
void SetMappingLink(const int32 MapId0, const int32 MapId1, const int32 MapPoint);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapId0` | Input | `const int32` | — |
| `MapId1` | Input | `const int32` | — |
| `MapPoint` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setencountemonster"></a>
### SetEncounteMonster


<!-- auto-summary:methods:SetEncounteMonster -->

> **Summary.** Sets or updates encounte monster.

```cpp
UFUNCTION(BlueprintCallable)
void SetEncounteMonster(const int32 ID);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setcaveunionwhistle"></a>
### SetCaveUnionWhistle


<!-- auto-summary:methods:SetCaveUnionWhistle -->

> **Summary.** Sets or updates cave union whistle.

```cpp
UFUNCTION(BlueprintCallable)
void SetCaveUnionWhistle(const EWhistleRank Whistle, const bool bForce);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Whistle` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bForce` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-returnorth"></a>
### ReturnOrth


<!-- auto-summary:methods:ReturnOrth -->

> **Summary.** Performs return orth using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void ReturnOrth();
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-releaserecipe"></a>
### ReleaseRecipe


<!-- auto-summary:methods:ReleaseRecipe -->

> **Summary.** Byte-indexed RecipeReleaseFlags with low three bits selecting the flag.

```cpp
UFUNCTION(BlueprintCallable)
void ReleaseRecipe(const int32 ID);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-releaseprotistallinfo"></a>
### ReleaseProtistAllInfo


<!-- auto-summary:methods:ReleaseProtistAllInfo -->

> **Summary.** Releases protist all info.

```cpp
UFUNCTION(BlueprintCallable)
void ReleaseProtistAllInfo(const int32 ID);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-releasefish"></a>
### ReleaseFish


<!-- auto-summary:methods:ReleaseFish -->

> **Summary.** Releases fish data or state.

```cpp
UFUNCTION(BlueprintCallable)
void ReleaseFish(const int32 ID);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-releasedallpicturebook"></a>
### ReleasedAllPictureBook


<!-- auto-summary:methods:ReleasedAllPictureBook -->

> **Summary.** Uses separate paths for fish, other monsters, characters and the two item lists.

```cpp
UFUNCTION(BlueprintCallable)
void ReleasedAllPictureBook();
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-releasecollectmonsterinfo"></a>
### ReleaseCollectMonsterInfo


<!-- auto-summary:methods:ReleaseCollectMonsterInfo -->

> **Summary.** Names unlock with other info.

```cpp
UFUNCTION(BlueprintCallable)
void ReleaseCollectMonsterInfo(const int32 ID, const ECollectInfoKind Kind, const int32 Work, const bool bSkillPoint);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Kind` | Input | `const ECollectInfoKind` | [ECollectInfoKind](ECollectInfoKind.md) |
| `Work` | Input | `const int32` | — |
| `bSkillPoint` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-releasecharacter"></a>
### ReleaseCharacter


<!-- auto-summary:methods:ReleaseCharacter -->

> **Summary.** Releases character data or state.

```cpp
UFUNCTION(BlueprintCallable)
void ReleaseCharacter(const int32 ID, const int32 Features);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Features` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-obtainitemflagon"></a>
### ObtainItemFlagOn


<!-- auto-summary:methods:ObtainItemFlagOn -->

> **Summary.** Marks the database item as obtained in the item flag bitset.

```cpp
UFUNCTION(BlueprintCallable)
void ObtainItemFlagOn(const int32 ID);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-newsynthesizeditemflagoff"></a>
### NewSynthesizedItemFlagOff


<!-- auto-summary:methods:NewSynthesizedItemFlagOff -->

> **Summary.** Byte-indexed SyntheticItemNewFlags with low three bits selecting the flag.

```cpp
UFUNCTION(BlueprintCallable)
void NewSynthesizedItemFlagOff(const int32 ID);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-newrecipeflagoff"></a>
### NewRecipeFlagOff


<!-- auto-summary:methods:NewRecipeFlagOff -->

> **Summary.** Handles new recipe flag off.

```cpp
UFUNCTION(BlueprintCallable)
void NewRecipeFlagOff(const int32 ID);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-newquestflagoff"></a>
### NewQuestFlagOff


<!-- auto-summary:methods:NewQuestFlagOff -->

> **Summary.** Handles new quest flag off.

```cpp
UFUNCTION(BlueprintCallable)
void NewQuestFlagOff(const int32 ID);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-newpicturebookflagoff"></a>
### NewPictureBookFlagOff


<!-- auto-summary:methods:NewPictureBookFlagOff -->

> **Summary.** Enemy IDs from 2000 use the fish bitset.

```cpp
UFUNCTION(BlueprintCallable)
void NewPictureBookFlagOff(const EPBCategory Category, const int32 ID);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Category` | Input | `const EPBCategory` | [EPBCategory](EPBCategory.md) |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-newitemflagoff"></a>
### NewItemFlagOff


<!-- auto-summary:methods:NewItemFlagOff -->

> **Summary.** Handles new item flag off.

```cpp
UFUNCTION(BlueprintCallable)
void NewItemFlagOff(const int32 ID);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-markpoint"></a>
### MarkPoint


<!-- auto-summary:methods:MarkPoint -->

> **Summary.** Handles mark point.

```cpp
UFUNCTION(BlueprintCallable)
void MarkPoint(const int32 MapId, const EMappingPointType PointType, const int32 PointIndex, const FVector& Location, const bool bUndiscovered, const int32 GoToMapId, const int32 GoToMapPoint, int32& RemoveIndex, FMIAMarkingPointInfo& PointInfo, bool& bNew);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapId` | Input | `const int32` | — |
| `PointType` | Input | `const EMappingPointType` | [EMappingPointType](EMappingPointType.md) |
| `PointIndex` | Input | `const int32` | — |
| `Location` | Input | `const FVector&` | — |
| `bUndiscovered` | Input | `const bool` | — |
| `GoToMapId` | Input | `const int32` | — |
| `GoToMapPoint` | Input | `const int32` | — |
| `RemoveIndex` | Output reference | `int32&` | — |
| `PointInfo` | Output reference | `FMIAMarkingPointInfo&` | [FMIAMarkingPointInfo](MIAMarkingPointInfo.md) |
| `bNew` | Output reference | `bool&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-istriggeredrisingload"></a>
### IsTriggeredRisingLoad


<!-- auto-summary:methods:IsTriggeredRisingLoad -->

> **Summary.** Reports whether triggered rising load is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsTriggeredRisingLoad(const int32 Floor) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Floor` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-issynthesizeditem"></a>
### IsSynthesizedItem


<!-- auto-summary:methods:IsSynthesizedItem -->

> **Summary.** Byte-indexed SyntheticItemFlags with low three bits selecting the flag.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsSynthesizedItem(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasedrecipe"></a>
### IsReleasedRecipe


<!-- auto-summary:methods:IsReleasedRecipe -->

> **Summary.** Byte-indexed RecipeReleaseFlags with low three bits selecting the flag.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedRecipe(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasedprotistinfo"></a>
### IsReleasedProtistInfo


<!-- auto-summary:methods:IsReleasedProtistInfo -->

> **Summary.** Checks whether the record has been released protist info.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedProtistInfo(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasedpicturebook"></a>
### IsReleasedPictureBook


<!-- auto-summary:methods:IsReleasedPictureBook -->

> **Summary.** Reports whether released picture book is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedPictureBook(const EPBCategory Category, const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Category` | Input | `const EPBCategory` | [EPBCategory](EPBCategory.md) |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasedorthplace"></a>
### IsReleasedOrthPlace


<!-- auto-summary:methods:IsReleasedOrthPlace -->

> **Summary.** Checks whether the selected Orth location has been unlocked.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedOrthPlace(const EOrthSelectPlace Place) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Place` | Input | `const EOrthSelectPlace` | [EOrthSelectPlace](EOrthSelectPlace.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasedmonsterweakness"></a>
### IsReleasedMonsterWeakness


<!-- auto-summary:methods:IsReleasedMonsterWeakness -->

> **Summary.** Uses CollectIndex and the separate info, weakness and feature bytes.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedMonsterWeakness(const int32 ID, const int32 Index) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasedfish"></a>
### IsReleasedFish


<!-- auto-summary:methods:IsReleasedFish -->

> **Summary.** Reports whether released fish is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedFish(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasedcollectmonsterkind"></a>
### IsReleasedCollectMonsterKind


<!-- auto-summary:methods:IsReleasedCollectMonsterKind -->

> **Summary.** Uses CollectIndex and the separate info, weakness and feature bytes.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedCollectMonsterKind(const int32 ID, const ECollectInfoKind Kind) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Kind` | Input | `const ECollectInfoKind` | [ECollectInfoKind](ECollectInfoKind.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasedcollectmonsterinfo"></a>
### IsReleasedCollectMonsterInfo


<!-- auto-summary:methods:IsReleasedCollectMonsterInfo -->

> **Summary.** Uses CollectIndex and the separate info, weakness and feature bytes.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedCollectMonsterInfo(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasedcharacter"></a>
### IsReleasedCharacter


<!-- auto-summary:methods:IsReleasedCharacter -->

> **Summary.** Reports whether released character is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedCharacter(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasedallfeatures"></a>
### IsReleasedAllFeatures


<!-- auto-summary:methods:IsReleasedAllFeatures -->

> **Summary.** Uses CollectIndex and the separate info, weakness and feature bytes.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedAllFeatures(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isobtaineditem"></a>
### IsObtainedItem


<!-- auto-summary:methods:IsObtainedItem -->

> **Summary.** Checks whether the item acquisition flag is set.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsObtainedItem(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isnewedsynthesizeditem"></a>
### IsNewedSynthesizedItem


<!-- auto-summary:methods:IsNewedSynthesizedItem -->

> **Summary.** Byte-indexed SyntheticItemNewFlags with low three bits selecting the flag.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsNewedSynthesizedItem(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isnewedrecipe"></a>
### IsNewedRecipe


<!-- auto-summary:methods:IsNewedRecipe -->

> **Summary.** Checks whether the record is marked new recipe.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsNewedRecipe(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isnewedquest"></a>
### IsNewedQuest


<!-- auto-summary:methods:IsNewedQuest -->

> **Summary.** Byte-indexed QuestNewFlags with low three bits selecting the flag.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsNewedQuest(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isnewedpicturebook"></a>
### IsNewedPictureBook


<!-- auto-summary:methods:IsNewedPictureBook -->

> **Summary.** Enemy IDs from 2000 use the fish bitset.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsNewedPictureBook(const EPBCategory Category, const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Category` | Input | `const EPBCategory` | [EPBCategory](EPBCategory.md) |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isnewedpbcategory"></a>
### IsNewedPBCategory


<!-- auto-summary:methods:IsNewedPBCategory -->

> **Summary.** Checks whether the record is marked new pb category.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsNewedPBCategory(const EPBCategory Category) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Category` | Input | `const EPBCategory` | [EPBCategory](EPBCategory.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isnewedpball"></a>
### IsNewedPBAll


<!-- auto-summary:methods:IsNewedPBAll -->

> **Summary.** Checks whether the record is marked new pb all.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsNewedPBAll() const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isneweditem"></a>
### IsNewedItem


<!-- auto-summary:methods:IsNewedItem -->

> **Summary.** Checks whether the record is marked new item.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsNewedItem(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isnewdisplayplace"></a>
### IsNewDisplayPlace


<!-- auto-summary:methods:IsNewDisplayPlace -->

> **Summary.** Reports whether the requested condition is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsNewDisplayPlace(const EOrthSelectPlace Place) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Place` | Input | `const EOrthSelectPlace` | [EOrthSelectPlace](EOrthSelectPlace.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ismarkedpoint"></a>
### IsMarkedPoint


<!-- auto-summary:methods:IsMarkedPoint -->

> **Summary.** Finds a marked point and writes its index and location to the output parameters.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsMarkedPoint(const int32 MapId, const EMappingPointType PointType, const int32 PointIndex, int32& MarkingIndex, FVector& Location) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapId` | Input | `const int32` | — |
| `PointType` | Input | `const EMappingPointType` | [EMappingPointType](EMappingPointType.md) |
| `PointIndex` | Input | `const int32` | — |
| `MarkingIndex` | Output reference | `int32&` | — |
| `Location` | Output reference | `FVector&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ismappinglink"></a>
### IsMappingLink


<!-- auto-summary:methods:IsMappingLink -->

> **Summary.** Checks whether a map-to-map link exists at the specified point.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsMappingLink(const int32 MapId0, const int32 MapId1, const int32 MapPoint) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapId0` | Input | `const int32` | — |
| `MapId1` | Input | `const int32` | — |
| `MapPoint` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isenteredstage"></a>
### IsEnteredStage


<!-- auto-summary:methods:IsEnteredStage -->

> **Summary.** Checks whether the specified stage has been entered.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsEnteredStage(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isenteredfloor"></a>
### IsEnteredFloor


<!-- auto-summary:methods:IsEnteredFloor -->

> **Summary.** Reports whether entered floor is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsEnteredFloor(const int32 Floor) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Floor` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isencountedmonster"></a>
### IsEncountedMonster


<!-- auto-summary:methods:IsEncountedMonster -->

> **Summary.** Reports whether encounted monster is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsEncountedMonster(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-iscrossedstage"></a>
### IsCrossedStage


<!-- auto-summary:methods:IsCrossedStage -->

> **Summary.** Byte-indexed StageCrossFlags with low three bits selecting the flag.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsCrossedStage(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-iscompletedallmonster"></a>
### IsCompletedAllMonster


<!-- auto-summary:methods:IsCompletedAllMonster -->

> **Summary.** Returns whether every enemy and fish picture-book entry is complete.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsCompletedAllMonster() const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isclearedquest"></a>
### IsClearedQuest


<!-- auto-summary:methods:IsClearedQuest -->

> **Summary.** Checks whether the specified quest has been cleared.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsClearedQuest(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initorthplaceeventmark"></a>
### InitOrthPlaceEventMark


<!-- auto-summary:methods:InitOrthPlaceEventMark -->

> **Summary.** Initializes orth place event mark data.

```cpp
UFUNCTION(BlueprintCallable)
void InitOrthPlaceEventMark();
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initflagmanager"></a>
### InitFlagManager


<!-- auto-summary:methods:InitFlagManager -->

> **Summary.** Initializes collection, map, quest, recipe, fish, character, and picture-book flags and records.

```cpp
UFUNCTION(BlueprintCallable)
void InitFlagManager();
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getshopdisplaywhistle"></a>
### GetShopDisplayWhistle


<!-- auto-summary:methods:GetShopDisplayWhistle -->

> **Summary.** Returns shop display whistle data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
EWhistleRank GetShopDisplayWhistle(const EShopKind eKind) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `eKind` | Input | `const EShopKind` | [EShopKind](EShopKind.md) |
| Return value | Output | `EWhistleRank` | [EWhistleRank](EWhistleRank.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getreleasedcharacterinfo"></a>
### GetReleasedCharacterInfo


<!-- auto-summary:methods:GetReleasedCharacterInfo -->

> **Summary.** Returns released character information data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetReleasedCharacterInfo(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getorthplaceeventmark"></a>
### GetOrthPlaceEventMark


<!-- auto-summary:methods:GetOrthPlaceEventMark -->

> **Summary.** Writes the index.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
EMappingEventType GetOrthPlaceEventMark(const EOrthSelectPlace Place) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Place` | Input | `const EOrthSelectPlace` | [EOrthSelectPlace](EOrthSelectPlace.md) |
| Return value | Output | `EMappingEventType` | [EMappingEventType](EMappingEventType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmonstercollectinfo"></a>
### GetMonsterCollectInfo


<!-- auto-summary:methods:GetMonsterCollectInfo -->

> **Summary.** Uses CollectIndex and the separate info, weakness and feature bytes.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIAMonsterCollectInfo GetMonsterCollectInfo(const int32 ID) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIAMonsterCollectInfo` | [FMIAMonsterCollectInfo](MIAMonsterCollectInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmapmenufasttraveldestination"></a>
### GetMapMenuFastTravelDestination


<!-- auto-summary:methods:GetMapMenuFastTravelDestination -->

> **Summary.** Returns map menu fast travel destination.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetMapMenuFastTravelDestination(TArray<int32>& FloorList, TArray<int32>& MapIdList) const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `FloorList` | Output reference | `TArray<int32>&` | — |
| `MapIdList` | Output reference | `TArray<int32>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getabyssgatedestination"></a>
### GetAbyssGateDestination


<!-- auto-summary:methods:GetAbyssGateDestination -->

> **Summary.** Returns maps.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
TArray<int32> GetAbyssGateDestination() const;
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-explorerlatterrandomrelease"></a>
### ExplorerLatterRandomRelease


<!-- auto-summary:methods:ExplorerLatterRandomRelease -->

> **Summary.** Chooses one incomplete enemy or fish record and randomly reveals an uncollected detail.

```cpp
UFUNCTION(BlueprintCallable)
void ExplorerLatterRandomRelease(int32& ID, bool& bUnopened);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Output reference | `int32&` | — |
| `bUnopened` | Output reference | `bool&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-collectmonsterinfo"></a>
### CollectMonsterInfo


<!-- auto-summary:methods:CollectMonsterInfo -->

> **Summary.** Only unopened aliases participate.

```cpp
UFUNCTION(BlueprintCallable)
bool CollectMonsterInfo(const int32 ID);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-clearquestflagon"></a>
### ClearQuestFlagOn


<!-- auto-summary:methods:ClearQuestFlagOn -->

> **Summary.** Byte-indexed QuestClearFlags with low three bits selecting the flag.

```cpp
UFUNCTION(BlueprintCallable)
void ClearQuestFlagOn(const int32 ID);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-caughtfish"></a>
### CaughtFish


<!-- auto-summary:methods:CaughtFish -->

> **Summary.** Performs caught fish using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void CaughtFish(const int32 ID);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addminingreliccount"></a>
### AddMiningRelicCount


<!-- auto-summary:methods:AddMiningRelicCount -->

> **Summary.** Adds mining relic count.

```cpp
UFUNCTION(BlueprintCallable)
void AddMiningRelicCount(const TArray<FMIAItem>& Items);
```

**Target:** a live `UMIAFlagManagerSubsystem` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Items` | Input | `const TArray<FMIAItem>&` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ItemObtainFlags


<!-- auto-summary:fields:ItemObtainFlags -->

> **Summary.** Collection of item obtain flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> ItemObtainFlags;
```

### ItemNewFlags


<!-- auto-summary:fields:ItemNewFlags -->

> **Summary.** Collection of item new flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> ItemNewFlags;
```

### StageEnterFlags


<!-- auto-summary:fields:StageEnterFlags -->

> **Summary.** Collection of stage enter flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> StageEnterFlags;
```

### StageCrossFlags


<!-- auto-summary:fields:StageCrossFlags -->

> **Summary.** Collection of stage cross flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> StageCrossFlags;
```

### MonsterCollectInfos


<!-- auto-summary:fields:MonsterCollectInfos -->

> **Summary.** Collection of monster collect infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMonsterCollectInfo> MonsterCollectInfos;
```

Connected types: [FMIAMonsterCollectInfo](MIAMonsterCollectInfo.md).

### OrthPlaceReleaseFlag


<!-- auto-summary:fields:OrthPlaceReleaseFlag -->

> **Summary.** Numeric value for orth place release flag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 OrthPlaceReleaseFlag;
```

### SyntheticItemFlags


<!-- auto-summary:fields:SyntheticItemFlags -->

> **Summary.** Collection of synthetic item flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> SyntheticItemFlags;
```

### SyntheticItemNewFlags


<!-- auto-summary:fields:SyntheticItemNewFlags -->

> **Summary.** Collection of synthetic item new flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> SyntheticItemNewFlags;
```

### QuestClearFlags


<!-- auto-summary:fields:QuestClearFlags -->

> **Summary.** Collection of quest clear flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> QuestClearFlags;
```

### QuestNewFlags


<!-- auto-summary:fields:QuestNewFlags -->

> **Summary.** Collection of quest new flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> QuestNewFlags;
```

### RecipeReleaseFlags


<!-- auto-summary:fields:RecipeReleaseFlags -->

> **Summary.** Collection of recipe release flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> RecipeReleaseFlags;
```

### RecipeNewFlags


<!-- auto-summary:fields:RecipeNewFlags -->

> **Summary.** Collection of recipe new flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> RecipeNewFlags;
```

### MappingInfos


<!-- auto-summary:fields:MappingInfos -->

> **Summary.** Collection of mapping infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMappingInfo> MappingInfos;
```

Connected types: [FMIAMappingInfo](MIAMappingInfo.md).

### MappingLinkInfos


<!-- auto-summary:fields:MappingLinkInfos -->

> **Summary.** Collection of mapping link infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMappingLinkInfo> MappingLinkInfos;
```

Connected types: [FMIAMappingLinkInfo](MIAMappingLinkInfo.md).

### EventMarkingInfos


<!-- auto-summary:fields:EventMarkingInfos -->

> **Summary.** Collection of event marking infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAEventMarkingPointInfo> EventMarkingInfos;
```

Connected types: [FMIAEventMarkingPointInfo](MIAEventMarkingPointInfo.md).

### MappingStampInfo


<!-- auto-summary:fields:MappingStampInfo -->

> **Summary.** Stored mapping stamp information value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAMappingStampInfo MappingStampInfo;
```

Connected types: [FMIAMappingStampInfo](MIAMappingStampInfo.md).

### FishReleaseFlags


<!-- auto-summary:fields:FishReleaseFlags -->

> **Summary.** Collection of fish release flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> FishReleaseFlags;
```

### CharaReleaseInfos


<!-- auto-summary:fields:CharaReleaseInfos -->

> **Summary.** Collection of chara release infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> CharaReleaseInfos;
```

### RisingLoadActivateFlag


<!-- auto-summary:fields:RisingLoadActivateFlag -->

> **Summary.** Numeric value for rising load activate flag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 RisingLoadActivateFlag;
```

### ShopDisplayWhistles


<!-- auto-summary:fields:ShopDisplayWhistles -->

> **Summary.** Collection of shop display whistles values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> ShopDisplayWhistles;
```

### CaveUnionWhistle


<!-- auto-summary:fields:CaveUnionWhistle -->

> **Summary.** Numeric value for cave union whistle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 CaveUnionWhistle;
```

### PBFishNewFlags


<!-- auto-summary:fields:PBFishNewFlags -->

> **Summary.** Collection of pb fish new flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> PBFishNewFlags;
```

### PBMonsterNewFlags


<!-- auto-summary:fields:PBMonsterNewFlags -->

> **Summary.** Collection of pb monster new flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> PBMonsterNewFlags;
```

### PBCharaNewFlags


<!-- auto-summary:fields:PBCharaNewFlags -->

> **Summary.** Collection of pb chara new flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> PBCharaNewFlags;
```

### PBItemNewFlags


<!-- auto-summary:fields:PBItemNewFlags -->

> **Summary.** Collection of pb item new flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> PBItemNewFlags;
```

### MiningRelicCounter


<!-- auto-summary:fields:MiningRelicCounter -->

> **Summary.** Numeric value for mining relic counter.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MiningRelicCounter;
```

### OrthPlaceEventTypes


<!-- auto-summary:fields:OrthPlaceEventTypes -->

> **Summary.** Collection of orth place event types values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<EMappingEventType> OrthPlaceEventTypes;
```

Connected types: [EMappingEventType](EMappingEventType.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGameInstance](MIAGameInstance.md) | returns | [GetFlagManager](MIAGameInstance.md#fn-getflagmanager) |
