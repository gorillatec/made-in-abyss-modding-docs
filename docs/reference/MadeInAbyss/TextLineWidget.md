# UTextLineWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 74 · C++ access: `public` · callable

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

Header line 77 · C++ access: `public` · callable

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

Header line 80 · C++ access: `public` · callable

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

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FTextLineWidgetDelegate OnNextFadeStart;
```

Connected types: [FTextLineWidgetDelegate](TextLineWidgetDelegateDelegate.md).

### OnTextFadeEnded

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FTextLineWidgetDelegate OnTextFadeEnded;
```

Connected types: [FTextLineWidgetDelegate](TextLineWidgetDelegateDelegate.md).

### RefBasePanel

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UHorizontalBox* RefBasePanel;
```

### RefRubyPanel

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UCanvasPanel* RefRubyPanel;
```

### BaseFontInfo

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSlateFontInfo BaseFontInfo;
```

### RubyFontInfo

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSlateFontInfo RubyFontInfo;
```

### RubyMargin

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RubyMargin;
```

### String

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FString String;
```

### TextColor

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FSlateColor TextColor;
```

### IndividualColor

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<FSlateColor> IndividualColor;
```

### TextWidth

Header line 49 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TextWidth;
```

### FadeSpeed

Header line 52 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FadeSpeed;
```

### Options

Header line 55 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Options;
```

### PadIconWidget

Header line 58 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSubclassOf<UButtonIconWidget> PadIconWidget;
```

Connected types: [UButtonIconWidget](ButtonIconWidget.md).

### PadIconScale

Header line 61 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PadIconScale;
```

### BaseFadeCtr

Header line 65 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FTextFadeControll BaseFadeCtr;
```

Connected types: [FTextFadeControll](TextFadeControll.md).

### RubyFadeCtr

Header line 68 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FTextFadeControll> RubyFadeCtr;
```

Connected types: [FTextFadeControll](TextFadeControll.md).
