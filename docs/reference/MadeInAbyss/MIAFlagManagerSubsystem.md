# UMIAFlagManagerSubsystem

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 108 · C++ access: `public` · callable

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

Header line 111 · C++ access: `public` · callable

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

Header line 114 · C++ access: `public` · callable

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

Header line 117 · C++ access: `public` · callable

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

Header line 120 · C++ access: `public` · callable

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

Header line 123 · C++ access: `public` · callable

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

Header line 126 · C++ access: `public` · callable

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

Header line 129 · C++ access: `public` · callable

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

Header line 132 · C++ access: `public` · callable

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

Header line 135 · C++ access: `public` · callable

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

Header line 138 · C++ access: `public` · callable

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

Header line 141 · C++ access: `public` · callable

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

Header line 144 · C++ access: `public` · callable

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

Header line 147 · C++ access: `public` · callable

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

Header line 150 · C++ access: `public` · callable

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

Header line 153 · C++ access: `public` · callable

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

Header line 156 · C++ access: `public` · callable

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

Header line 159 · C++ access: `public` · callable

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

Header line 162 · C++ access: `public` · callable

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

Header line 165 · C++ access: `public` · callable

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

Header line 168 · C++ access: `public` · callable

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

Header line 171 · C++ access: `public` · callable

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

Header line 174 · C++ access: `public` · callable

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

Header line 177 · C++ access: `public` · callable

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

Header line 180 · C++ access: `public` · callable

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

Header line 183 · C++ access: `public` · callable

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

Header line 186 · C++ access: `public` · callable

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

Header line 189 · C++ access: `public` · pure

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

Header line 192 · C++ access: `public` · pure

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

Header line 195 · C++ access: `public` · pure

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

Header line 198 · C++ access: `public` · pure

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

Header line 201 · C++ access: `public` · pure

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

Header line 204 · C++ access: `public` · pure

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

Header line 207 · C++ access: `public` · pure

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

Header line 210 · C++ access: `public` · pure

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

Header line 213 · C++ access: `public` · pure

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

Header line 216 · C++ access: `public` · pure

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

Header line 219 · C++ access: `public` · pure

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

Header line 222 · C++ access: `public` · pure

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

Header line 225 · C++ access: `public` · pure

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

Header line 228 · C++ access: `public` · pure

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

Header line 231 · C++ access: `public` · pure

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

Header line 234 · C++ access: `public` · pure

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

Header line 237 · C++ access: `public` · pure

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

Header line 240 · C++ access: `public` · pure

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

Header line 243 · C++ access: `public` · pure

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

Header line 246 · C++ access: `public` · pure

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

Header line 249 · C++ access: `public` · pure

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

Header line 252 · C++ access: `public` · pure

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

Header line 255 · C++ access: `public` · pure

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

Header line 258 · C++ access: `public` · pure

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

Header line 261 · C++ access: `public` · pure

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

Header line 264 · C++ access: `public` · pure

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

Header line 267 · C++ access: `public` · pure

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

Header line 270 · C++ access: `public` · pure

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

Header line 273 · C++ access: `public` · pure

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

Header line 276 · C++ access: `public` · callable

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

Header line 279 · C++ access: `public` · callable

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

Header line 282 · C++ access: `public` · pure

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

Header line 285 · C++ access: `public` · pure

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

Header line 288 · C++ access: `public` · pure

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

Header line 291 · C++ access: `public` · pure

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

Header line 294 · C++ access: `public` · pure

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

Header line 297 · C++ access: `public` · pure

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

Header line 300 · C++ access: `public` · callable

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

Header line 303 · C++ access: `public` · callable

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

Header line 306 · C++ access: `public` · callable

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

Header line 309 · C++ access: `public` · callable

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

Header line 312 · C++ access: `public` · callable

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

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> ItemObtainFlags;
```

### ItemNewFlags

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> ItemNewFlags;
```

### StageEnterFlags

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> StageEnterFlags;
```

### StageCrossFlags

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> StageCrossFlags;
```

### MonsterCollectInfos

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMonsterCollectInfo> MonsterCollectInfos;
```

Connected types: [FMIAMonsterCollectInfo](MIAMonsterCollectInfo.md).

### OrthPlaceReleaseFlag

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 OrthPlaceReleaseFlag;
```

### SyntheticItemFlags

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> SyntheticItemFlags;
```

### SyntheticItemNewFlags

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> SyntheticItemNewFlags;
```

### QuestClearFlags

Header line 49 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> QuestClearFlags;
```

### QuestNewFlags

Header line 52 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> QuestNewFlags;
```

### RecipeReleaseFlags

Header line 55 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> RecipeReleaseFlags;
```

### RecipeNewFlags

Header line 58 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> RecipeNewFlags;
```

### MappingInfos

Header line 61 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMappingInfo> MappingInfos;
```

Connected types: [FMIAMappingInfo](MIAMappingInfo.md).

### MappingLinkInfos

Header line 64 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMappingLinkInfo> MappingLinkInfos;
```

Connected types: [FMIAMappingLinkInfo](MIAMappingLinkInfo.md).

### EventMarkingInfos

Header line 67 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAEventMarkingPointInfo> EventMarkingInfos;
```

Connected types: [FMIAEventMarkingPointInfo](MIAEventMarkingPointInfo.md).

### MappingStampInfo

Header line 70 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAMappingStampInfo MappingStampInfo;
```

Connected types: [FMIAMappingStampInfo](MIAMappingStampInfo.md).

### FishReleaseFlags

Header line 73 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> FishReleaseFlags;
```

### CharaReleaseInfos

Header line 76 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> CharaReleaseInfos;
```

### RisingLoadActivateFlag

Header line 79 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 RisingLoadActivateFlag;
```

### ShopDisplayWhistles

Header line 82 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> ShopDisplayWhistles;
```

### CaveUnionWhistle

Header line 85 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 CaveUnionWhistle;
```

### PBFishNewFlags

Header line 88 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> PBFishNewFlags;
```

### PBMonsterNewFlags

Header line 91 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> PBMonsterNewFlags;
```

### PBCharaNewFlags

Header line 94 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> PBCharaNewFlags;
```

### PBItemNewFlags

Header line 97 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> PBItemNewFlags;
```

### MiningRelicCounter

Header line 100 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MiningRelicCounter;
```

### OrthPlaceEventTypes

Header line 103 · C++ `public` · read/write in Blueprint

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
