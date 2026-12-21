# UMIAEventWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages event interface elements; extends pause user widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAEventWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAEventWidget : public UPauseUserWidget
```

## Inheritance and interfaces

- [UPauseUserWidget](PauseUserWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [YesNoWindow](#fn-yesnowindow) | Blueprint implementation event; callable |
| [SkipMessageFade](#fn-skipmessagefade) | Blueprint implementation event; callable |
| [ShowPushIcon](#fn-showpushicon) | Blueprint implementation event; callable |
| [SetWidgetPause](#fn-setwidgetpause) | Blueprint implementation event; callable |
| [SetShopAction](#fn-setshopaction) | Blueprint implementation event; callable |
| [SetSelectFocus](#fn-setselectfocus) | Blueprint implementation event; callable |
| [SetKeyIcon](#fn-setkeyicon) | Blueprint implementation event; callable |
| [SetCUHChoice](#fn-setcuhchoice) | Blueprint implementation event; callable |
| [SetBacklog](#fn-setbacklog) | callable |
| [SelectPresentId](#fn-selectpresentid) | Blueprint implementation event; pure |
| [SelectPresent](#fn-selectpresent) | Blueprint implementation event; callable |
| [QuestWindow](#fn-questwindow) | Blueprint implementation event; callable |
| [OpenSelect](#fn-openselect) | Blueprint implementation event; callable |
| [OpenMessage](#fn-openmessage) | Blueprint implementation event; callable |
| [LineMessage](#fn-linemessage) | Blueprint implementation event; callable |
| [IsShopBought](#fn-isshopbought) | pure |
| [IsSelectBusy](#fn-isselectbusy) | Blueprint implementation event; callable |
| [IsScreenBusy](#fn-isscreenbusy) | Blueprint implementation event; pure |
| [IsMessageBusy](#fn-ismessagebusy) | Blueprint implementation event; callable |
| [IsHelpBusy](#fn-ishelpbusy) | pure |
| [IsBeltBusy](#fn-isbeltbusy) | pure |
| [InitShop](#fn-initshop) | Blueprint implementation event; callable |
| [InitCaveUnionHeadquarters](#fn-initcaveunionheadquarters) | Blueprint implementation event; callable |
| [HideMessageWindow](#fn-hidemessagewindow) | Blueprint implementation event; callable |
| [GetYesNoResult](#fn-getyesnoresult) | Blueprint implementation event; pure |
| [GetKeyIcon](#fn-getkeyicon) | pure |
| [GetBacklogNum](#fn-getbacklognum) | pure |
| [EventHelpOut](#fn-eventhelpout) | Blueprint implementation event; callable |
| [EventHelpIn](#fn-eventhelpin) | Blueprint implementation event; callable |
| [EventBeltOut](#fn-eventbeltout) | Blueprint implementation event; callable |
| [EventBeltIn](#fn-eventbeltin) | Blueprint implementation event; callable |
| [EndShop](#fn-endshop) | Blueprint implementation event; callable |
| [EndedFacilityInit](#fn-endedfacilityinit) | Blueprint implementation event; callable |
| [EndCaveUnionHeadquarters](#fn-endcaveunionheadquarters) | Blueprint implementation event; callable |
| [DecidedShopTrade](#fn-decidedshoptrade) | Blueprint implementation event; callable |
| [DecidedOrderQuest](#fn-decidedorderquest) | Blueprint implementation event; callable |
| [CloseSelect](#fn-closeselect) | Blueprint implementation event; callable |
| [CloseMessage](#fn-closemessage) | Blueprint implementation event; callable |
| [ClosedShopWidget](#fn-closedshopwidget) | Blueprint implementation event; callable |
| [ClosedMakingWidget](#fn-closedmakingwidget) | Blueprint implementation event; callable |
| [ClosedCUHWidget](#fn-closedcuhwidget) | Blueprint implementation event; callable |
| [ClearMessage](#fn-clearmessage) | Blueprint implementation event; callable |
| [ClearBacklog](#fn-clearbacklog) | callable |
| [CharacterMaking](#fn-charactermaking) | Blueprint implementation event; callable |
| [CanSetPushIcon](#fn-cansetpushicon) | pure |
| [CallBacklog](#fn-callbacklog) | Blueprint implementation event; callable |
| [AnimeSelectDecide](#fn-animeselectdecide) | Blueprint implementation event; callable |

<a id="fn-yesnowindow"></a>
### YesNoWindow


<!-- auto-summary:methods:YesNoWindow -->

> **Summary.** Performs yes no window using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void YesNoWindow(const FText& InMessage, const bool bCancel, const bool bShowBG, const EYesNoWinCursor InCursor);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InMessage` | Input | `const FText&` | — |
| `bCancel` | Input | `const bool` | — |
| `bShowBG` | Input | `const bool` | — |
| `InCursor` | Input | `const EYesNoWinCursor` | [EYesNoWinCursor](EYesNoWinCursor.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-skipmessagefade"></a>
### SkipMessageFade


<!-- auto-summary:methods:SkipMessageFade -->

> **Summary.** Performs skip message fade using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void SkipMessageFade();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-showpushicon"></a>
### ShowPushIcon


<!-- auto-summary:methods:ShowPushIcon -->

> **Summary.** Shows push icon in the current view.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool ShowPushIcon(const bool bFlag);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setwidgetpause"></a>
### SetWidgetPause


<!-- auto-summary:methods:SetWidgetPause -->

> **Summary.** Sets or updates widget pause.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool SetWidgetPause(const bool bFlag);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setshopaction"></a>
### SetShopAction


<!-- auto-summary:methods:SetShopAction -->

> **Summary.** Sets or updates shop action.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void SetShopAction(const EShopActionKind Action);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Action` | Input | `const EShopActionKind` | [EShopActionKind](EShopActionKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setselectfocus"></a>
### SetSelectFocus


<!-- auto-summary:methods:SetSelectFocus -->

> **Summary.** Sets or updates select focus.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void SetSelectFocus(const int32 Index);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setkeyicon"></a>
### SetKeyIcon


<!-- auto-summary:methods:SetKeyIcon -->

> **Summary.** Sets or updates key icon.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool SetKeyIcon(const EKeyIconKind Kind);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EKeyIconKind` | [EKeyIconKind](EKeyIconKind.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setcuhchoice"></a>
### SetCUHChoice


<!-- auto-summary:methods:SetCUHChoice -->

> **Summary.** Sets or updates cuh choice.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void SetCUHChoice(const ECUHChoiceType Type);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Type` | Input | `const ECUHChoiceType` | [ECUHChoiceType](ECUHChoiceType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setbacklog"></a>
### SetBacklog


<!-- auto-summary:methods:SetBacklog -->

> **Summary.** Only releases the two by-value FText arguments.

```cpp
UFUNCTION(BlueprintCallable)
void SetBacklog(const int32 VoiceId, const FText Name, const FText Message);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `VoiceId` | Input | `const int32` | — |
| `Name` | Input | `const FText` | — |
| `Message` | Input | `const FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-selectpresentid"></a>
### SelectPresentId


<!-- auto-summary:methods:SelectPresentId -->

> **Summary.** Selects present identifier from available choices.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
int32 SelectPresentId();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-selectpresent"></a>
### SelectPresent


<!-- auto-summary:methods:SelectPresent -->

> **Summary.** Selects present from available choices.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void SelectPresent(const bool bIsAbyss, const EItemKind itemKind, const bool bSubtraction, const int32 InWork, const bool bCancel);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bIsAbyss` | Input | `const bool` | — |
| `itemKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| `bSubtraction` | Input | `const bool` | — |
| `InWork` | Input | `const int32` | — |
| `bCancel` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-questwindow"></a>
### QuestWindow


<!-- auto-summary:methods:QuestWindow -->

> **Summary.** Performs quest window using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void QuestWindow(const int32 ID, const bool bLiquidate, const bool bAbyss, const bool bSubtraction, const bool bAutoProgress);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `bLiquidate` | Input | `const bool` | — |
| `bAbyss` | Input | `const bool` | — |
| `bSubtraction` | Input | `const bool` | — |
| `bAutoProgress` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-openselect"></a>
### OpenSelect


<!-- auto-summary:methods:OpenSelect -->

> **Summary.** Performs open select using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OpenSelect(const TArray<FText>& InTexts, const int32 Index);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InTexts` | Input | `const TArray<FText>&` | — |
| `Index` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-openmessage"></a>
### OpenMessage


<!-- auto-summary:methods:OpenMessage -->

> **Summary.** Performs open message using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OpenMessage(const FText& InName, const FText& InMessage, const int32 InOption);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InName` | Input | `const FText&` | — |
| `InMessage` | Input | `const FText&` | — |
| `InOption` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-linemessage"></a>
### LineMessage


<!-- auto-summary:methods:LineMessage -->

> **Summary.** Performs line message using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void LineMessage(const FText& InMessage);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InMessage` | Input | `const FText&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isshopbought"></a>
### IsShopBought


<!-- auto-summary:methods:IsShopBought -->

> **Summary.** Reports whether shop bought is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsShopBought() const;
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isselectbusy"></a>
### IsSelectBusy


<!-- auto-summary:methods:IsSelectBusy -->

> **Summary.** Reports whether select busy is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool IsSelectBusy();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isscreenbusy"></a>
### IsScreenBusy


<!-- auto-summary:methods:IsScreenBusy -->

> **Summary.** Reports whether screen busy is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
bool IsScreenBusy();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ismessagebusy"></a>
### IsMessageBusy


<!-- auto-summary:methods:IsMessageBusy -->

> **Summary.** Reports whether message busy is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool IsMessageBusy();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ishelpbusy"></a>
### IsHelpBusy


<!-- auto-summary:methods:IsHelpBusy -->

> **Summary.** Reports whether help busy is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsHelpBusy() const;
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isbeltbusy"></a>
### IsBeltBusy


<!-- auto-summary:methods:IsBeltBusy -->

> **Summary.** Reports whether belt busy is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsBeltBusy() const;
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initshop"></a>
### InitShop


<!-- auto-summary:methods:InitShop -->

> **Summary.** Initializes shop data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void InitShop(const EShopKind Kind);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EShopKind` | [EShopKind](EShopKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initcaveunionheadquarters"></a>
### InitCaveUnionHeadquarters


<!-- auto-summary:methods:InitCaveUnionHeadquarters -->

> **Summary.** Initializes cave union headquarters data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void InitCaveUnionHeadquarters();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hidemessagewindow"></a>
### HideMessageWindow


<!-- auto-summary:methods:HideMessageWindow -->

> **Summary.** Hides message window from view.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void HideMessageWindow();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getyesnoresult"></a>
### GetYesNoResult


<!-- auto-summary:methods:GetYesNoResult -->

> **Summary.** Returns yes no result data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
bool GetYesNoResult();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getkeyicon"></a>
### GetKeyIcon


<!-- auto-summary:methods:GetKeyIcon -->

> **Summary.** Returns key icon data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
EKeyIconKind GetKeyIcon() const;
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `EKeyIconKind` | [EKeyIconKind](EKeyIconKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbacklognum"></a>
### GetBacklogNum


<!-- auto-summary:methods:GetBacklogNum -->

> **Summary.** Returns backlog num data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetBacklogNum() const;
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-eventhelpout"></a>
### EventHelpOut


<!-- auto-summary:methods:EventHelpOut -->

> **Summary.** Handles the help out event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool EventHelpOut();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-eventhelpin"></a>
### EventHelpIn


<!-- auto-summary:methods:EventHelpIn -->

> **Summary.** Handles the help in event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool EventHelpIn();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-eventbeltout"></a>
### EventBeltOut


<!-- auto-summary:methods:EventBeltOut -->

> **Summary.** Handles the belt out event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool EventBeltOut();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-eventbeltin"></a>
### EventBeltIn


<!-- auto-summary:methods:EventBeltIn -->

> **Summary.** Handles the belt in event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool EventBeltIn();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-endshop"></a>
### EndShop


<!-- auto-summary:methods:EndShop -->

> **Summary.** Performs end shop using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void EndShop();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-endedfacilityinit"></a>
### EndedFacilityInit


<!-- auto-summary:methods:EndedFacilityInit -->

> **Summary.** Performs ended facility init using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool EndedFacilityInit();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-endcaveunionheadquarters"></a>
### EndCaveUnionHeadquarters


<!-- auto-summary:methods:EndCaveUnionHeadquarters -->

> **Summary.** Performs end cave union headquarters using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void EndCaveUnionHeadquarters();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-decidedshoptrade"></a>
### DecidedShopTrade


<!-- auto-summary:methods:DecidedShopTrade -->

> **Summary.** Performs decided shop trade using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void DecidedShopTrade(const EShopActionKind InAction, const int32 ItemId);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAction` | Input | `const EShopActionKind` | [EShopActionKind](EShopActionKind.md) |
| `ItemId` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-decidedorderquest"></a>
### DecidedOrderQuest


<!-- auto-summary:methods:DecidedOrderQuest -->

> **Summary.** Performs decided order quest using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void DecidedOrderQuest(const bool IsOrder);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsOrder` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-closeselect"></a>
### CloseSelect


<!-- auto-summary:methods:CloseSelect -->

> **Summary.** Performs close select using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void CloseSelect();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-closemessage"></a>
### CloseMessage


<!-- auto-summary:methods:CloseMessage -->

> **Summary.** Performs close message using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void CloseMessage();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-closedshopwidget"></a>
### ClosedShopWidget


<!-- auto-summary:methods:ClosedShopWidget -->

> **Summary.** Performs closed shop widget using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ClosedShopWidget();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-closedmakingwidget"></a>
### ClosedMakingWidget


<!-- auto-summary:methods:ClosedMakingWidget -->

> **Summary.** Performs closed making widget using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ClosedMakingWidget(const bool bCancel);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bCancel` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-closedcuhwidget"></a>
### ClosedCUHWidget


<!-- auto-summary:methods:ClosedCUHWidget -->

> **Summary.** Performs closed cuh widget using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ClosedCUHWidget();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-clearmessage"></a>
### ClearMessage


<!-- auto-summary:methods:ClearMessage -->

> **Summary.** Clears message data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void ClearMessage(const bool bIsName);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bIsName` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-clearbacklog"></a>
### ClearBacklog


<!-- auto-summary:methods:ClearBacklog -->

> **Summary.** Clears backlog data or state.

```cpp
UFUNCTION(BlueprintCallable)
void ClearBacklog();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-charactermaking"></a>
### CharacterMaking


<!-- auto-summary:methods:CharacterMaking -->

> **Summary.** Performs character making using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void CharacterMaking();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cansetpushicon"></a>
### CanSetPushIcon


<!-- auto-summary:methods:CanSetPushIcon -->

> **Summary.** Checks whether set push icon is allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanSetPushIcon() const;
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-callbacklog"></a>
### CallBacklog


<!-- auto-summary:methods:CallBacklog -->

> **Summary.** Performs call backlog using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void CallBacklog();
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-animeselectdecide"></a>
### AnimeSelectDecide


<!-- auto-summary:methods:AnimeSelectDecide -->

> **Summary.** Performs anime select decide using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void AnimeSelectDecide(const int32 Index);
```

**Target:** a live `UMIAEventWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnCheckClosedMenu


<!-- auto-summary:fields:OnCheckClosedMenu -->

> **Summary.** Callback invoked when check closed menu occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintCallable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACheckClosedMenuDelegate OnCheckClosedMenu;
```

Connected types: [FMIACheckClosedMenuDelegate](MIACheckClosedMenuDelegateDelegate.md).

### BacklogWidget


<!-- auto-summary:fields:BacklogWidget -->

> **Summary.** Stored backlog widget value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UPauseUserWidget> BacklogWidget;
```

Connected types: [UPauseUserWidget](PauseUserWidget.md).

### HelpMode


<!-- auto-summary:fields:HelpMode -->

> **Summary.** Category or mode used for help mode.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMsgWinMode HelpMode;
```

Connected types: [EMsgWinMode](EMsgWinMode.md).

### bIsHelpBusy


<!-- auto-summary:fields:bIsHelpBusy -->

> **Summary.** Indicates whether the object is marked help busy.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsHelpBusy;
```

### bPlayHelpOut


<!-- auto-summary:fields:bPlayHelpOut -->

> **Summary.** Boolean flag for play help out.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPlayHelpOut;
```

### BeltMode


<!-- auto-summary:fields:BeltMode -->

> **Summary.** Category or mode used for belt mode.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMsgWinMode BeltMode;
```

Connected types: [EMsgWinMode](EMsgWinMode.md).

### bIsBeltBusy


<!-- auto-summary:fields:bIsBeltBusy -->

> **Summary.** Indicates whether the object is marked belt busy.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsBeltBusy;
```

### bPlayBeltOut


<!-- auto-summary:fields:bPlayBeltOut -->

> **Summary.** Boolean flag for play belt out.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPlayBeltOut;
```

### KeyIcon


<!-- auto-summary:fields:KeyIcon -->

> **Summary.** Category or mode used for key icon.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EKeyIconKind KeyIcon;
```

Connected types: [EKeyIconKind](EKeyIconKind.md).

### CallKind


<!-- auto-summary:fields:CallKind -->

> **Summary.** Category or mode used for call kind.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EShopKind CallKind;
```

Connected types: [EShopKind](EShopKind.md).

### CallAction


<!-- auto-summary:fields:CallAction -->

> **Summary.** Category or mode used for call action.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EShopActionKind CallAction;
```

Connected types: [EShopActionKind](EShopActionKind.md).

### bIsBought


<!-- auto-summary:fields:bIsBought -->

> **Summary.** Indicates whether the object is marked bought.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsBought;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerController](MIAPlayerController.md) | property | `EventPartsWidget` |
