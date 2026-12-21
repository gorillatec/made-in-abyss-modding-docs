# UMIAWidgetComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds widget behavior to its owning actor; extends widget component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAWidgetComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAWidgetComponent : public UWidgetComponent
```

## Inheritance and interfaces

- `UWidgetComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetRenderOffset](#fn-setrenderoffset) | callable |
| [IsInScreen](#fn-isinscreen) | callable |
| [GetRenderOffset](#fn-getrenderoffset) | pure |

<a id="fn-setrenderoffset"></a>
### SetRenderOffset


<!-- auto-summary:methods:SetRenderOffset -->

> **Summary.** Sets or updates render offset.

```cpp
UFUNCTION(BlueprintCallable)
void SetRenderOffset(FVector2D renderOffset, bool bApplyingDPIScale);
```

**Target:** a live `UMIAWidgetComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `renderOffset` | Input | `FVector2D` | — |
| `bApplyingDPIScale` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isinscreen"></a>
### IsInScreen


<!-- auto-summary:methods:IsInScreen -->

> **Summary.** Checks whether the widget is visible in the current view.

```cpp
UFUNCTION(BlueprintCallable)
bool IsInScreen(float screenSizeOffsetX, float screenSizeOffsetY);
```

**Target:** a live `UMIAWidgetComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `screenSizeOffsetX` | Input | `float` | — |
| `screenSizeOffsetY` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getrenderoffset"></a>
### GetRenderOffset


<!-- auto-summary:methods:GetRenderOffset -->

> **Summary.** Returns render offset data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector2D GetRenderOffset() const;
```

**Target:** a live `UMIAWidgetComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector2D` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAEventPictureActor](MIAEventPictureActor.md) | property | `WidgetComponent` |
| [UMIAFishingPointInterface](MIAFishingPointInterface.md) | returns | [GetFishingHelpOK](MIAFishingPointInterface.md#fn-getfishinghelpok) |
