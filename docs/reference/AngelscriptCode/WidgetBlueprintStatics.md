# UWidgetBlueprintStatics

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · AngelscriptCode** · Source header

<!-- auto-summary:class -->

> **Summary.** Factory for creating widgets with a world context and optional owner.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FAngelscriptCode.WidgetBlueprintStatics">Open this type in the interactive class reference</a>

```cpp
class UWidgetBlueprintStatics : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [CreateWidget](#fn-createwidget) | callable; static; world context |

<a id="fn-createwidget"></a>
### CreateWidget


<!-- auto-summary:methods:CreateWidget -->

> **Summary.** Creates a widget for a world context and optional owning player.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static UUserWidget* CreateWidget(UObject* WorldContextObject, TSubclassOf<UUserWidget> WidgetType, APlayerController* OwningPlayer);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `UObject*` | — |
| `WidgetType` | Input | `TSubclassOf<UUserWidget>` | — |
| `OwningPlayer` | Input | `APlayerController*` | — |
| Return value | Output | `UUserWidget*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
