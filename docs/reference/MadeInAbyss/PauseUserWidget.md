# UPauseUserWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages pause user interface elements; extends user widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.PauseUserWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UPauseUserWidget : public UUserWidget
```

## Inheritance and interfaces

- `UUserWidget` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [WidgetSelectButtonAssignWithMask](#fn-widgetselectbuttonassignwithmask) | callable |
| [WidgetPressedButtonAssign](#fn-widgetpressedbuttonassign) | callable |
| [WidgetPadEnabled](#fn-widgetpadenabled) | overridable native event; callable |
| [SetWidgetStartWithTickEnabled](#fn-setwidgetstartwithtickenabled) | callable |
| [SetWidgetRegisterKeyState](#fn-setwidgetregisterkeystate) | callable |
| [SetWidgetMouseEnabled](#fn-setwidgetmouseenabled) | callable |
| [SetWidgetAnalogEnabled](#fn-setwidgetanalogenabled) | callable |
| [SetTickableWhenPaused](#fn-settickablewhenpaused) | callable |
| [SetRegisterKeyJudgeFlag](#fn-setregisterkeyjudgeflag) | callable |
| [RegisterLongPresseButton](#fn-registerlongpressebutton) | callable |
| [OnRightAnalogPlayerAxisChanged](#fn-onrightanalogplayeraxischanged) | Blueprint implementation event; callable |
| [OnRightAnalogAxisChanged](#fn-onrightanalogaxischanged) | Blueprint implementation event; callable |
| [OnPressedMouseButton](#fn-onpressedmousebutton) | Blueprint implementation event; callable |
| [OnMouseWheelChanged](#fn-onmousewheelchanged) | Blueprint implementation event; callable |
| [OnMousePlayerAxisChanged](#fn-onmouseplayeraxischanged) | Blueprint implementation event; callable |
| [OnMouseAxisChanged](#fn-onmouseaxischanged) | Blueprint implementation event; callable |
| [OnLongPresseProcess](#fn-onlongpresseprocess) | Blueprint implementation event; callable |
| [OnLeftAnalogPlayerAxisChanged](#fn-onleftanalogplayeraxischanged) | Blueprint implementation event; callable |
| [OnLeftAnalogAxisChanged](#fn-onleftanalogaxischanged) | Blueprint implementation event; callable |
| [OnEndedLongPresse](#fn-onendedlongpresse) | Blueprint implementation event; callable |
| [IsRegisterKeyButtonRepeated](#fn-isregisterkeybuttonrepeated) | pure |
| [IsRegisterKeyButtonEnabled](#fn-isregisterkeybuttonenabled) | pure |
| [IsRegisterKey](#fn-isregisterkey) | pure |
| [IsLongPressingButton](#fn-islongpressingbutton) | pure |
| [IsDPadRepeated](#fn-isdpadrepeated) | pure |
| [IsDPadEnabled](#fn-isdpadenabled) | pure |
| [IsButtonRepeated](#fn-isbuttonrepeated) | pure |
| [IsButtonEnabled](#fn-isbuttonenabled) | pure |
| [GetWidgetStartWithTickEnabled](#fn-getwidgetstartwithtickenabled) | pure |
| [GetWidgetPadEnabled](#fn-getwidgetpadenabled) | pure |
| [GetWidgetKeyStateEnabled](#fn-getwidgetkeystateenabled) | pure |
| [GetTickableWhenPaused](#fn-gettickablewhenpaused) | pure |
| [GetKeyStates](#fn-getkeystates) | callable |
| [GetDPadRepeateCount](#fn-getdpadrepeatecount) | pure |
| [GetCurrentAnimFrame](#fn-getcurrentanimframe) | pure |
| [GetButtonRepeateCount](#fn-getbuttonrepeatecount) | pure |

<a id="fn-widgetselectbuttonassignwithmask"></a>
### WidgetSelectButtonAssignWithMask


<!-- auto-summary:methods:WidgetSelectButtonAssignWithMask -->

> **Summary.** Handles widget select button assign with mask.

```cpp
UFUNCTION(BlueprintCallable)
void WidgetSelectButtonAssignWithMask(const FKeyEvent InKeyEvent, const int32 MaskFlag, EButtonAssign& ButtonAssign);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKeyEvent` | Input | `const FKeyEvent` | — |
| `MaskFlag` | Input | `const int32` | — |
| `ButtonAssign` | Output reference | `EButtonAssign&` | [EButtonAssign](EButtonAssign.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-widgetpressedbuttonassign"></a>
### WidgetPressedButtonAssign


<!-- auto-summary:methods:WidgetPressedButtonAssign -->

> **Summary.** Stores the button state assigned to the pause widget.

```cpp
UFUNCTION(BlueprintCallable)
void WidgetPressedButtonAssign(const FKeyEvent InKeyEvent, const int32 MaskFlag, const bool bForced, EButtonAssign& ButtonAssign);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKeyEvent` | Input | `const FKeyEvent` | — |
| `MaskFlag` | Input | `const int32` | — |
| `bForced` | Input | `const bool` | — |
| `ButtonAssign` | Output reference | `EButtonAssign&` | [EButtonAssign](EButtonAssign.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-widgetpadenabled"></a>
### WidgetPadEnabled


<!-- auto-summary:methods:WidgetPadEnabled -->

> **Summary.** Handles widget pad enabled.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void WidgetPadEnabled(const bool bInEnabled);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bInEnabled` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setwidgetstartwithtickenabled"></a>
### SetWidgetStartWithTickEnabled


