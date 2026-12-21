# AMIAPlayerController

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 68 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 71 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 74 · C++ access: `public` · callable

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

Header line 77 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 80 · C++ access: `public` · callable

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

Header line 83 · C++ access: `public` · overridable native event; callable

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

Header line 86 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 89 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 92 · C++ access: `public` · callable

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

Header line 95 · C++ access: `public` · callable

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

Header line 98 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 101 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 104 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 107 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 110 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 113 · C++ access: `public` · pure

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

Header line 116 · C++ access: `public` · pure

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

Header line 119 · C++ access: `public` · pure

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

Header line 122 · C++ access: `public` · overridable native event; pure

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

Header line 125 · C++ access: `public` · Blueprint implementation event; pure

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

Header line 128 · C++ access: `public` · Blueprint implementation event; pure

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

Header line 131 · C++ access: `public` · Blueprint implementation event; pure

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

Header line 134 · C++ access: `public` · pure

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

Header line 137 · C++ access: `public` · pure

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

Header line 140 · C++ access: `public` · pure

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

Header line 143 · C++ access: `public` · pure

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

Header line 146 · C++ access: `public` · callable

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

Header line 149 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 152 · C++ access: `public` · pure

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

Header line 155 · C++ access: `public` · pure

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

Header line 158 · C++ access: `public` · pure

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

Header line 161 · C++ access: `public` · pure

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

Header line 164 · C++ access: `public` · Blueprint implementation event; pure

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

Header line 167 · C++ access: `public` · pure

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

Header line 170 · C++ access: `public` · overridable native event; pure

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

Header line 173 · C++ access: `public` · overridable native event; pure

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

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEndedASEventDelegate OnEndedASEvent;
```

Connected types: [FMIAEndedASEventDelegate](MIAEndedASEventDelegateDelegate.md).

### EventPartsWidget

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAEventWidget* EventPartsWidget;
```

Connected types: [UMIAEventWidget](MIAEventWidget.md).

### EventPartsWidgetZOrder

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EventPartsWidgetZOrder;
```

### bCanOpenMenu

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCanOpenMenu;
```

### bCanOpenSystemMenu

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCanOpenSystemMenu;
```

### bMenuOpenBan

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMenuOpenBan;
```

### bOpenedSystemMenu

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bOpenedSystemMenu;
```

### bIsEventPlay

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsEventPlay;
```

### bDisableSkipConfirm

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDisableSkipConfirm;
```

### bHUDControlFlag

Header line 49 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bHUDControlFlag;
```

### bShowedMenu

Header line 52 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowedMenu;
```

### OnPossessedDelegate

Header line 55 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAOnPossessedDelegate OnPossessedDelegate;
```

Connected types: [FMIAOnPossessedDelegate](MIAOnPossessedDelegateDelegate.md).

### OnUnPossessedDelegate

Header line 58 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAOnUnPossessedDelegate OnUnPossessedDelegate;
```

Connected types: [FMIAOnUnPossessedDelegate](MIAOnUnPossessedDelegateDelegate.md).

### BackupHideFlags

Header line 62 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<AActor*, bool> BackupHideFlags;
```
