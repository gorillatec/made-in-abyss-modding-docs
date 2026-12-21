# UPauseUserWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 69 · C++ access: `public` · callable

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

Header line 72 · C++ access: `public` · callable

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

Header line 75 · C++ access: `public` · overridable native event; callable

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

Header line 78 · C++ access: `public` · callable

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

Header line 81 · C++ access: `public` · callable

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

Header line 84 · C++ access: `public` · callable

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

Header line 87 · C++ access: `public` · callable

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

Header line 90 · C++ access: `public` · callable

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

Header line 93 · C++ access: `public` · callable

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

Header line 96 · C++ access: `public` · callable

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

Header line 99 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 102 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 105 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 108 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 111 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 114 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 117 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 120 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 123 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 126 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 129 · C++ access: `public` · pure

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

Header line 132 · C++ access: `public` · pure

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

Header line 135 · C++ access: `public` · pure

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

Header line 138 · C++ access: `public` · pure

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

Header line 141 · C++ access: `public` · pure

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

Header line 144 · C++ access: `public` · pure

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

Header line 147 · C++ access: `public` · pure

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

Header line 150 · C++ access: `public` · pure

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

Header line 153 · C++ access: `public` · pure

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

Header line 156 · C++ access: `public` · pure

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

Header line 159 · C++ access: `public` · pure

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

Header line 162 · C++ access: `public` · pure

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

Header line 165 · C++ access: `public` · callable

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

Header line 168 · C++ access: `public` · pure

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

Header line 171 · C++ access: `public` · pure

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

Header line 174 · C++ access: `public` · pure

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

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bWidgetStartWithTickEnabled;
```

### bTickEvenWhenPaused

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bTickEvenWhenPaused;
```

### TickDeltaTime

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TickDeltaTime;
```

### bWidgetKeyStateEnabled

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bWidgetKeyStateEnabled: 1;
```

### bConvertSpecialButton

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bConvertSpecialButton;
```

### bWidgetAnalogEnabled

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bWidgetAnalogEnabled: 1;
```

### IsReturnAnalogChanged

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsReturnAnalogChanged;
```

### LeftDeadZone

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LeftDeadZone;
```

### RightDeadZone

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RightDeadZone;
```

### bWidgetMouseEnabled

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bWidgetMouseEnabled: 1;
```

### IsReturnMouseChanged

Header line 49 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool IsReturnMouseChanged;
```

### bWidgetMouseWheelEnabled

Header line 52 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bWidgetMouseWheelEnabled: 1;
```

### bInputMouseButtonEnabled

Header line 55 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bInputMouseButtonEnabled: 1;
```

### bCallKeyDownByInputMouseButton

Header line 58 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bCallKeyDownByInputMouseButton: 1;
```

### bMouseDownButtonEnabled

Header line 61 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 bMouseDownButtonEnabled: 1;
```

### RegisterKeyStates

Header line 64 · C++ `public` · read/write in Blueprint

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