<!-- auto-summary:methods:SetWidgetStartWithTickEnabled -->

> **Summary.** Sets widget start with tick enabled.

```cpp
UFUNCTION(BlueprintCallable)
void SetWidgetStartWithTickEnabled(bool bInWidgetStartWithTickEnabled);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bInWidgetStartWithTickEnabled` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setwidgetregisterkeystate"></a>
### SetWidgetRegisterKeyState


<!-- auto-summary:methods:SetWidgetRegisterKeyState -->

> **Summary.** Visits every matching judged key.

```cpp
UFUNCTION(BlueprintCallable)
void SetWidgetRegisterKeyState(const FKeyEvent InKeyEvent, const bool IsUp);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKeyEvent` | Input | `const FKeyEvent` | — |
| `IsUp` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setwidgetmouseenabled"></a>
### SetWidgetMouseEnabled


<!-- auto-summary:methods:SetWidgetMouseEnabled -->

> **Summary.** Sets widget mouse enabled.

```cpp
UFUNCTION(BlueprintCallable)
void SetWidgetMouseEnabled(bool bFlag);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setwidgetanalogenabled"></a>
### SetWidgetAnalogEnabled


<!-- auto-summary:methods:SetWidgetAnalogEnabled -->

> **Summary.** Sets widget analog enabled.

```cpp
UFUNCTION(BlueprintCallable)
void SetWidgetAnalogEnabled(const bool bFlag);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-settickablewhenpaused"></a>
### SetTickableWhenPaused


<!-- auto-summary:methods:SetTickableWhenPaused -->

> **Summary.** Sets tickable when paused.

```cpp
UFUNCTION(BlueprintCallable)
void SetTickableWhenPaused(bool bTickableWhenPaused);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bTickableWhenPaused` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setregisterkeyjudgeflag"></a>
### SetRegisterKeyJudgeFlag


<!-- auto-summary:methods:SetRegisterKeyJudgeFlag -->

> **Summary.** Sets register key judge flag.

```cpp
UFUNCTION(BlueprintCallable)
void SetRegisterKeyJudgeFlag(const int32 Index, const bool bFlag);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `bFlag` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-registerlongpressebutton"></a>
### RegisterLongPresseButton


<!-- auto-summary:methods:RegisterLongPresseButton -->

> **Summary.** Stores the duration and button.

```cpp
UFUNCTION(BlueprintCallable)
void RegisterLongPresseButton(const EButtonAssign Assign, const float Time);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EButtonAssign` | [EButtonAssign](EButtonAssign.md) |
| `Time` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onrightanalogplayeraxischanged"></a>
### OnRightAnalogPlayerAxisChanged


<!-- auto-summary:methods:OnRightAnalogPlayerAxisChanged -->

> **Summary.** Handles the right analog player axis changed event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool OnRightAnalogPlayerAxisChanged(const FVector2D Axis, const float InDeltaTime);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Axis` | Input | `const FVector2D` | — |
| `InDeltaTime` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onrightanalogaxischanged"></a>
### OnRightAnalogAxisChanged


<!-- auto-summary:methods:OnRightAnalogAxisChanged -->

