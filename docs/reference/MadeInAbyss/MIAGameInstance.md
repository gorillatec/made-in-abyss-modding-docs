# UMIAGameInstance

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 250 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 253 · C++ access: `public` · callable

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

Header line 256 · C++ access: `public` · callable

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

Header line 259 · C++ access: `public` · callable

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

Header line 262 · C++ access: `public` · callable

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

Header line 265 · C++ access: `public` · callable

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

Header line 268 · C++ access: `public` · callable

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

Header line 271 · C++ access: `public` · callable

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

Header line 274 · C++ access: `public` · callable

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

Header line 277 · C++ access: `public` · callable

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

Header line 280 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 283 · C++ access: `public` · callable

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

Header line 286 · C++ access: `public` · callable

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

Header line 289 · C++ access: `public` · callable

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

Header line 292 · C++ access: `public` · callable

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

Header line 295 · C++ access: `public` · callable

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

Header line 298 · C++ access: `public` · callable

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

Header line 301 · C++ access: `public` · overridable native event; callable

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

Header line 304 · C++ access: `public` · callable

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

Header line 307 · C++ access: `public` · callable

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

Header line 310 · C++ access: `public` · callable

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

Header line 313 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 316 · C++ access: `public` · callable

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

Header line 319 · C++ access: `public` · overridable native event; callable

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

Header line 322 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 325 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 328 · C++ access: `public` · callable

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

Header line 331 · C++ access: `public` · pure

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

Header line 334 · C++ access: `public` · callable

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

Header line 337 · C++ access: `public` · callable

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

Header line 340 · C++ access: `public` · callable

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

Header line 343 · C++ access: `public` · callable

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

Header line 346 · C++ access: `public` · pure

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

Header line 349 · C++ access: `public` · pure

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

Header line 352 · C++ access: `public` · pure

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

Header line 355 · C++ access: `public` · pure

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

Header line 358 · C++ access: `public` · callable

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

Header line 361 · C++ access: `public` · callable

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

Header line 364 · C++ access: `public` · pure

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

Header line 367 · C++ access: `public` · callable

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

Header line 370 · C++ access: `public` · pure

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

Header line 373 · C++ access: `public` · pure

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

Header line 376 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 379 · C++ access: `public` · overridable native event; callable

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

Header line 382 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 385 · C++ access: `public` · overridable native event; callable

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

Header line 388 · C++ access: `public` · callable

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

Header line 391 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 394 · C++ access: `public` · callable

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

Header line 397 · C++ access: `public` · pure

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

Header line 400 · C++ access: `public` · pure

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

Header line 403 · C++ access: `public` · pure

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

Header line 406 · C++ access: `public` · pure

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

Header line 409 · C++ access: `public` · overridable native event; callable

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

Header line 412 · C++ access: `public` · overridable native event; callable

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

Header line 415 · C++ access: `public` · callable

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

Header line 418 · C++ access: `public` · pure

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

Header line 421 · C++ access: `public` · pure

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

Header line 424 · C++ access: `public` · pure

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

Header line 427 · C++ access: `public` · pure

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

Header line 430 · C++ access: `public` · callable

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

Header line 433 · C++ access: `public` · callable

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

Header line 436 · C++ access: `public` · pure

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

Header line 439 · C++ access: `public` · pure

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

Header line 442 · C++ access: `public` · callable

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

Header line 445 · C++ access: `public` · pure; static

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

Header line 448 · C++ access: `public` · pure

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

Header line 451 · C++ access: `public` · callable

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

Header line 454 · C++ access: `public` · callable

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

Header line 457 · C++ access: `public` · Blueprint implementation event; pure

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

Header line 460 · C++ access: `public` · pure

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

Header line 463 · C++ access: `public` · callable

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

Header line 466 · C++ access: `public` · pure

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

Header line 469 · C++ access: `public` · pure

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

Header line 472 · C++ access: `public` · pure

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

Header line 475 · C++ access: `public` · pure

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

Header line 478 · C++ access: `public` · pure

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

Header line 481 · C++ access: `public` · callable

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

Header line 484 · C++ access: `public` · pure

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

Header line 487 · C++ access: `public` · callable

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

Header line 490 · C++ access: `public` · callable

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

