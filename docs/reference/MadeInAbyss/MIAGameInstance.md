# UMIAGameInstance

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores session-wide state and coordinates saves, maps, players, quests, and world systems.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGameInstance">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGameInstance : public UGameInstance
```

## Inheritance and interfaces

- `UGameInstance` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [WriteAchievement](#fn-writeachievement) | Blueprint implementation event; callable |
| [UpdateQuestMark](#fn-updatequestmark) | callable |
| [ShowAutoSaveIcon](#fn-showautosaveicon) | callable |
| [SetTutorialFlag](#fn-settutorialflag) | callable |
| [SetSupporter](#fn-setsupporter) | callable |
| [SetSpecificIndexSupporter](#fn-setspecificindexsupporter) | callable |
| [SetQuestSurveyCountup](#fn-setquestsurveycountup) | callable |
| [SetQuestSubjugation](#fn-setquestsubjugation) | callable |
| [SetOrderQuestWork](#fn-setorderquestwork) | callable |
| [SetOrderQuestAchieve](#fn-setorderquestachieve) | callable |
| [SetMiniMapUnknown](#fn-setminimapunknown) | Blueprint implementation event; callable |
| [SetMapInfo](#fn-setmapinfo) | callable |
| [SetFastTravelParam](#fn-setfasttravelparam) | callable |
| [SetEventValue](#fn-seteventvalue) | callable |
| [SetAbyssTime](#fn-setabysstime) | callable |
| [SaveSystemData](#fn-savesystemdata) | callable |
| [SaveGame](#fn-savegame) | callable |
| [ReturnSysMenuOrth](#fn-returnsysmenuorth) | overridable native event; callable |
| [RemoveSupporter](#fn-removesupporter) | callable |
| [RemoveEventMarkingPoint](#fn-removeeventmarkingpoint) | callable |
| [RemoveAllEventMarkingPoint](#fn-removealleventmarkingpoint) | callable |
| [ReinitializeWeatherOnSubLoaded](#fn-reinitializeweatheronsubloaded) | Blueprint implementation event; callable |
| [PlayTutorial](#fn-playtutorial) | callable |
| [OrbitingTakeOver](#fn-orbitingtakeover) | overridable native event; callable |
| [OnRemoveEventMarkingPoint](#fn-onremoveeventmarkingpoint) | Blueprint implementation event; callable |
| [OnAddEventMarkingPoint](#fn-onaddeventmarkingpoint) | Blueprint implementation event; callable |
| [MakeSaveData](#fn-makesavedata) | callable |
| [MakeBackLogList](#fn-makebackloglist) | pure |
| [LoadSystemData](#fn-loadsystemdata) | callable |
| [LoadGame](#fn-loadgame) | callable |
| [ListupSaveData](#fn-listupsavedata) | callable |
| [IsTutorialViewed](#fn-istutorialviewed) | callable |
| [IsRetireHide](#fn-isretirehide) | pure |
| [IsPlayEvent](#fn-isplayevent) | pure |
| [IsOrthMap](#fn-isorthmap) | pure |
| [IsNameDifferentLanguage](#fn-isnamedifferentlanguage) | pure |
| [IsLevelSaveData](#fn-islevelsavedata) | callable |
| [IsGameLoaded](#fn-isgameloaded) | callable |
| [IsFastTravelParam](#fn-isfasttravelparam) | pure |
| [IsEventMarkingPoint](#fn-iseventmarkingpoint) | callable |
| [IsEventFlag](#fn-iseventflag) | pure |
| [IsActiveEventSkip](#fn-isactiveeventskip) | pure |
| [InitializeWeatherOnLoaded](#fn-initializeweatheronloaded) | Blueprint implementation event; callable |
| [InitializeNewGame](#fn-initializenewgame) | overridable native event; callable |
| [InitializeMappingOnLoaded](#fn-initializemappingonloaded) | Blueprint implementation event; callable |
| [InitializeMapGimmicks](#fn-initializemapgimmicks) | overridable native event; callable |
| [InitializeHelloParamater](#fn-initializehelloparamater) | callable |
| [InitializeGimmicksOnLoaded](#fn-initializegimmicksonloaded) | Blueprint implementation event; callable |
| [InitFastTravelParam](#fn-initfasttravelparam) | callable |
| [HasOrderQuest](#fn-hasorderquest) | pure |
| [HasItemKind](#fn-hasitemkind) | pure |
| [HasItem](#fn-hasitem) | pure |
| [HasClientQuest](#fn-hasclientquest) | pure |
| [GoToOrth](#fn-gotoorth) | overridable native event; callable |
| [GoToAbyss](#fn-gotoabyss) | overridable native event; callable |
| [GetVoiceVolume](#fn-getvoicevolume) | callable |
| [GetUserNameOfDisplayLanguage](#fn-getusernameofdisplaylanguage) | pure |
| [GetSupporterNum](#fn-getsupporternum) | pure |
| [GetSupporterIndex](#fn-getsupporterindex) | pure |
| [GetStageFloorNo](#fn-getstagefloorno) | pure |
| [GetSeVolume](#fn-getsevolume) | callable |
| [GetScreenResolutions](#fn-getscreenresolutions) | callable |
| [GetOrderQuestWork](#fn-getorderquestwork) | pure |
| [GetOptionHelpGuide](#fn-getoptionhelpguide) | pure |
| [GetLastSaveSlot](#fn-getlastsaveslot) | callable |
| [GetGameInstance](#fn-getgameinstance) | pure; static |
| [GetFlagManager](#fn-getflagmanager) | pure |
| [GetFastTravelParam](#fn-getfasttravelparam) | callable |
| [GetEventValue](#fn-geteventvalue) | callable |
| [GetDefaultName](#fn-getdefaultname) | Blueprint implementation event; pure |
| [GetCurrentSaveGameVersion](#fn-getcurrentsavegameversion) | pure |
| [GetBgmVolume](#fn-getbgmvolume) | callable |
| [GetAbyssTime](#fn-getabysstime) | pure |
| [get_PlayTime](#fn-get_playtime) | pure |
| [FTextReplacePlayerName](#fn-ftextreplaceplayername) | pure |
| [FTextReplaceItemName](#fn-ftextreplaceitemname) | pure |
| [FTextReplaceEnemyName](#fn-ftextreplaceenemyname) | pure |
| [ForcedQuestClear](#fn-forcedquestclear) | callable |
| [ExpandHasItemKind](#fn-expandhasitemkind) | pure |
| [EventFlagOn](#fn-eventflagon) | callable |
| [EventFlagOff](#fn-eventflagoff) | callable |
| [EnableEventWeather](#fn-enableeventweather) | Blueprint implementation event; callable |
| [DownloadMarkingInfos](#fn-downloadmarkinginfos) | Blueprint implementation event; callable |
| [DisableEventWeather](#fn-disableeventweather) | Blueprint implementation event; callable |
| [DeleteItem](#fn-deleteitem) | callable |
| [DeleteGame](#fn-deletegame) | callable |
| [ClearTempBackLog](#fn-cleartempbacklog) | callable |
| [CleanupSaveData](#fn-cleanupsavedata) | callable |
| [ChangeLevel](#fn-changelevel) | Blueprint implementation event; callable |
| [ChangeDisplayLanguage](#fn-changedisplaylanguage) | overridable native event; callable |
| [CanClearOrderQuest](#fn-canclearorderquest) | pure |
| [ASPlaySequence](#fn-asplaysequence) | Blueprint implementation event; callable |
| [ApplyLoadData](#fn-applyloaddata) | callable |
| [ApplyLevelSaveData](#fn-applylevelsavedata) | callable |
| [AddTempBackLog](#fn-addtempbacklog) | callable |
| [AddQuest](#fn-addquest) | callable |
| [AddMoney](#fn-addmoney) | callable |
| [AddItem](#fn-additem) | callable |
| [AddEventMarkingPoint](#fn-addeventmarkingpoint) | callable |
| [AddBackLog](#fn-addbacklog) | callable |
| [AddAbyssTime](#fn-addabysstime) | callable |

<a id="fn-writeachievement"></a>
### WriteAchievement


<!-- auto-summary:methods:WriteAchievement -->

> **Summary.** Performs write achievement using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void WriteAchievement(const FName Name, const float Progress);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Name` | Input | `const FName` | — |
| `Progress` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updatequestmark"></a>
### UpdateQuestMark