> **Summary.** Handles the right analog axis changed event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool OnRightAnalogAxisChanged(const FVector2D Axis, const float InDeltaTime);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Axis` | Input | `const FVector2D` | — |
| `InDeltaTime` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onpressedmousebutton"></a>
### OnPressedMouseButton


<!-- auto-summary:methods:OnPressedMouseButton -->

> **Summary.** Handles the pressed mouse button event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool OnPressedMouseButton(const FKey& InKey);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKey` | Input | `const FKey&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmousewheelchanged"></a>
### OnMouseWheelChanged


<!-- auto-summary:methods:OnMouseWheelChanged -->

> **Summary.** Handles the mouse wheel changed event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool OnMouseWheelChanged(const float Delta, const float InDeltaTime);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Delta` | Input | `const float` | — |
| `InDeltaTime` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmouseplayeraxischanged"></a>
### OnMousePlayerAxisChanged


<!-- auto-summary:methods:OnMousePlayerAxisChanged -->

> **Summary.** Handles the mouse player axis changed event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool OnMousePlayerAxisChanged(const FVector2D Axis, const float InDeltaTime);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Axis` | Input | `const FVector2D` | — |
| `InDeltaTime` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onmouseaxischanged"></a>
### OnMouseAxisChanged


<!-- auto-summary:methods:OnMouseAxisChanged -->

> **Summary.** Handles the mouse axis changed event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool OnMouseAxisChanged(const FVector2D Axis, const float InDeltaTime);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Axis` | Input | `const FVector2D` | — |
| `InDeltaTime` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onlongpresseprocess"></a>
### OnLongPresseProcess


<!-- auto-summary:methods:OnLongPresseProcess -->

> **Summary.** Handles the long presse process event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool OnLongPresseProcess(const float Rate);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Rate` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onleftanalogplayeraxischanged"></a>
### OnLeftAnalogPlayerAxisChanged


<!-- auto-summary:methods:OnLeftAnalogPlayerAxisChanged -->

> **Summary.** Handles the left analog player axis changed event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool OnLeftAnalogPlayerAxisChanged(const FVector2D Axis, const float InDeltaTime);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Axis` | Input | `const FVector2D` | — |
| `InDeltaTime` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onleftanalogaxischanged"></a>
### OnLeftAnalogAxisChanged


<!-- auto-summary:methods:OnLeftAnalogAxisChanged -->