Header line 493 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 496 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 499 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 502 · C++ access: `public` · callable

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

Header line 505 · C++ access: `public` · callable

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

Header line 508 · C++ access: `public` · callable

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

Header line 511 · C++ access: `public` · callable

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

Header line 514 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 517 · C++ access: `public` · overridable native event; callable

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

Header line 520 · C++ access: `public` · pure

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

Header line 523 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 526 · C++ access: `public` · callable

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

Header line 529 · C++ access: `public` · callable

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

Header line 532 · C++ access: `public` · callable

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

Header line 535 · C++ access: `public` · callable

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

Header line 538 · C++ access: `public` · callable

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

Header line 541 · C++ access: `public` · callable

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

Header line 544 · C++ access: `public` · callable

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

Header line 547 · C++ access: `public` · callable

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

Header line 550 · C++ access: `public` · callable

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

Header line 48 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
FString ShippingCountry;
```

### Option

Header line 51 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAOption Option;
```

Connected types: [FMIAOption](MIAOption.md).

### InputMapping

Header line 54 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAInputMapping InputMapping;
```

Connected types: [FMIAInputMapping](MIAInputMapping.md).

### bIsSysLoad

Header line 57 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsSysLoad;
```

### bIsSaveData

Header line 60 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsSaveData;
```

### PlayBgmNo

Header line 63 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PlayBgmNo;
```

### PlayBgmVolume

Header line 66 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PlayBgmVolume;
```

### PlayBgmHandle

Header line 69 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PlayBgmHandle;
```

### TitleIndex

Header line 72 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 TitleIndex;
```

### PlayerAttribute

Header line 75 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterAttribute PlayerAttribute;
```

Connected types: [FMIACharacterAttribute](MIACharacterAttribute.md).

### BackPackContents

Header line 78 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIABackPack BackPackContents;
```

Connected types: [FMIABackPack](MIABackPack.md).

### Money

Header line 81 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Money;
```

### Itembox

Header line 84 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAItemBox Itembox;
```

Connected types: [FMIAItemBox](MIAItemBox.md).

### ImportantBag

Header line 87 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAImportantBag ImportantBag;
```

Connected types: [FMIAImportantBag](MIAImportantBag.md).

### bIsHelloMode

Header line 90 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsHelloMode;
```

### bRegMode

Header line 93 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bRegMode;
```

### bForceExplorerCloth

Header line 96 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bForceExplorerCloth;
```

### HiredSupporter

Header line 99 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> HiredSupporter;
```

### PlayTime

Header line 102 · C++ `public` · no Blueprint read/write flag

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
double PlayTime;
```

### PlayCount

Header line 105 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PlayCount;
```

### EventProgress

Header line 108 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EventProgress;
```

### QuestManager

Header line 111 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAQuestManager QuestManager;
```

Connected types: [FMIAQuestManager](MIAQuestManager.md).

### bClearedHello

Header line 114 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bClearedHello;
```

### bReleasedDeep

Header line 117 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bReleasedDeep;
```

### EnemyLotteryList

Header line 120 · C++ `public` · no Blueprint read/write flag

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint32> EnemyLotteryList;
```

### MenuIndex

Header line 123 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 MenuIndex;
```

### PlayEventNo

Header line 126 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PlayEventNo;
```

### PlayMapNo

Header line 129 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PlayMapNo;
```

### PrevMapNo

Header line 132 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PrevMapNo;
```

### PrevMapPoint

Header line 135 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PrevMapPoint;
```

### EventFlags

Header line 138 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> EventFlags;
```

### EventValues

Header line 141 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> EventValues;
```

### FFBEs

Header line 144 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UForceFeedbackEffect*> FFBEs;
```

### BackLogs

Header line 147 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIALog> BackLogs;
```

Connected types: [FMIALog](MIALog.md).

### TempBackLogs

Header line 150 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIALog> TempBackLogs;
```

Connected types: [FMIALog](MIALog.md).

### LoadWidget

Header line 153 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<ULoadScreenWidget> LoadWidget;
```

Connected types: [ULoadScreenWidget](../LoadingScreen/LoadScreenWidget.md).

### LoadWidgetObject