<!-- auto-summary:methods:UpdateQuestMark -->

> **Summary.** Updates quest mark.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateQuestMark();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-showautosaveicon"></a>
### ShowAutoSaveIcon


<!-- auto-summary:methods:ShowAutoSaveIcon -->

> **Summary.** Shows or hides the autosave widget, attaching it to viewport layer 101 when needed.

```cpp
UFUNCTION(BlueprintCallable)
void ShowAutoSaveIcon(const bool bFlag);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-settutorialflag"></a>
### SetTutorialFlag


<!-- auto-summary:methods:SetTutorialFlag -->

> **Summary.** Sets or updates tutorial flag.

```cpp
UFUNCTION(BlueprintCallable)
void SetTutorialFlag(const int32 ID);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setsupporter"></a>
### SetSupporter


<!-- auto-summary:methods:SetSupporter -->

> **Summary.** Sets supporter.

```cpp
UFUNCTION(BlueprintCallable)
int32 SetSupporter(const int32 SupporterID);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SupporterID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setspecificindexsupporter"></a>
### SetSpecificIndexSupporter


<!-- auto-summary:methods:SetSpecificIndexSupporter -->

> **Summary.** Assigns a supporter ID to an existing hired-supporter slot.

```cpp
UFUNCTION(BlueprintCallable)
void SetSpecificIndexSupporter(const int32 Index, const int32 SupporterID);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `SupporterID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setquestsurveycountup"></a>
### SetQuestSurveyCountup


<!-- auto-summary:methods:SetQuestSurveyCountup -->

> **Summary.** Sets quest survey countup.

```cpp
UFUNCTION(BlueprintCallable)
void SetQuestSurveyCountup();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setquestsubjugation"></a>
### SetQuestSubjugation


<!-- auto-summary:methods:SetQuestSubjugation -->

> **Summary.** Sets quest subjugation.

