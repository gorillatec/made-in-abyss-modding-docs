# UCenteringWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages centering interface elements; extends pause user widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.CenteringWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UCenteringWidget : public UPauseUserWidget
```

## Inheritance and interfaces

- [UPauseUserWidget](PauseUserWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetNumberOfDisplayWidgets](#fn-setnumberofdisplaywidgets) | callable |

<a id="fn-setnumberofdisplaywidgets"></a>
### SetNumberOfDisplayWidgets


<!-- auto-summary:methods:SetNumberOfDisplayWidgets -->

> **Summary.** Sets number of display widgets.

```cpp
UFUNCTION(BlueprintCallable)
bool SetNumberOfDisplayWidgets(const int32 InNumber);
```

**Target:** a live `UCenteringWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InNumber` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### PartsWidgets


<!-- auto-summary:fields:PartsWidgets -->

> **Summary.** Collection of parts widgets values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
TArray<UWidget*> PartsWidgets;
```

### SpacerWidgets


<!-- auto-summary:fields:SpacerWidgets -->

> **Summary.** Collection of spacer widgets values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
TArray<USpacer*> SpacerWidgets;
```

### DisplayNum


<!-- auto-summary:fields:DisplayNum -->

> **Summary.** Number or size of display num.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 DisplayNum;
```

### SpacerSizes


<!-- auto-summary:fields:SpacerSizes -->

> **Summary.** Collection of spacer sizes values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FVector2D> SpacerSizes;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UCenterTextWidget](CenterTextWidget.md) | inherits | parent / interface |
