# UTextLineWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages text line interface elements; extends pause user widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.TextLineWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UTextLineWidget : public UPauseUserWidget
```

## Inheritance and interfaces

- [UPauseUserWidget](PauseUserWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StartFade](#fn-startfade) | callable |
| [SkipFade](#fn-skipfade) | callable |
| [DrawText](#fn-drawtext) | callable |

<a id="fn-startfade"></a>
### StartFade


<!-- auto-summary:methods:StartFade -->

> **Summary.** Starts fade.

```cpp
UFUNCTION(BlueprintCallable)
void StartFade();
```

**Target:** a live `UTextLineWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-skipfade"></a>
### SkipFade


<!-- auto-summary:methods:SkipFade -->

> **Summary.** Handles skip fade.

```cpp
UFUNCTION(BlueprintCallable)
void SkipFade();
```

**Target:** a live `UTextLineWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-drawtext"></a>
### DrawText


<!-- auto-summary:methods:DrawText -->

> **Summary.** Draws text.

```cpp
UFUNCTION(BlueprintCallable)
void DrawText();
```

**Target:** a live `UTextLineWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnNextFadeStart


<!-- auto-summary:fields:OnNextFadeStart -->

> **Summary.** Callback invoked when next fade start occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FTextLineWidgetDelegate OnNextFadeStart;
```

Connected types: [FTextLineWidgetDelegate](TextLineWidgetDelegateDelegate.md).

### OnTextFadeEnded


<!-- auto-summary:fields:OnTextFadeEnded -->

> **Summary.** Callback invoked when text fade ended occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FTextLineWidgetDelegate OnTextFadeEnded;
```

Connected types: [FTextLineWidgetDelegate](TextLineWidgetDelegateDelegate.md).

### RefBasePanel


<!-- auto-summary:fields:RefBasePanel -->

> **Summary.** Reference to the ref base panel object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UHorizontalBox* RefBasePanel;
```

### RefRubyPanel


<!-- auto-summary:fields:RefRubyPanel -->

> **Summary.** Reference to the ref ruby panel object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UCanvasPanel* RefRubyPanel;
```

### BaseFontInfo


<!-- auto-summary:fields:BaseFontInfo -->

> **Summary.** Stored base font information value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSlateFontInfo BaseFontInfo;
```

### RubyFontInfo


<!-- auto-summary:fields:RubyFontInfo -->

> **Summary.** Stored ruby font information value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSlateFontInfo RubyFontInfo;
```

### RubyMargin


<!-- auto-summary:fields:RubyMargin -->

> **Summary.** Numeric value for ruby margin.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RubyMargin;
```

### String


<!-- auto-summary:fields:String -->

> **Summary.** Text used for string.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FString String;
```

### TextColor


<!-- auto-summary:fields:TextColor -->

> **Summary.** Stored text color value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSlateColor TextColor;
```

### IndividualColor


<!-- auto-summary:fields:IndividualColor -->

> **Summary.** Collection of individual color values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<FSlateColor> IndividualColor;
```

### TextWidth


<!-- auto-summary:fields:TextWidth -->

> **Summary.** Spatial limit or size for text width.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TextWidth;
```

### FadeSpeed


<!-- auto-summary:fields:FadeSpeed -->

> **Summary.** Rate or multiplier for fade speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FadeSpeed;
```

### Options


<!-- auto-summary:fields:Options -->

> **Summary.** Numeric value for options.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Options;
```

### PadIconWidget


<!-- auto-summary:fields:PadIconWidget -->

> **Summary.** Stored pad icon widget value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UButtonIconWidget> PadIconWidget;
```

Connected types: [UButtonIconWidget](ButtonIconWidget.md).

### PadIconScale


<!-- auto-summary:fields:PadIconScale -->

> **Summary.** Rate or multiplier for pad icon scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PadIconScale;
```

### BaseFadeCtr


<!-- auto-summary:fields:BaseFadeCtr -->

> **Summary.** Text used for base fade ctr.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FTextFadeControll BaseFadeCtr;
```

Connected types: [FTextFadeControll](TextFadeControll.md).

### RubyFadeCtr


<!-- auto-summary:fields:RubyFadeCtr -->

> **Summary.** Collection of ruby fade ctr values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FTextFadeControll> RubyFadeCtr;
```

Connected types: [FTextFadeControll](TextFadeControll.md).
