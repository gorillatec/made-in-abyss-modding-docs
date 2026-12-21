# AMIAPlayerController

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Controls player input or AI behavior; extends player controller.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPlayerController">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAPlayerController : public APlayerController, public IMIAPadInterface, public IMIAQuestMarkInterface, public IButtonPartsInterface
```

## Inheritance and interfaces

- `APlayerController` (engine/external)
- [IMIAPadInterface](MIAPadInterface.md)
- [IMIAQuestMarkInterface](MIAQuestMarkInterface.md)
- [IButtonPartsInterface](ButtonPartsInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateMapMenuEventTypes](#fn-updatemapmenueventtypes) | Blueprint implementation event; callable |
| [ShowHUD](#fn-showhud) | Blueprint implementation event; callable |
| [SetOpenedSystemMenu](#fn-setopenedsystemmenu) | callable |
| [SetOffsetDepth](#fn-setoffsetdepth) | Blueprint implementation event; callable |
| [SetMenuOpenBan](#fn-setmenuopenban) | callable |
| [SetHUDControl](#fn-sethudcontrol) | overridable native event; callable |
| [SetFastTravelDecParamater](#fn-setfasttraveldecparamater) | Blueprint implementation event; callable |
| [SetEventWidgetPause](#fn-seteventwidgetpause) | Blueprint implementation event; callable |
| [SetDisableSkipConfirm](#fn-setdisableskipconfirm) | callable |
| [ReleaseSupporterPanel](#fn-releasesupporterpanel) | callable |
| [ReCreateQuestMarkWidget](#fn-recreatequestmarkwidget) | Blueprint implementation event; callable |
| [ReCreateEventWidget](#fn-recreateeventwidget) | Blueprint implementation event; callable |
| [OpenSelectMapMenu](#fn-openselectmapmenu) | Blueprint implementation event; callable |
| [OpenMapNamePlate](#fn-openmapnameplate) | Blueprint implementation event; callable |
| [OpenChgMapMenu](#fn-openchgmapmenu) | Blueprint implementation event; callable |
| [IsRegdButtonReleased](#fn-isregdbuttonreleased) | pure |
| [IsRegdButtonPressed](#fn-isregdbuttonpressed) | pure |
| [IsRegdButtonEnabled](#fn-isregdbuttonenabled) | pure |
| [IsOpenedMenu](#fn-isopenedmenu) | overridable native event; pure |
| [IsInOrthMap](#fn-isinorthmap) | Blueprint implementation event; pure |
| [IsDecParamaterBusy](#fn-isdecparamaterbusy) | Blueprint implementation event; pure |
| [IsChgMapMenuBusy](#fn-ischgmapmenubusy) | Blueprint implementation event; pure |
| [IsButtonRepeated](#fn-isbuttonrepeated) | pure |
| [IsButtonReleased](#fn-isbuttonreleased) | pure |
| [IsButtonPressed](#fn-isbuttonpressed) | pure |
| [IsButtonEnabled](#fn-isbuttonenabled) | pure |
| [HideInSequence](#fn-hideinsequence) | callable |
| [HideHUD](#fn-hidehud) | Blueprint implementation event; callable |
| [GetRightInputAxis](#fn-getrightinputaxis) | pure |
| [GetRegdButtonEnabledBit](#fn-getregdbuttonenabledbit) | pure |
| [GetLeftInputAxis](#fn-getleftinputaxis) | pure |
| [GetKeyStateDownTime](#fn-getkeystatedowntime) | pure |
| [GetChgMapMenuResult](#fn-getchgmapmenuresult) | Blueprint implementation event; pure |
| [GetButtonEnabledBit](#fn-getbuttonenabledbit) | pure |
| [CanOpenSystemMenu](#fn-canopensystemmenu) | overridable native event; pure |
| [CanOpenMenu](#fn-canopenmenu) | overridable native event; pure |

<a id="fn-updatemapmenueventtypes"></a>
### UpdateMapMenuEventTypes


<!-- auto-summary:methods:UpdateMapMenuEventTypes -->

> **Summary.** Updates map menu event types from current game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void UpdateMapMenuEventTypes(const TArray<EMappingEventType>& EventTypes);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EventTypes` | Input | `const TArray<EMappingEventType>&` | [EMappingEventType](EMappingEventType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-showhud"></a>
### ShowHUD


<!-- auto-summary:methods:ShowHUD -->

> **Summary.** Shows hud in the current view.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ShowHUD(const bool bIsAnime);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bIsAnime` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setopenedsystemmenu"></a>
### SetOpenedSystemMenu


<!-- auto-summary:methods:SetOpenedSystemMenu -->

> **Summary.** Sets opened system menu.

```cpp
UFUNCTION(BlueprintCallable)
bool SetOpenedSystemMenu(const bool bFlag);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setoffsetdepth"></a>
### SetOffsetDepth


<!-- auto-summary:methods:SetOffsetDepth -->

> **Summary.** Sets or updates offset depth.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void SetOffsetDepth(const int32 InDepth);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InDepth` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmenuopenban"></a>
### SetMenuOpenBan


<!-- auto-summary:methods:SetMenuOpenBan -->

> **Summary.** Sets menu open ban.

```cpp
UFUNCTION(BlueprintCallable)
bool SetMenuOpenBan(const bool bFlag);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-sethudcontrol"></a>
### SetHUDControl


<!-- auto-summary:methods:SetHUDControl -->

> **Summary.** Sets or updates hud control.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetHUDControl(const bool bFlag);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setfasttraveldecparamater"></a>
### SetFastTravelDecParamater


<!-- auto-summary:methods:SetFastTravelDecParamater -->

> **Summary.** Sets or updates fast travel dec paramater.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool SetFastTravelDecParamater();
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-seteventwidgetpause"></a>
### SetEventWidgetPause


<!-- auto-summary:methods:SetEventWidgetPause -->

> **Summary.** Sets or updates event widget pause.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool SetEventWidgetPause(const bool bFlag);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setdisableskipconfirm"></a>
### SetDisableSkipConfirm


<!-- auto-summary:methods:SetDisableSkipConfirm -->

> **Summary.** Sets or updates disable skip confirm.

```cpp
UFUNCTION(BlueprintCallable)
void SetDisableSkipConfirm();
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-releasesupporterpanel"></a>
### ReleaseSupporterPanel


<!-- auto-summary:methods:ReleaseSupporterPanel -->

> **Summary.** Dispatch to the stock controller interface.

```cpp
UFUNCTION(BlueprintCallable)
void ReleaseSupporterPanel(const int32 Index);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-recreatequestmarkwidget"></a>
### ReCreateQuestMarkWidget


<!-- auto-summary:methods:ReCreateQuestMarkWidget -->

> **Summary.** Performs re create quest mark widget using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool ReCreateQuestMarkWidget(const int32 InZOrder);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InZOrder` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-recreateeventwidget"></a>
### ReCreateEventWidget


<!-- auto-summary:methods:ReCreateEventWidget -->

> **Summary.** Performs re create event widget using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool ReCreateEventWidget(const int32 InZOrder);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InZOrder` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-openselectmapmenu"></a>
### OpenSelectMapMenu


<!-- auto-summary:methods:OpenSelectMapMenu -->

> **Summary.** Performs open select map menu using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OpenSelectMapMenu(const TArray<FText>& InItems, const FText& InTitle, const TArray<EMappingEventType>& EventTypes, const TArray<int32>& InIds);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InItems` | Input | `const TArray<FText>&` | — |
| `InTitle` | Input | `const FText&` | — |
| `EventTypes` | Input | `const TArray<EMappingEventType>&` | [EMappingEventType](EMappingEventType.md) |
| `InIds` | Input | `const TArray<int32>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-openmapnameplate"></a>
### OpenMapNamePlate


<!-- auto-summary:methods:OpenMapNamePlate -->

> **Summary.** Performs open map name plate using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool OpenMapNamePlate(const int32 MapId);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapId` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-openchgmapmenu"></a>
### OpenChgMapMenu


<!-- auto-summary:methods:OpenChgMapMenu -->

> **Summary.** Performs open chg map menu using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OpenChgMapMenu(const TArray<FText>& InItems);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InItems` | Input | `const TArray<FText>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isregdbuttonreleased"></a>
### IsRegdButtonReleased


<!-- auto-summary:methods:IsRegdButtonReleased -->

> **Summary.** SetControllerSample provides the private registered masks, axes and press timestamps.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsRegdButtonReleased(const EKeyStateAssign Assign);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EKeyStateAssign` | [EKeyStateAssign](EKeyStateAssign.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isregdbuttonpressed"></a>
### IsRegdButtonPressed


<!-- auto-summary:methods:IsRegdButtonPressed -->

> **Summary.** SetControllerSample provides the private registered masks, axes and press timestamps.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsRegdButtonPressed(const EKeyStateAssign Assign);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EKeyStateAssign` | [EKeyStateAssign](EKeyStateAssign.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isregdbuttonenabled"></a>
### IsRegdButtonEnabled


<!-- auto-summary:methods:IsRegdButtonEnabled -->

> **Summary.** SetControllerSample provides the private registered masks, axes and press timestamps.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsRegdButtonEnabled(const EKeyStateAssign Assign);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EKeyStateAssign` | [EKeyStateAssign](EKeyStateAssign.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isopenedmenu"></a>
### IsOpenedMenu


<!-- auto-summary:methods:IsOpenedMenu -->

> **Summary.** Checks whether the normal menu or system menu is open.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent, BlueprintPure)
bool IsOpenedMenu() const;
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isinorthmap"></a>
### IsInOrthMap


<!-- auto-summary:methods:IsInOrthMap -->

> **Summary.** Reports whether in orth map is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
bool IsInOrthMap();
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isdecparamaterbusy"></a>
### IsDecParamaterBusy


<!-- auto-summary:methods:IsDecParamaterBusy -->

> **Summary.** Reports whether dec paramater busy is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
bool IsDecParamaterBusy();
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ischgmapmenubusy"></a>
### IsChgMapMenuBusy


<!-- auto-summary:methods:IsChgMapMenuBusy -->

> **Summary.** Reports whether chg map menu busy is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
bool IsChgMapMenuBusy();
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isbuttonrepeated"></a>
### IsButtonRepeated


<!-- auto-summary:methods:IsButtonRepeated -->

> **Summary.** Reports whether button repeated is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsButtonRepeated(const EKeyStateAssign Assign);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EKeyStateAssign` | [EKeyStateAssign](EKeyStateAssign.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isbuttonreleased"></a>
### IsButtonReleased


<!-- auto-summary:methods:IsButtonReleased -->

> **Summary.** Reports whether button released is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsButtonReleased(const EKeyStateAssign Assign);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EKeyStateAssign` | [EKeyStateAssign](EKeyStateAssign.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isbuttonpressed"></a>
### IsButtonPressed


<!-- auto-summary:methods:IsButtonPressed -->

> **Summary.** Reports whether button pressed is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsButtonPressed(const EKeyStateAssign Assign);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EKeyStateAssign` | [EKeyStateAssign](EKeyStateAssign.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isbuttonenabled"></a>
### IsButtonEnabled


<!-- auto-summary:methods:IsButtonEnabled -->

> **Summary.** Checks whether the assigned button bit is enabled.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsButtonEnabled(const EKeyStateAssign Assign);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EKeyStateAssign` | [EKeyStateAssign](EKeyStateAssign.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hideinsequence"></a>
### HideInSequence


<!-- auto-summary:methods:HideInSequence -->

> **Summary.** Hides in sequence.

```cpp
UFUNCTION(BlueprintCallable)
void HideInSequence(bool bHide);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bHide` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hidehud"></a>
### HideHUD


<!-- auto-summary:methods:HideHUD -->

> **Summary.** Hides hud from view.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void HideHUD(const bool bIsAnime);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bIsAnime` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getrightinputaxis"></a>
### GetRightInputAxis


<!-- auto-summary:methods:GetRightInputAxis -->

> **Summary.** SetControllerSample provides the private registered masks, axes and press timestamps.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector2D GetRightInputAxis();
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector2D` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getregdbuttonenabledbit"></a>
### GetRegdButtonEnabledBit


<!-- auto-summary:methods:GetRegdButtonEnabledBit -->

> **Summary.** SetControllerSample provides the private registered masks, axes and press timestamps.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetRegdButtonEnabledBit() const;
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getleftinputaxis"></a>
### GetLeftInputAxis


<!-- auto-summary:methods:GetLeftInputAxis -->

> **Summary.** SetControllerSample provides the private registered masks, axes and press timestamps.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector2D GetLeftInputAxis();
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector2D` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getkeystatedowntime"></a>
### GetKeyStateDownTime


<!-- auto-summary:methods:GetKeyStateDownTime -->

> **Summary.** SetControllerSample provides the private registered masks, axes and press timestamps.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetKeyStateDownTime(const EKeyStateAssign Assign);
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EKeyStateAssign` | [EKeyStateAssign](EKeyStateAssign.md) |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getchgmapmenuresult"></a>
### GetChgMapMenuResult


<!-- auto-summary:methods:GetChgMapMenuResult -->

> **Summary.** Returns chg map menu result data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
int32 GetChgMapMenuResult();
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbuttonenabledbit"></a>
### GetButtonEnabledBit


<!-- auto-summary:methods:GetButtonEnabledBit -->

> **Summary.** Uses the pre-existing SetWidgetInputState preview of the ordinary enabled mask.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetButtonEnabledBit() const;
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canopensystemmenu"></a>
### CanOpenSystemMenu


<!-- auto-summary:methods:CanOpenSystemMenu -->

> **Summary.** Checks whether the current game state allows the system menu to open.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent, BlueprintPure)
bool CanOpenSystemMenu() const;
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canopenmenu"></a>
### CanOpenMenu


<!-- auto-summary:methods:CanOpenMenu -->

> **Summary.** Checks whether the current game state allows a menu to open.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent, BlueprintPure)
bool CanOpenMenu() const;
```

**Target:** a live `AMIAPlayerController` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnEndedASEvent


<!-- auto-summary:fields:OnEndedASEvent -->

> **Summary.** Callback invoked when ended as event occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEndedASEventDelegate OnEndedASEvent;
```

Connected types: [FMIAEndedASEventDelegate](MIAEndedASEventDelegateDelegate.md).

### EventPartsWidget


<!-- auto-summary:fields:EventPartsWidget -->

> **Summary.** Reference to the event parts widget object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAEventWidget* EventPartsWidget;
```

Connected types: [UMIAEventWidget](MIAEventWidget.md).

### EventPartsWidgetZOrder


<!-- auto-summary:fields:EventPartsWidgetZOrder -->

> **Summary.** Numeric value for event parts widget z order.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EventPartsWidgetZOrder;
```

### bCanOpenMenu


<!-- auto-summary:fields:bCanOpenMenu -->

> **Summary.** Indicates whether open menu is allowed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCanOpenMenu;
```

### bCanOpenSystemMenu


<!-- auto-summary:fields:bCanOpenSystemMenu -->

> **Summary.** Indicates whether open system menu is allowed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCanOpenSystemMenu;
```

### bMenuOpenBan


<!-- auto-summary:fields:bMenuOpenBan -->

> **Summary.** Boolean flag for menu open ban.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMenuOpenBan;
```

### bOpenedSystemMenu


<!-- auto-summary:fields:bOpenedSystemMenu -->

> **Summary.** Boolean flag for opened system menu.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bOpenedSystemMenu;
```

### bIsEventPlay


<!-- auto-summary:fields:bIsEventPlay -->

> **Summary.** Indicates whether the object is marked event play.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsEventPlay;
```

### bDisableSkipConfirm


<!-- auto-summary:fields:bDisableSkipConfirm -->

> **Summary.** Boolean flag for disable skip confirm.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDisableSkipConfirm;
```

### bHUDControlFlag


<!-- auto-summary:fields:bHUDControlFlag -->

> **Summary.** Boolean flag for hud control flag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bHUDControlFlag;
```

### bShowedMenu


<!-- auto-summary:fields:bShowedMenu -->

> **Summary.** Boolean flag for showed menu.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowedMenu;
```

### OnPossessedDelegate


<!-- auto-summary:fields:OnPossessedDelegate -->

> **Summary.** Callback invoked when possessed delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAOnPossessedDelegate OnPossessedDelegate;
```

Connected types: [FMIAOnPossessedDelegate](MIAOnPossessedDelegateDelegate.md).

### OnUnPossessedDelegate


<!-- auto-summary:fields:OnUnPossessedDelegate -->

> **Summary.** Callback invoked when un possessed delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAOnUnPossessedDelegate OnUnPossessedDelegate;
```

Connected types: [FMIAOnUnPossessedDelegate](MIAOnUnPossessedDelegateDelegate.md).

### BackupHideFlags


<!-- auto-summary:fields:BackupHideFlags -->

> **Summary.** Lookup table for backup hide flags.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<AActor*, bool> BackupHideFlags;
```