Header line 156 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
ULoadScreenWidget* LoadWidgetObject;
```

Connected types: [ULoadScreenWidget](../LoadingScreen/LoadScreenWidget.md).

### AutoSaveWidget

Header line 159 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UUserWidget> AutoSaveWidget;
```

### AutoSaveWidgetObject

Header line 162 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UUserWidget* AutoSaveWidgetObject;
```

### bAbyssTimeTick

Header line 165 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bAbyssTimeTick;
```

### MapScreenState

Header line 168 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAMapScreenState MapScreenState;
```

Connected types: [FMIAMapScreenState](MIAMapScreenState.md).

### WeatherState

Header line 171 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAWeatherState* WeatherState;
```

Connected types: [UMIAWeatherState](MIAWeatherState.md).

### bEventWeatherEnabled

Header line 174 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEventWeatherEnabled;
```

### EventWeatherParams

Header line 177 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAWeatherParams EventWeatherParams;
```

Connected types: [FMIAWeatherParams](MIAWeatherParams.md).

### EventWeatherVolumeIndex

Header line 180 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EventWeatherVolumeIndex;
```

### bResetWeather

Header line 183 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bResetWeather;
```

### bPauseWeather

Header line 186 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPauseWeather;
```

### GimmickState

Header line 189 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAGimmickState* GimmickState;
```

Connected types: [UMIAGimmickState](MIAGimmickState.md).

### SpawnManager

Header line 192 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASpawnManager* SpawnManager;
```

Connected types: [UMIASpawnManager](MIASpawnManager.md).

### PhantomManager

Header line 195 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAPhantomManager* PhantomManager;
```

Connected types: [AMIAPhantomManager](MIAPhantomManager.md).

### SetupItemManager

Header line 198 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASetupItemManager* SetupItemManager;
```

Connected types: [UMIASetupItemManager](MIASetupItemManager.md).

### TutorialQueueForPlayback

Header line 201 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> TutorialQueueForPlayback;
```

### SystemSaveGame

Header line 204 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASystemSaveGame* SystemSaveGame;
```

Connected types: [UMIASystemSaveGame](MIASystemSaveGame.md).

### CurrentSaveGame

Header line 207 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASaveGame* CurrentSaveGame;
```

Connected types: [UMIASaveGame](MIASaveGame.md).

### DeleteSaveGame

Header line 210 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASaveGame* DeleteSaveGame;
```

Connected types: [UMIASaveGame](MIASaveGame.md).

### SlotInfos

Header line 213 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FSaveHeader> SlotInfos;
```

Connected types: [FSaveHeader](SaveHeader.md).

### MergedTutorialFlags

Header line 216 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> MergedTutorialFlags;
```

### bSaveLoadCompleted

Header line 219 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSaveLoadCompleted;
```

### RetireSaveGame

Header line 222 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIASaveGame* RetireSaveGame;
```

Connected types: [UMIASaveGame](MIASaveGame.md).

### OnSystemLoadCompleted

Header line 226 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASystemLoadCompletedDelegate OnSystemLoadCompleted;
```

Connected types: [FMIASystemLoadCompletedDelegate](MIASystemLoadCompletedDelegateDelegate.md).

### OnSystemSaveCompleted

Header line 229 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASystemSaveCompletedDelegate OnSystemSaveCompleted;
```

Connected types: [FMIASystemSaveCompletedDelegate](MIASystemSaveCompletedDelegateDelegate.md).

### OnLoadCompleted

Header line 232 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIALoadCompletedDelegate OnLoadCompleted;
```

Connected types: [FMIALoadCompletedDelegate](MIALoadCompletedDelegateDelegate.md).

### OnSaveCompleted

Header line 235 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASaveCompletedDelegate OnSaveCompleted;
```

Connected types: [FMIASaveCompletedDelegate](MIASaveCompletedDelegateDelegate.md).

### OnListupCompleted

Header line 238 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAListupCompletedDelegate OnListupCompleted;
```

Connected types: [FMIAListupCompletedDelegate](MIAListupCompletedDelegateDelegate.md).

### LSD_PlayVoiceID

Header line 242 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 LSD_PlayVoiceID;
```

### LS_WorkTag

Header line 245 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName LS_WorkTag;
```
