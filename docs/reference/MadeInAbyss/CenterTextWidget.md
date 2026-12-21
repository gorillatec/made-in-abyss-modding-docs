# UCenterTextWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages center text interface elements; extends centering widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.CenterTextWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UCenterTextWidget : public UCenteringWidget
```

## Inheritance and interfaces

- [UCenteringWidget](CenteringWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [ReflectFont](#fn-reflectfont) | callable |
| [DrawMessage](#fn-drawmessage) | callable |
| [ClearText](#fn-cleartext) | callable |

<a id="fn-reflectfont"></a>
### ReflectFont


<!-- auto-summary:methods:ReflectFont -->

> **Summary.** Handles reflect font.

```cpp
UFUNCTION(BlueprintCallable)
void ReflectFont();
```

**Target:** a live `UCenterTextWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-drawmessage"></a>
### DrawMessage


<!-- auto-summary:methods:DrawMessage -->

> **Summary.** Draws message.

```cpp
UFUNCTION(BlueprintCallable)
void DrawMessage(const FText Message);
```

**Target:** a live `UCenterTextWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Message` | Input | `const FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cleartext"></a>
### ClearText


<!-- auto-summary:methods:ClearText -->

> **Summary.** Iterates PartsWidgets and assigns empty text to matching text blocks.

```cpp
UFUNCTION(BlueprintCallable)
void ClearText();
```

**Target:** a live `UCenterTextWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### FontInfo


<!-- auto-summary:fields:FontInfo -->

> **Summary.** Stored font information value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSlateFontInfo FontInfo;
```

### TextColor


<!-- auto-summary:fields:TextColor -->

> **Summary.** Stored text color value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSlateColor TextColor;
```
