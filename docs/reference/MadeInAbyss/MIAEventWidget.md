# UMIAEventWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 57 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 60 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 63 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 66 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 69 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 72 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 75 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 78 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 81 · C++ access: `public` · callable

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

Header line 84 · C++ access: `public` · Blueprint implementation event; pure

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

Header line 87 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 90 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 93 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 96 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 99 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 102 · C++ access: `public` · pure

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

Header line 105 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 108 · C++ access: `public` · Blueprint implementation event; pure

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

Header line 111 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 114 · C++ access: `public` · pure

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

Header line 117 · C++ access: `public` · pure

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

Header line 120 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 123 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 126 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 129 · C++ access: `public` · Blueprint implementation event; pure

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

Header line 132 · C++ access: `public` · pure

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

Header line 135 · C++ access: `public` · pure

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

Header line 138 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 141 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 144 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 147 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 150 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 153 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 156 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 159 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 162 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 165 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 168 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 171 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 174 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 177 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 180 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 183 · C++ access: `public` · callable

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

Header line 186 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 189 · C++ access: `public` · pure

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

Header line 192 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 195 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintCallable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACheckClosedMenuDelegate OnCheckClosedMenu;
```

Connected types: [FMIACheckClosedMenuDelegate](MIACheckClosedMenuDelegateDelegate.md).

### BacklogWidget

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UPauseUserWidget> BacklogWidget;
```

Connected types: [UPauseUserWidget](PauseUserWidget.md).

### HelpMode

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMsgWinMode HelpMode;
```

Connected types: [EMsgWinMode](EMsgWinMode.md).

### bIsHelpBusy

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsHelpBusy;
```

### bPlayHelpOut

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPlayHelpOut;
```

### BeltMode

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMsgWinMode BeltMode;
```

Connected types: [EMsgWinMode](EMsgWinMode.md).

### bIsBeltBusy

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsBeltBusy;
```

### bPlayBeltOut

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPlayBeltOut;
```

### KeyIcon

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EKeyIconKind KeyIcon;
```

Connected types: [EKeyIconKind](EKeyIconKind.md).

### CallKind

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EShopKind CallKind;
```

Connected types: [EShopKind](EShopKind.md).

### CallAction

Header line 49 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EShopActionKind CallAction;
```

Connected types: [EShopActionKind](EShopActionKind.md).

### bIsBought

Header line 52 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsBought;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerController](MIAPlayerController.md) | property | `EventPartsWidget` |
