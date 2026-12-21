# UCHButton

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines ch button gameplay or editor data and behavior; extends button.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.CHButton">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UCHButton : public UButton
```

## Inheritance and interfaces

- `UButton` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetTouchMethodCH](#fn-settouchmethodch) | callable |
| [SetStyleCH](#fn-setstylech) | callable |
| [SetPressMethodCH](#fn-setpressmethodch) | callable |
| [SetColorAndOpacityCH](#fn-setcolorandopacitych) | callable |
| [SetClickMethodCH](#fn-setclickmethodch) | callable |
| [SetBackgroundColorCH](#fn-setbackgroundcolorch) | callable |
| [IsPressedCH](#fn-ispressedch) | pure |

<a id="fn-settouchmethodch"></a>
### SetTouchMethodCH


<!-- auto-summary:methods:SetTouchMethodCH -->

> **Summary.** Sets or updates touch method ch.

```cpp
UFUNCTION(BlueprintCallable)
void SetTouchMethodCH(TEnumAsByte<EButtonTouchMethod::Type> InTouchMethod);
```

**Target:** a live `UCHButton` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InTouchMethod` | Input | `TEnumAsByte<EButtonTouchMethod::Type>` | [Type](../CascadeExtensionPlugin/ESpaceAxis.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setstylech"></a>
### SetStyleCH


<!-- auto-summary:methods:SetStyleCH -->

> **Summary.** Sets or updates style ch.

```cpp
UFUNCTION(BlueprintCallable)
void SetStyleCH(const FButtonStyle& InStyle);
```

**Target:** a live `UCHButton` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InStyle` | Input | `const FButtonStyle&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setpressmethodch"></a>
### SetPressMethodCH


<!-- auto-summary:methods:SetPressMethodCH -->

> **Summary.** Sets or updates press method ch.

```cpp
UFUNCTION(BlueprintCallable)
void SetPressMethodCH(TEnumAsByte<EButtonPressMethod::Type> InPressMethod);
```

**Target:** a live `UCHButton` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InPressMethod` | Input | `TEnumAsByte<EButtonPressMethod::Type>` | [Type](../CascadeExtensionPlugin/ESpaceAxis.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setcolorandopacitych"></a>
### SetColorAndOpacityCH


<!-- auto-summary:methods:SetColorAndOpacityCH -->

> **Summary.** Sets or updates color and opacity ch.

```cpp
UFUNCTION(BlueprintCallable)
void SetColorAndOpacityCH(FLinearColor InColorAndOpacity);
```

**Target:** a live `UCHButton` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InColorAndOpacity` | Input | `FLinearColor` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setclickmethodch"></a>
### SetClickMethodCH


<!-- auto-summary:methods:SetClickMethodCH -->

> **Summary.** Sets or updates click method ch.

```cpp
UFUNCTION(BlueprintCallable)
void SetClickMethodCH(TEnumAsByte<EButtonClickMethod::Type> InClickMethod);
```

**Target:** a live `UCHButton` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InClickMethod` | Input | `TEnumAsByte<EButtonClickMethod::Type>` | [Type](../CascadeExtensionPlugin/ESpaceAxis.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setbackgroundcolorch"></a>
### SetBackgroundColorCH


<!-- auto-summary:methods:SetBackgroundColorCH -->

> **Summary.** Sets or updates background color ch.

```cpp
UFUNCTION(BlueprintCallable)
void SetBackgroundColorCH(FLinearColor InBackgroundColor);
```

**Target:** a live `UCHButton` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InBackgroundColor` | Input | `FLinearColor` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ispressedch"></a>
### IsPressedCH


<!-- auto-summary:methods:IsPressedCH -->

> **Summary.** Reports whether pressed ch is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsPressedCH() const;
```

**Target:** a live `UCHButton` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