```cpp
UFUNCTION(BlueprintCallable)
void SetQuestSubjugation(const int32 EnemyId, const EWeaponKind WeaponKind);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EnemyId` | Input | `const int32` | — |
| `WeaponKind` | Input | `const EWeaponKind` | [EWeaponKind](EWeaponKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setorderquestwork"></a>
### SetOrderQuestWork


<!-- auto-summary:methods:SetOrderQuestWork -->

> **Summary.** Sets or updates order quest work.

```cpp
UFUNCTION(BlueprintCallable)
bool SetOrderQuestWork(const int32 ID, const int32 Index, const int32 Value);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Index` | Input | `const int32` | — |
| `Value` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setorderquestachieve"></a>
### SetOrderQuestAchieve


<!-- auto-summary:methods:SetOrderQuestAchieve -->

> **Summary.** Sets or updates order quest achieve.

```cpp
UFUNCTION(BlueprintCallable)
bool SetOrderQuestAchieve(const int32 ID, const bool bFlag);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setminimapunknown"></a>
### SetMiniMapUnknown


<!-- auto-summary:methods:SetMiniMapUnknown -->

> **Summary.** Sets or updates mini map unknown.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void SetMiniMapUnknown(const bool bUnknown);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bUnknown` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmapinfo"></a>
### SetMapInfo


<!-- auto-summary:methods:SetMapInfo -->

> **Summary.** Sets or updates map information.

```cpp
UFUNCTION(BlueprintCallable)
void SetMapInfo(const int32 InPlayNo, const int32 InPrevNo, const int32 InPrevPoint);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InPlayNo` | Input | `const int32` | — |
| `InPrevNo` | Input | `const int32` | — |
| `InPrevPoint` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setfasttravelparam"></a>
### SetFastTravelParam


<!-- auto-summary:methods:SetFastTravelParam -->

> **Summary.** Sets or updates fast travel param.

```cpp
UFUNCTION(BlueprintCallable)
void SetFastTravelParam(const float InLife, const float InMaxLife, const float InDecLife, const float InSatiety, const float InDecSatiety);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InLife` | Input | `const float` | — |
| `InMaxLife` | Input | `const float` | — |
| `InDecLife` | Input | `const float` | — |
| `InSatiety` | Input | `const float` | — |
| `InDecSatiety` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-seteventvalue"></a>
### SetEventValue


<!-- auto-summary:methods:SetEventValue -->

> **Summary.** Sets event value.

```cpp
UFUNCTION(BlueprintCallable)
void SetEventValue(const int32 FlagNo, const int32 Value);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `FlagNo` | Input | `const int32` | — |
| `Value` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setabysstime"></a>
### SetAbyssTime


<!-- auto-summary:methods:SetAbyssTime -->

> **Summary.** One in-game hour is 300 seconds.

```cpp
UFUNCTION(BlueprintCallable)
void SetAbyssTime(const int32 Hour, const int32 Minute);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Hour` | Input | `const int32` | — |
| `Minute` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-savesystemdata"></a>
### SaveSystemData


<!-- auto-summary:methods:SaveSystemData -->

> **Summary.** Saves system data.

```cpp
UFUNCTION(BlueprintCallable)
void SaveSystemData();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-savegame"></a>
### SaveGame


<!-- auto-summary:methods:SaveGame -->

> **Summary.** Saves game.

```cpp
UFUNCTION(BlueprintCallable)
void SaveGame(const int32 SlotNo, const bool bIsHello);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SlotNo` | Input | `const int32` | — |
| `bIsHello` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-returnsysmenuorth"></a>
### ReturnSysMenuOrth


<!-- auto-summary:methods:ReturnSysMenuOrth -->

> **Summary.** Returns sys menu orth.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void ReturnSysMenuOrth();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removesupporter"></a>
### RemoveSupporter


<!-- auto-summary:methods:RemoveSupporter -->

> **Summary.** Removes supporter.

```cpp
UFUNCTION(BlueprintCallable)
bool RemoveSupporter(const int32 Index);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removeeventmarkingpoint"></a>
### RemoveEventMarkingPoint


<!-- auto-summary:methods:RemoveEventMarkingPoint -->

> **Summary.** The notification follows the removal attempt, including for an absent marker.

```cpp
UFUNCTION(BlueprintCallable)
void RemoveEventMarkingPoint(const int32 EventId, const int32 SubIndex);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EventId` | Input | `const int32` | — |
| `SubIndex` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removealleventmarkingpoint"></a>
### RemoveAllEventMarkingPoint


<!-- auto-summary:methods:RemoveAllEventMarkingPoint -->

> **Summary.** Emit removal events before clearing.

```cpp
UFUNCTION(BlueprintCallable)
void RemoveAllEventMarkingPoint();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-reinitializeweatheronsubloaded"></a>
### ReinitializeWeatherOnSubLoaded


<!-- auto-summary:methods:ReinitializeWeatherOnSubLoaded -->

> **Summary.** Performs reinitialize weather on sub loaded using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ReinitializeWeatherOnSubLoaded();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playtutorial"></a>
### PlayTutorial


<!-- auto-summary:methods:PlayTutorial -->

> **Summary.** Plays tutorial.

```cpp
UFUNCTION(BlueprintCallable)
bool PlayTutorial(int32 tutorialId, bool bUseQueue);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `tutorialId` | Input | `int32` | — |
| `bUseQueue` | Input | `bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-orbitingtakeover"></a>
### OrbitingTakeOver


<!-- auto-summary:methods:OrbitingTakeOver -->

> **Summary.** Performs orbiting take over using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OrbitingTakeOver(const bool bTakeOver);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bTakeOver` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onremoveeventmarkingpoint"></a>
### OnRemoveEventMarkingPoint


<!-- auto-summary:methods:OnRemoveEventMarkingPoint -->

> **Summary.** Handles the remove event marking point event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnRemoveEventMarkingPoint(const int32 EventId, const int32 SubIndex);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EventId` | Input | `const int32` | — |
| `SubIndex` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onaddeventmarkingpoint"></a>
### OnAddEventMarkingPoint


<!-- auto-summary:methods:OnAddEventMarkingPoint -->

> **Summary.** Handles the add event marking point event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnAddEventMarkingPoint(const EMappingEventType EventType, const int32 EventId, const int32 SubIndex, const int32 MapId, const FVector Location, const bool bShowLocation, const int32 QuestId);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EventType` | Input | `const EMappingEventType` | [EMappingEventType](EMappingEventType.md) |
| `EventId` | Input | `const int32` | — |
| `SubIndex` | Input | `const int32` | — |
| `MapId` | Input | `const int32` | — |
| `Location` | Input | `const FVector` | — |
| `bShowLocation` | Input | `const bool` | — |
| `QuestId` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-makesavedata"></a>
### MakeSaveData


<!-- auto-summary:methods:MakeSaveData -->

> **Summary.** Creates a versioned save snapshot and records whether it is a level transition.

```cpp
UFUNCTION(BlueprintCallable)
void MakeSaveData(const bool LevelSave);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `LevelSave` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-makebackloglist"></a>
### MakeBackLogList


<!-- auto-summary:methods:MakeBackLogList -->

> **Summary.** Builds back log list.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
TArray<FMIALog> MakeBackLogList() const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<FMIALog>` | [FMIALog](MIALog.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-loadsystemdata"></a>
### LoadSystemData


<!-- auto-summary:methods:LoadSystemData -->

> **Summary.** Loads system data.

```cpp
UFUNCTION(BlueprintCallable)
void LoadSystemData();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-loadgame"></a>
### LoadGame


<!-- auto-summary:methods:LoadGame -->

> **Summary.** Loads game.

```cpp
UFUNCTION(BlueprintCallable)
void LoadGame(const int32 SlotNo, const bool bIsHello);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SlotNo` | Input | `const int32` | — |
| `bIsHello` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-listupsavedata"></a>
### ListupSaveData


<!-- auto-summary:methods:ListupSaveData -->

> **Summary.** Handles listup save data.

```cpp
UFUNCTION(BlueprintCallable)
void ListupSaveData();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-istutorialviewed"></a>
### IsTutorialViewed


<!-- auto-summary:methods:IsTutorialViewed -->

> **Summary.** Checks the saved tutorial bit associated with the requested tutorial ID.

```cpp
UFUNCTION(BlueprintCallable)
bool IsTutorialViewed(const int32 ID);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isretirehide"></a>
### IsRetireHide


<!-- auto-summary:methods:IsRetireHide -->

> **Summary.** Checks whether Hello mode has reached the retirement-hide event threshold.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsRetireHide() const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isplayevent"></a>
### IsPlayEvent


<!-- auto-summary:methods:IsPlayEvent -->

> **Summary.** Checks whether the AngelScript level is running an event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsPlayEvent() const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isorthmap"></a>
### IsOrthMap


<!-- auto-summary:methods:IsOrthMap -->

> **Summary.** Checks whether the current level is Map80.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsOrthMap() const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isnamedifferentlanguage"></a>
### IsNameDifferentLanguage


<!-- auto-summary:methods:IsNameDifferentLanguage -->

> **Summary.** Reports whether name different language is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsNameDifferentLanguage() const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-islevelsavedata"></a>
### IsLevelSaveData


<!-- auto-summary:methods:IsLevelSaveData -->

> **Summary.** Reports whether level save data is true.

```cpp
UFUNCTION(BlueprintCallable)
bool IsLevelSaveData();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isgameloaded"></a>
### IsGameLoaded


<!-- auto-summary:methods:IsGameLoaded -->

> **Summary.** Reports whether game loaded is true.

```cpp
UFUNCTION(BlueprintCallable)
bool IsGameLoaded();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isfasttravelparam"></a>
### IsFastTravelParam


<!-- auto-summary:methods:IsFastTravelParam -->

> **Summary.** Checks whether travel has a nonzero life or satiety cost.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsFastTravelParam() const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-iseventmarkingpoint"></a>
### IsEventMarkingPoint


<!-- auto-summary:methods:IsEventMarkingPoint -->

> **Summary.** Tail call to the mapping library.

```cpp
UFUNCTION(BlueprintCallable)
bool IsEventMarkingPoint(const int32 EventId, const int32 SubIndex);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EventId` | Input | `const int32` | — |
| `SubIndex` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-iseventflag"></a>
### IsEventFlag


<!-- auto-summary:methods:IsEventFlag -->

> **Summary.** Read one packed event bit with an editor bounds check.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsEventFlag(const int32 FlagNo);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `FlagNo` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isactiveeventskip"></a>
### IsActiveEventSkip


<!-- auto-summary:methods:IsActiveEventSkip -->

> **Summary.** Checks whether event skip input is currently allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsActiveEventSkip(const bool bIsSequence) const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bIsSequence` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initializeweatheronloaded"></a>
### InitializeWeatherOnLoaded


<!-- auto-summary:methods:InitializeWeatherOnLoaded -->

> **Summary.** Initializes weather on loaded data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void InitializeWeatherOnLoaded(const bool bInitState);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bInitState` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initializenewgame"></a>
### InitializeNewGame


<!-- auto-summary:methods:InitializeNewGame -->

> **Summary.** Initializes player data and other state for a new game.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool InitializeNewGame(bool bKeepPlayTime);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bKeepPlayTime` | Input | `bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initializemappingonloaded"></a>
### InitializeMappingOnLoaded


<!-- auto-summary:methods:InitializeMappingOnLoaded -->

> **Summary.** Initializes mapping on loaded data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void InitializeMappingOnLoaded();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initializemapgimmicks"></a>
### InitializeMapGimmicks


<!-- auto-summary:methods:InitializeMapGimmicks -->

> **Summary.** Always returns false.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool InitializeMapGimmicks(const int32 MapId);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapId` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initializehelloparamater"></a>
### InitializeHelloParamater


<!-- auto-summary:methods:InitializeHelloParamater -->

> **Summary.** Initializes hello paramater.

```cpp
UFUNCTION(BlueprintCallable)
void InitializeHelloParamater(const FMIAHelloParamater& Paramater);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Paramater` | Input | `const FMIAHelloParamater&` | [FMIAHelloParamater](MIAHelloParamater.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initializegimmicksonloaded"></a>
### InitializeGimmicksOnLoaded


<!-- auto-summary:methods:InitializeGimmicksOnLoaded -->

> **Summary.** Initializes gimmicks on loaded data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void InitializeGimmicksOnLoaded(const bool bLoaded);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bLoaded` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initfasttravelparam"></a>
### InitFastTravelParam


<!-- auto-summary:methods:InitFastTravelParam -->

> **Summary.** Initializes fast travel param.

```cpp
UFUNCTION(BlueprintCallable)
void InitFastTravelParam();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasorderquest"></a>
### HasOrderQuest


<!-- auto-summary:methods:HasOrderQuest -->

> **Summary.** Reports whether order quest is present or available.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool HasOrderQuest(const int32 ID) const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasitemkind"></a>
### HasItemKind


<!-- auto-summary:methods:HasItemKind -->

> **Summary.** All three native bag scans pass -1 as the unrestricted work selector.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool HasItemKind(const EItemKind InKind, const bool bBackpack, const bool bItembox, const bool bImportant) const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| `bBackpack` | Input | `const bool` | — |
| `bItembox` | Input | `const bool` | — |
| `bImportant` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasitem"></a>
### HasItem


<!-- auto-summary:methods:HasItem -->

> **Summary.** Checks selected backpack, item box and important-bag inventories for the requested item.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool HasItem(const int32 ID, const bool bBackpack, const bool bItembox, const bool bImportant) const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `bBackpack` | Input | `const bool` | — |
| `bItembox` | Input | `const bool` | — |
| `bImportant` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hasclientquest"></a>
### HasClientQuest


<!-- auto-summary:methods:HasClientQuest -->

> **Summary.** Checks for a valid, nonzero-kind order quest assigned to the requested client.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool HasClientQuest(const int32 CharaID) const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `CharaID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gotoorth"></a>
### GoToOrth


<!-- auto-summary:methods:GoToOrth -->

> **Summary.** Handles go to orth.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void GoToOrth();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gotoabyss"></a>
### GoToAbyss


<!-- auto-summary:methods:GoToAbyss -->

> **Summary.** Handles go to abyss.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void GoToAbyss();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getvoicevolume"></a>
### GetVoiceVolume


<!-- auto-summary:methods:GetVoiceVolume -->

> **Summary.** Returns voice volume data or state.

```cpp
UFUNCTION(BlueprintCallable)
float GetVoiceVolume();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getusernameofdisplaylanguage"></a>
### GetUserNameOfDisplayLanguage


<!-- auto-summary:methods:GetUserNameOfDisplayLanguage -->

> **Summary.** Returns the player’s name translated into the selected display language.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FText GetUserNameOfDisplayLanguage() const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsupporternum"></a>
### GetSupporterNum


<!-- auto-summary:methods:GetSupporterNum -->

> **Summary.** Returns supporter num data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetSupporterNum() const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsupporterindex"></a>
### GetSupporterIndex


<!-- auto-summary:methods:GetSupporterIndex -->

> **Summary.** Returns supporter index.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetSupporterIndex(const int32 SupporterID) const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SupporterID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getstagefloorno"></a>
### GetStageFloorNo


<!-- auto-summary:methods:GetStageFloorNo -->

> **Summary.** Maps the current map number to one of five Abyss floors.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetStageFloorNo() const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsevolume"></a>
### GetSeVolume


<!-- auto-summary:methods:GetSeVolume -->

> **Summary.** Returns se volume data or state.

```cpp
UFUNCTION(BlueprintCallable)
float GetSeVolume();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getscreenresolutions"></a>
### GetScreenResolutions


<!-- auto-summary:methods:GetScreenResolutions -->

> **Summary.** Appends resolution pairs.

```cpp
UFUNCTION(BlueprintCallable)
void GetScreenResolutions(TArray<FString>& List, TArray<FVector2D>& Values);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `List` | Output reference | `TArray<FString>&` | — |
| `Values` | Output reference | `TArray<FVector2D>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getorderquestwork"></a>
### GetOrderQuestWork


<!-- auto-summary:methods:GetOrderQuestWork -->

> **Summary.** Returns order quest work data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetOrderQuestWork(const int32 ID, const int32 Index) const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Index` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getoptionhelpguide"></a>
### GetOptionHelpGuide


<!-- auto-summary:methods:GetOptionHelpGuide -->

> **Summary.** Returns option help guide.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetOptionHelpGuide() const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlastsaveslot"></a>
### GetLastSaveSlot


<!-- auto-summary:methods:GetLastSaveSlot -->

> **Summary.** Writes the result, result.

```cpp
UFUNCTION(BlueprintCallable)
int32 GetLastSaveSlot(const bool bIsSkipAuto, bool& bIsHello);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bIsSkipAuto` | Input | `const bool` | — |
| `bIsHello` | Output reference | `bool&` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getgameinstance"></a>
### GetGameInstance


<!-- auto-summary:methods:GetGameInstance -->

> **Summary.** Returns game instance.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static UMIAGameInstance* GetGameInstance();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UMIAGameInstance*` | [UMIAGameInstance](MIAGameInstance.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getflagmanager"></a>
### GetFlagManager


<!-- auto-summary:methods:GetFlagManager -->

> **Summary.** Returns flag manager.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UMIAFlagManagerSubsystem* GetFlagManager() const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UMIAFlagManagerSubsystem*` | [UMIAFlagManagerSubsystem](MIAFlagManagerSubsystem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfasttravelparam"></a>
### GetFastTravelParam


<!-- auto-summary:methods:GetFastTravelParam -->

> **Summary.** Writes the out max life, out old life, out now life.

```cpp
UFUNCTION(BlueprintCallable)
void GetFastTravelParam(float& OutMaxLife, float& OutOldLife, float& OutNowLife, float& OutOldSatiety, float& OutNowSatiety);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutMaxLife` | Output reference | `float&` | — |
| `OutOldLife` | Output reference | `float&` | — |
| `OutNowLife` | Output reference | `float&` | — |
| `OutOldSatiety` | Output reference | `float&` | — |
| `OutNowSatiety` | Output reference | `float&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-geteventvalue"></a>
### GetEventValue


<!-- auto-summary:methods:GetEventValue -->

> **Summary.** Returns event value.

```cpp
UFUNCTION(BlueprintCallable)
int32 GetEventValue(const int32 FlagNo);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `FlagNo` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdefaultname"></a>
### GetDefaultName


<!-- auto-summary:methods:GetDefaultName -->

> **Summary.** Returns default name data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
FText GetDefaultName() const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentsavegameversion"></a>
### GetCurrentSaveGameVersion


<!-- auto-summary:methods:GetCurrentSaveGameVersion -->

> **Summary.** Returns current save game version data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetCurrentSaveGameVersion() const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbgmvolume"></a>
### GetBgmVolume


<!-- auto-summary:methods:GetBgmVolume -->

> **Summary.** Returns background music volume data or state.

```cpp
UFUNCTION(BlueprintCallable)
float GetBgmVolume();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getabysstime"></a>
### GetAbyssTime


<!-- auto-summary:methods:GetAbyssTime -->

> **Summary.** Returns abyss time.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetAbyssTime(int32& Hour, int32& Minute);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Hour` | Output reference | `int32&` | — |
| `Minute` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-get_playtime"></a>
### get_PlayTime


<!-- auto-summary:methods:get_PlayTime -->

> **Summary.** Performs get play time using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FString get_PlayTime();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ftextreplaceplayername"></a>
### FTextReplacePlayerName


<!-- auto-summary:methods:FTextReplacePlayerName -->

> **Summary.** Handles f text replace player name.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FText FTextReplacePlayerName(const FText Text) const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Text` | Input | `const FText` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ftextreplaceitemname"></a>
### FTextReplaceItemName


<!-- auto-summary:methods:FTextReplaceItemName -->

> **Summary.** Uses the literal uppercase placeholder, a database display string and case-sensitive string replacement.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FText FTextReplaceItemName(const FText Text, const int32 ItemId) const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Text` | Input | `const FText` | — |
| `ItemId` | Input | `const int32` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ftextreplaceenemyname"></a>
### FTextReplaceEnemyName


<!-- auto-summary:methods:FTextReplaceEnemyName -->

> **Summary.** Uses the literal uppercase placeholder, a database display string and case-sensitive string replacement.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FText FTextReplaceEnemyName(const FText Text, const int32 EnemyId) const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Text` | Input | `const FText` | — |
| `EnemyId` | Input | `const int32` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-forcedquestclear"></a>
### ForcedQuestClear


<!-- auto-summary:methods:ForcedQuestClear -->

> **Summary.** Removes the first matching order quest and sets its cleared quest flag.

```cpp
UFUNCTION(BlueprintCallable)
void ForcedQuestClear(const int32 ID);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-expandhasitemkind"></a>
### ExpandHasItemKind


<!-- auto-summary:methods:ExpandHasItemKind -->

> **Summary.** Searches selected inventory containers for an item kind and optional work category.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool ExpandHasItemKind(const EItemKind InKind, const int32 InWork, const bool bBackpack, const bool bItembox, const bool bImportant) const;
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| `InWork` | Input | `const int32` | — |
| `bBackpack` | Input | `const bool` | — |
| `bItembox` | Input | `const bool` | — |
| `bImportant` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-eventflagon"></a>
### EventFlagOn


<!-- auto-summary:methods:EventFlagOn -->

> **Summary.** Handles event flag on.

```cpp
UFUNCTION(BlueprintCallable)
void EventFlagOn(const int32 FlagNo);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `FlagNo` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-eventflagoff"></a>
### EventFlagOff


<!-- auto-summary:methods:EventFlagOff -->

> **Summary.** Clear one packed event bit.

```cpp
UFUNCTION(BlueprintCallable)
void EventFlagOff(const int32 FlagNo);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `FlagNo` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enableeventweather"></a>
### EnableEventWeather


<!-- auto-summary:methods:EnableEventWeather -->

> **Summary.** Enables event weather behavior.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void EnableEventWeather(const FMIAWeatherParams& WeatherParams, AActor* ViewTarget);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WeatherParams` | Input | `const FMIAWeatherParams&` | [FMIAWeatherParams](MIAWeatherParams.md) |
| `ViewTarget` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-downloadmarkinginfos"></a>
### DownloadMarkingInfos


<!-- auto-summary:methods:DownloadMarkingInfos -->

> **Summary.** Performs download marking infos using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void DownloadMarkingInfos();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-disableeventweather"></a>
### DisableEventWeather


<!-- auto-summary:methods:DisableEventWeather -->

> **Summary.** Disables event weather behavior.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void DisableEventWeather(AActor* ViewTarget);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ViewTarget` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-deleteitem"></a>
### DeleteItem


<!-- auto-summary:methods:DeleteItem -->

> **Summary.** Removes important items outright or consumes matching item stacks from smallest upward.

```cpp
UFUNCTION(BlueprintCallable)
void DeleteItem(const int32 ID, const int32 Num);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-deletegame"></a>
### DeleteGame


<!-- auto-summary:methods:DeleteGame -->

> **Summary.** Removes game.

```cpp
UFUNCTION(BlueprintCallable)
void DeleteGame(const int32 SlotNo, const bool bIsHello);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SlotNo` | Input | `const int32` | — |
| `bIsHello` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cleartempbacklog"></a>
### ClearTempBackLog


<!-- auto-summary:methods:ClearTempBackLog -->

> **Summary.** Clears temp back log data or state.

```cpp
UFUNCTION(BlueprintCallable)
void ClearTempBackLog();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cleanupsavedata"></a>
### CleanupSaveData


<!-- auto-summary:methods:CleanupSaveData -->

> **Summary.** Releases the in-memory save snapshot after save processing.

```cpp
UFUNCTION(BlueprintCallable)
void CleanupSaveData();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changelevel"></a>
### ChangeLevel


<!-- auto-summary:methods:ChangeLevel -->

> **Summary.** Changes level from supplied input.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ChangeLevel(const int32 MapNo);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changedisplaylanguage"></a>
### ChangeDisplayLanguage


<!-- auto-summary:methods:ChangeDisplayLanguage -->

> **Summary.** Always returns false.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool ChangeDisplayLanguage();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canclearorderquest"></a>
### CanClearOrderQuest


<!-- auto-summary:methods:CanClearOrderQuest -->

> **Summary.** Checks whether clear order quest is allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanClearOrderQuest(const int32 ID);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-asplaysequence"></a>
### ASPlaySequence


<!-- auto-summary:methods:ASPlaySequence -->

> **Summary.** Performs as play sequence using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ASPlaySequence(ALevelScriptActor* Level, const FName SeqName, const FName RemoteEvent);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Level` | Input | `ALevelScriptActor*` | — |
| `SeqName` | Input | `const FName` | — |
| `RemoteEvent` | Input | `const FName` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-applyloaddata"></a>
### ApplyLoadData


<!-- auto-summary:methods:ApplyLoadData -->

> **Summary.** Restores preview player data and backpack.

```cpp
UFUNCTION(BlueprintCallable)
void ApplyLoadData();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-applylevelsavedata"></a>
### ApplyLevelSaveData


<!-- auto-summary:methods:ApplyLevelSaveData -->

> **Summary.** Restores the editor snapshot used for an inter-level transition.

```cpp
UFUNCTION(BlueprintCallable)
void ApplyLevelSaveData();
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addtempbacklog"></a>
### AddTempBackLog


<!-- auto-summary:methods:AddTempBackLog -->

> **Summary.** Adds temp back log.

```cpp
UFUNCTION(BlueprintCallable)
void AddTempBackLog(const int32 ID, const int32 Work);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Work` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addquest"></a>
### AddQuest


<!-- auto-summary:methods:AddQuest -->

> **Summary.** Adds quest.

```cpp
UFUNCTION(BlueprintCallable)
void AddQuest(const int32 ID);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addmoney"></a>
### AddMoney


<!-- auto-summary:methods:AddMoney -->

> **Summary.** Adds money with signed 32-bit saturation and returns the updated balance.

```cpp
UFUNCTION(BlueprintCallable)
int32 AddMoney(const int32 Value);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-additem"></a>
### AddItem


<!-- auto-summary:methods:AddItem -->

> **Summary.** Fills partial stacks from fullest to least before creating new slots.

```cpp
UFUNCTION(BlueprintCallable)
void AddItem(const int32 ID, const int32 Num);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addeventmarkingpoint"></a>
### AddEventMarkingPoint


<!-- auto-summary:methods:AddEventMarkingPoint -->

> **Summary.** The event fires after the map call, even if a duplicate was ignored.

```cpp
UFUNCTION(BlueprintCallable)
void AddEventMarkingPoint(const EMappingEventType EventType, const int32 EventId, const int32 SubIndex, const int32 MapId, const FVector Location, const bool bShowLocation, const int32 QuestId);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EventType` | Input | `const EMappingEventType` | [EMappingEventType](EMappingEventType.md) |
| `EventId` | Input | `const int32` | — |
| `SubIndex` | Input | `const int32` | — |
| `MapId` | Input | `const int32` | — |
| `Location` | Input | `const FVector` | — |
| `bShowLocation` | Input | `const bool` | — |
| `QuestId` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addbacklog"></a>
### AddBackLog


<!-- auto-summary:methods:AddBackLog -->

> **Summary.** Adds a dialogue log entry.

```cpp
UFUNCTION(BlueprintCallable)
void AddBackLog(const int32 ID, const int32 Work);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Work` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addabysstime"></a>
### AddAbyssTime


<!-- auto-summary:methods:AddAbyssTime -->

> **Summary.** Adds the requested item or state.

```cpp
UFUNCTION(BlueprintCallable)
void AddAbyssTime(const int32 Hour, const int32 Minute);
```

**Target:** a live `UMIAGameInstance` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Hour` | Input | `const int32` | — |
| `Minute` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ShippingCountry


<!-- auto-summary:fields:ShippingCountry -->

> **Summary.** Text used for shipping country.

```cpp
UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
FString ShippingCountry;
```

### Option


<!-- auto-summary:fields:Option -->

> **Summary.** Stored option value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAOption Option;
```

Connected types: [FMIAOption](MIAOption.md).

### InputMapping


<!-- auto-summary:fields:InputMapping -->

> **Summary.** Stored input mapping value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAInputMapping InputMapping;
```

Connected types: [FMIAInputMapping](MIAInputMapping.md).

### bIsSysLoad


<!-- auto-summary:fields:bIsSysLoad -->

> **Summary.** Indicates whether the object is marked sys load.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsSysLoad;
```

### bIsSaveData


<!-- auto-summary:fields:bIsSaveData -->

> **Summary.** Indicates whether the object is marked save data.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsSaveData;
```

### PlayBgmNo


<!-- auto-summary:fields:PlayBgmNo -->

> **Summary.** Numeric value for play background music no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PlayBgmNo;
```

### PlayBgmVolume


<!-- auto-summary:fields:PlayBgmVolume -->

> **Summary.** Numeric value for play background music volume.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PlayBgmVolume;
```

### PlayBgmHandle


<!-- auto-summary:fields:PlayBgmHandle -->

> **Summary.** Numeric value for play background music handle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PlayBgmHandle;
```

### TitleIndex


<!-- auto-summary:fields:TitleIndex -->

> **Summary.** Position of title in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 TitleIndex;
```

### PlayerAttribute


<!-- auto-summary:fields:PlayerAttribute -->

> **Summary.** Stored player attribute value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterAttribute PlayerAttribute;
```

Connected types: [FMIACharacterAttribute](MIACharacterAttribute.md).

### BackPackContents


<!-- auto-summary:fields:BackPackContents -->

> **Summary.** Stored back pack contents value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIABackPack BackPackContents;
```

Connected types: [FMIABackPack](MIABackPack.md).

### Money


<!-- auto-summary:fields:Money -->

> **Summary.** Numeric value for money.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Money;
```

### Itembox


<!-- auto-summary:fields:Itembox -->

> **Summary.** Stored itembox value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAItemBox Itembox;
```

Connected types: [FMIAItemBox](MIAItemBox.md).

### ImportantBag


<!-- auto-summary:fields:ImportantBag -->

> **Summary.** Stored important bag value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAImportantBag ImportantBag;
```

Connected types: [FMIAImportantBag](MIAImportantBag.md).

### bIsHelloMode


<!-- auto-summary:fields:bIsHelloMode -->

> **Summary.** Indicates whether the object is marked hello mode.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsHelloMode;
```

### bRegMode


<!-- auto-summary:fields:bRegMode -->

> **Summary.** Boolean flag for reg mode.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bRegMode;
```

### bForceExplorerCloth


<!-- auto-summary:fields:bForceExplorerCloth -->

> **Summary.** Boolean flag for force explorer cloth.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bForceExplorerCloth;
```

### HiredSupporter


<!-- auto-summary:fields:HiredSupporter -->

> **Summary.** Collection of hired supporter values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> HiredSupporter;
```

### PlayTime


<!-- auto-summary:fields:PlayTime -->

> **Summary.** Timing value for play time.

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
double PlayTime;
```

### PlayCount


<!-- auto-summary:fields:PlayCount -->

> **Summary.** Number of play.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PlayCount;
```

### EventProgress


<!-- auto-summary:fields:EventProgress -->

> **Summary.** Numeric value for event progress.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EventProgress;
```

### QuestManager


<!-- auto-summary:fields:QuestManager -->

> **Summary.** Stored quest manager value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAQuestManager QuestManager;
```

Connected types: [FMIAQuestManager](MIAQuestManager.md).

### bClearedHello


<!-- auto-summary:fields:bClearedHello -->

> **Summary.** Boolean flag for cleared hello.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bClearedHello;
```

### bReleasedDeep


<!-- auto-summary:fields:bReleasedDeep -->

> **Summary.** Boolean flag for released deep.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bReleasedDeep;
```

### EnemyLotteryList


<!-- auto-summary:fields:EnemyLotteryList -->

> **Summary.** Collection of enemy lottery list values.

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint32> EnemyLotteryList;
```

### MenuIndex


<!-- auto-summary:fields:MenuIndex -->

> **Summary.** Position of menu in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MenuIndex;
```

### PlayEventNo


<!-- auto-summary:fields:PlayEventNo -->

> **Summary.** Numeric value for play event no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PlayEventNo;
```

### PlayMapNo


<!-- auto-summary:fields:PlayMapNo -->

> **Summary.** Numeric value for play map no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PlayMapNo;
```

### PrevMapNo


<!-- auto-summary:fields:PrevMapNo -->

> **Summary.** Numeric value for prev map no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PrevMapNo;
```

### PrevMapPoint


<!-- auto-summary:fields:PrevMapPoint -->

> **Summary.** Numeric value for prev map point.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PrevMapPoint;
```

### EventFlags


<!-- auto-summary:fields:EventFlags -->

> **Summary.** Collection of event flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> EventFlags;
```

### EventValues


<!-- auto-summary:fields:EventValues -->

> **Summary.** Collection of event values values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> EventValues;
```

### FFBEs


<!-- auto-summary:fields:FFBEs -->

> **Summary.** Collection of ffb es values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UForceFeedbackEffect*> FFBEs;
```

### BackLogs


<!-- auto-summary:fields:BackLogs -->

> **Summary.** Collection of back logs values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIALog> BackLogs;
```

Connected types: [FMIALog](MIALog.md).

### TempBackLogs


<!-- auto-summary:fields:TempBackLogs -->

> **Summary.** Collection of temp back logs values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIALog> TempBackLogs;
```

Connected types: [FMIALog](MIALog.md).

### LoadWidget


<!-- auto-summary:fields:LoadWidget -->

> **Summary.** Stored load widget value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<ULoadScreenWidget> LoadWidget;
```

Connected types: [ULoadScreenWidget](../LoadingScreen/LoadScreenWidget.md).

### LoadWidgetObject


<!-- auto-summary:fields:LoadWidgetObject -->

> **Summary.** Reference to the load widget object object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
ULoadScreenWidget* LoadWidgetObject;
```

Connected types: [ULoadScreenWidget](../LoadingScreen/LoadScreenWidget.md).

### AutoSaveWidget


<!-- auto-summary:fields:AutoSaveWidget -->

> **Summary.** Stored auto save widget value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UUserWidget> AutoSaveWidget;
```

### AutoSaveWidgetObject


<!-- auto-summary:fields:AutoSaveWidgetObject -->

> **Summary.** Reference to the auto save widget object object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UUserWidget* AutoSaveWidgetObject;
```

### bAbyssTimeTick


<!-- auto-summary:fields:bAbyssTimeTick -->

> **Summary.** Boolean flag for abyss time tick.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bAbyssTimeTick;
```

### MapScreenState


<!-- auto-summary:fields:MapScreenState -->

> **Summary.** Stored map screen state value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAMapScreenState MapScreenState;
```

Connected types: [FMIAMapScreenState](MIAMapScreenState.md).

### WeatherState


<!-- auto-summary:fields:WeatherState -->

> **Summary.** Reference to the weather state object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAWeatherState* WeatherState;
```

Connected types: [UMIAWeatherState](MIAWeatherState.md).

### bEventWeatherEnabled


<!-- auto-summary:fields:bEventWeatherEnabled -->

> **Summary.** Boolean flag for event weather enabled.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEventWeatherEnabled;
```

### EventWeatherParams


<!-- auto-summary:fields:EventWeatherParams -->

> **Summary.** Stored event weather params value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAWeatherParams EventWeatherParams;
```

Connected types: [FMIAWeatherParams](MIAWeatherParams.md).

### EventWeatherVolumeIndex


<!-- auto-summary:fields:EventWeatherVolumeIndex -->

> **Summary.** Position of event weather volume in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EventWeatherVolumeIndex;
```

### bResetWeather


<!-- auto-summary:fields:bResetWeather -->

> **Summary.** Boolean flag for reset weather.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bResetWeather;
```

### bPauseWeather


<!-- auto-summary:fields:bPauseWeather -->

> **Summary.** Boolean flag for pause weather.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPauseWeather;
```

### GimmickState


<!-- auto-summary:fields:GimmickState -->

> **Summary.** Reference to the gimmick state object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAGimmickState* GimmickState;
```

Connected types: [UMIAGimmickState](MIAGimmickState.md).

### SpawnManager


<!-- auto-summary:fields:SpawnManager -->

> **Summary.** Reference to the spawn manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASpawnManager* SpawnManager;
```

Connected types: [UMIASpawnManager](MIASpawnManager.md).

### PhantomManager


<!-- auto-summary:fields:PhantomManager -->

> **Summary.** Reference to the phantom manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAPhantomManager* PhantomManager;
```

Connected types: [AMIAPhantomManager](MIAPhantomManager.md).

### SetupItemManager


<!-- auto-summary:fields:SetupItemManager -->

> **Summary.** Reference to the setup item manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASetupItemManager* SetupItemManager;
```

Connected types: [UMIASetupItemManager](MIASetupItemManager.md).

### TutorialQueueForPlayback


<!-- auto-summary:fields:TutorialQueueForPlayback -->

> **Summary.** Collection of tutorial queue for playback values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> TutorialQueueForPlayback;
```

### SystemSaveGame


<!-- auto-summary:fields:SystemSaveGame -->

> **Summary.** Reference to the system save game object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASystemSaveGame* SystemSaveGame;
```

Connected types: [UMIASystemSaveGame](MIASystemSaveGame.md).

### CurrentSaveGame


<!-- auto-summary:fields:CurrentSaveGame -->

> **Summary.** Reference to the current save game object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASaveGame* CurrentSaveGame;
```

Connected types: [UMIASaveGame](MIASaveGame.md).

### DeleteSaveGame


<!-- auto-summary:fields:DeleteSaveGame -->

> **Summary.** Reference to the delete save game object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASaveGame* DeleteSaveGame;
```

Connected types: [UMIASaveGame](MIASaveGame.md).

### SlotInfos


<!-- auto-summary:fields:SlotInfos -->

> **Summary.** Collection of slot infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FSaveHeader> SlotInfos;
```

Connected types: [FSaveHeader](SaveHeader.md).

### MergedTutorialFlags


<!-- auto-summary:fields:MergedTutorialFlags -->

> **Summary.** Collection of merged tutorial flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> MergedTutorialFlags;
```

### bSaveLoadCompleted


<!-- auto-summary:fields:bSaveLoadCompleted -->

> **Summary.** Boolean flag for save load completed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSaveLoadCompleted;
```

### RetireSaveGame


<!-- auto-summary:fields:RetireSaveGame -->

> **Summary.** Reference to the retire save game object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASaveGame* RetireSaveGame;
```

Connected types: [UMIASaveGame](MIASaveGame.md).

### OnSystemLoadCompleted


<!-- auto-summary:fields:OnSystemLoadCompleted -->

> **Summary.** Callback invoked when system load completed occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASystemLoadCompletedDelegate OnSystemLoadCompleted;
```

Connected types: [FMIASystemLoadCompletedDelegate](MIASystemLoadCompletedDelegateDelegate.md).

### OnSystemSaveCompleted


<!-- auto-summary:fields:OnSystemSaveCompleted -->

> **Summary.** Callback invoked when system save completed occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASystemSaveCompletedDelegate OnSystemSaveCompleted;
```

Connected types: [FMIASystemSaveCompletedDelegate](MIASystemSaveCompletedDelegateDelegate.md).

### OnLoadCompleted


<!-- auto-summary:fields:OnLoadCompleted -->

> **Summary.** Callback invoked when load completed occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIALoadCompletedDelegate OnLoadCompleted;
```

Connected types: [FMIALoadCompletedDelegate](MIALoadCompletedDelegateDelegate.md).

### OnSaveCompleted


<!-- auto-summary:fields:OnSaveCompleted -->

> **Summary.** Callback invoked when save completed occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASaveCompletedDelegate OnSaveCompleted;
```

Connected types: [FMIASaveCompletedDelegate](MIASaveCompletedDelegateDelegate.md).

### OnListupCompleted


<!-- auto-summary:fields:OnListupCompleted -->

> **Summary.** Callback invoked when listup completed occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAListupCompletedDelegate OnListupCompleted;
```

Connected types: [FMIAListupCompletedDelegate](MIAListupCompletedDelegateDelegate.md).

### LSD_PlayVoiceID


<!-- auto-summary:fields:LSD_PlayVoiceID -->

> **Summary.** Identifier for lsd play voice.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 LSD_PlayVoiceID;
```

### LS_WorkTag


<!-- auto-summary:fields:LS_WorkTag -->

> **Summary.** Stored ls work tag value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName LS_WorkTag;
```