> **Summary.** Handles the left analog axis changed event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool OnLeftAnalogAxisChanged(const FVector2D Axis, const float InDeltaTime);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Axis` | Input | `const FVector2D` | — |
| `InDeltaTime` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onendedlongpresse"></a>
### OnEndedLongPresse


<!-- auto-summary:methods:OnEndedLongPresse -->

> **Summary.** Handles the ended long presse event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool OnEndedLongPresse(const bool bSuccess, const EButtonAssign Assign);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bSuccess` | Input | `const bool` | — |
| `Assign` | Input | `const EButtonAssign` | [EButtonAssign](EButtonAssign.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isregisterkeybuttonrepeated"></a>
### IsRegisterKeyButtonRepeated


<!-- auto-summary:methods:IsRegisterKeyButtonRepeated -->

> **Summary.** Checks only judge-enabled bindings on widgets with input state enabled.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsRegisterKeyButtonRepeated(const EButtonAssign Assign) const;
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EButtonAssign` | [EButtonAssign](EButtonAssign.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isregisterkeybuttonenabled"></a>
### IsRegisterKeyButtonEnabled


<!-- auto-summary:methods:IsRegisterKeyButtonEnabled -->

> **Summary.** Checks only judge-enabled bindings on widgets with input state enabled.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsRegisterKeyButtonEnabled(const EButtonAssign Assign) const;
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EButtonAssign` | [EButtonAssign](EButtonAssign.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isregisterkey"></a>
### IsRegisterKey


<!-- auto-summary:methods:IsRegisterKey -->

> **Summary.** Checks whether the key is registered for this widget.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsRegisterKey(const FKeyEvent InKeyEvent) const;
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKeyEvent` | Input | `const FKeyEvent` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-islongpressingbutton"></a>
### IsLongPressingButton


<!-- auto-summary:methods:IsLongPressingButton -->

> **Summary.** Tests the stored assignment without testing elapsed time.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsLongPressingButton() const;
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isdpadrepeated"></a>
### IsDPadRepeated


<!-- auto-summary:methods:IsDPadRepeated -->

> **Summary.** Checks whether the D-pad key state is repeating.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsDPadRepeated(const EDPadAssign Assign, const bool bForced);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EDPadAssign` | [EDPadAssign](EDPadAssign.md) |
| `bForced` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isdpadenabled"></a>
### IsDPadEnabled


<!-- auto-summary:methods:IsDPadEnabled -->

> **Summary.** Checks whether D-pad input is enabled for this widget.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsDPadEnabled(const EDPadAssign Assign, const bool bForced);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EDPadAssign` | [EDPadAssign](EDPadAssign.md) |
| `bForced` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isbuttonrepeated"></a>
### IsButtonRepeated


<!-- auto-summary:methods:IsButtonRepeated -->

> **Summary.** Decision remapping occurs after the visibility gate.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsButtonRepeated(const EButtonAssign Assign, const bool bForced);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EButtonAssign` | [EButtonAssign](EButtonAssign.md) |
| `bForced` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isbuttonenabled"></a>
### IsButtonEnabled


<!-- auto-summary:methods:IsButtonEnabled -->

> **Summary.** Checks whether the requested controller button is enabled.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsButtonEnabled(const EButtonAssign Assign, const bool bForced);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EButtonAssign` | [EButtonAssign](EButtonAssign.md) |
| `bForced` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getwidgetstartwithtickenabled"></a>
### GetWidgetStartWithTickEnabled


<!-- auto-summary:methods:GetWidgetStartWithTickEnabled -->

> **Summary.** Returns b widget start with tick enabled.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool GetWidgetStartWithTickEnabled() const;
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getwidgetpadenabled"></a>
### GetWidgetPadEnabled


<!-- auto-summary:methods:GetWidgetPadEnabled -->

> **Summary.** Returns the pause widgetâ€™s gamepad-input setting.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool GetWidgetPadEnabled() const;
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getwidgetkeystateenabled"></a>
### GetWidgetKeyStateEnabled


<!-- auto-summary:methods:GetWidgetKeyStateEnabled -->

> **Summary.** Reads the widget input-state bit.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool GetWidgetKeyStateEnabled() const;
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettickablewhenpaused"></a>
### GetTickableWhenPaused


<!-- auto-summary:methods:GetTickableWhenPaused -->

> **Summary.** Returns b tick even when paused.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool GetTickableWhenPaused() const;
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getkeystates"></a>
### GetKeyStates


<!-- auto-summary:methods:GetKeyStates -->

> **Summary.** Concatenates 4 D-pad and 12 button samples, skipping each sentinel.

```cpp
UFUNCTION(BlueprintCallable)
TArray<FWidgetKeyState> GetKeyStates();
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<FWidgetKeyState>` | [FWidgetKeyState](WidgetKeyState.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdpadrepeatecount"></a>
### GetDPadRepeateCount


<!-- auto-summary:methods:GetDPadRepeateCount -->

> **Summary.** Returns d pad repeate count.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetDPadRepeateCount(const EDPadAssign Assign, const bool bForced);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EDPadAssign` | [EDPadAssign](EDPadAssign.md) |
| `bForced` | Input | `const bool` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentanimframe"></a>
### GetCurrentAnimFrame


<!-- auto-summary:methods:GetCurrentAnimFrame -->

> **Summary.** Returns current anim frame.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetCurrentAnimFrame(UUMGSequencePlayer* seqPlayer) const;
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `seqPlayer` | Input | `UUMGSequencePlayer*` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbuttonrepeatecount"></a>
### GetButtonRepeateCount


<!-- auto-summary:methods:GetButtonRepeateCount -->

> **Summary.** Button counters follow four D-pad entries in the SDK preview snapshot.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetButtonRepeateCount(const EButtonAssign Assign, const bool bForced);
```

**Target:** a live `UPauseUserWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Assign` | Input | `const EButtonAssign` | [EButtonAssign](EButtonAssign.md) |
| `bForced` | Input | `const bool` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bWidgetStartWithTickEnabled


<!-- auto-summary:fields:bWidgetStartWithTickEnabled -->

> **Summary.** Boolean flag for widget start with tick enabled.

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bWidgetStartWithTickEnabled;
```

### bTickEvenWhenPaused


<!-- auto-summary:fields:bTickEvenWhenPaused -->

> **Summary.** Boolean flag for tick even when paused.

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bTickEvenWhenPaused;
```

### TickDeltaTime


<!-- auto-summary:fields:TickDeltaTime -->

> **Summary.** Timing value for tick delta time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TickDeltaTime;
```

### bWidgetKeyStateEnabled


<!-- auto-summary:fields:bWidgetKeyStateEnabled -->

> **Summary.** Boolean flag for widget key state enabled.

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bWidgetKeyStateEnabled: 1;
```

### bConvertSpecialButton


<!-- auto-summary:fields:bConvertSpecialButton -->

> **Summary.** Boolean flag for convert special button.

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bConvertSpecialButton;
```

### bWidgetAnalogEnabled


<!-- auto-summary:fields:bWidgetAnalogEnabled -->

> **Summary.** Boolean flag for widget analog enabled.

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bWidgetAnalogEnabled: 1;
```

### IsReturnAnalogChanged


<!-- auto-summary:fields:IsReturnAnalogChanged -->

> **Summary.** Boolean value for is return analog changed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsReturnAnalogChanged;
```

### LeftDeadZone


<!-- auto-summary:fields:LeftDeadZone -->

> **Summary.** Numeric value for left dead zone.

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LeftDeadZone;
```

### RightDeadZone


<!-- auto-summary:fields:RightDeadZone -->

> **Summary.** Numeric value for right dead zone.

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RightDeadZone;
```

### bWidgetMouseEnabled


<!-- auto-summary:fields:bWidgetMouseEnabled -->

> **Summary.** Boolean flag for widget mouse enabled.

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bWidgetMouseEnabled: 1;
```

### IsReturnMouseChanged


<!-- auto-summary:fields:IsReturnMouseChanged -->

> **Summary.** Boolean value for is return mouse changed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsReturnMouseChanged;
```

### bWidgetMouseWheelEnabled


<!-- auto-summary:fields:bWidgetMouseWheelEnabled -->

> **Summary.** Boolean flag for widget mouse wheel enabled.

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bWidgetMouseWheelEnabled: 1;
```

### bInputMouseButtonEnabled


<!-- auto-summary:fields:bInputMouseButtonEnabled -->

> **Summary.** Boolean flag for input mouse button enabled.

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bInputMouseButtonEnabled: 1;
```

### bCallKeyDownByInputMouseButton


<!-- auto-summary:fields:bCallKeyDownByInputMouseButton -->

> **Summary.** Boolean flag for call key down by input mouse button.

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bCallKeyDownByInputMouseButton: 1;
```

### bMouseDownButtonEnabled


<!-- auto-summary:fields:bMouseDownButtonEnabled -->

> **Summary.** Boolean flag for mouse down button enabled.

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bMouseDownButtonEnabled: 1;
```

### RegisterKeyStates


<!-- auto-summary:fields:RegisterKeyStates -->

> **Summary.** Collection of register key states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FWidgetRegisterKey> RegisterKeyStates;
```

Connected types: [FWidgetRegisterKey](WidgetRegisterKey.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UCenteringWidget](CenteringWidget.md) | inherits | parent / interface |
| [UConvertKeyboardWidget](ConvertKeyboardWidget.md) | inherits | parent / interface |
| [UIconBaseWidget](IconBaseWidget.md) | inherits | parent / interface |
| [UMIAAssistListWidget](MIAAssistListWidget.md) | inherits | parent / interface |
| [UMIACaptureCharaWidget](MIACaptureCharaWidget.md) | inherits | parent / interface |
| [UMIACrossHairWidget](MIACrossHairWidget.md) | inherits | parent / interface |
| [UMIAEventPictureWidget](MIAEventPictureWidget.md) | inherits | parent / interface |
| [UMIAEventWidget](MIAEventWidget.md) | inherits | parent / interface |
| [UMIAEventWidget](MIAEventWidget.md) | property | `BacklogWidget` |
| [UMIAHUDWidget](MIAHUDWidget.md) | inherits | parent / interface |
| [UMIASkillIconWidget](MIASkillIconWidget.md) | inherits | parent / interface |
| [UMIASkillLinkWidget](MIASkillLinkWidget.md) | inherits | parent / interface |
| [UMIASkillPanelWidget](MIASkillPanelWidget.md) | inherits | parent / interface |
| [UMIASkillTreeWidget](MIASkillTreeWidget.md) | inherits | parent / interface |
| [UMIATickAnimeWidget](MIATickAnimeWidget.md) | inherits | parent / interface |
| [UMovieWidget](MovieWidget.md) | inherits | parent / interface |
| [UTextLineWidget](TextLineWidget.md) | inherits | parent / interface |
