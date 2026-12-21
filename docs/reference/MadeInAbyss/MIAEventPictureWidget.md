# UMIAEventPictureWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages event picture interface elements; extends pause user widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAEventPictureWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAEventPictureWidget : public UPauseUserWidget
```

## Inheritance and interfaces

- [UPauseUserWidget](PauseUserWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [PlayAnime](#fn-playanime) | Blueprint implementation event; callable |
| [LoadImage](#fn-loadimage) | Blueprint implementation event; callable |
| [HideImage](#fn-hideimage) | Blueprint implementation event; callable |
| [FixedShowImage](#fn-fixedshowimage) | Blueprint implementation event; callable |
| [AnimeInOut](#fn-animeinout) | Blueprint implementation event; callable |

<a id="fn-playanime"></a>
### PlayAnime


<!-- auto-summary:methods:PlayAnime -->

> **Summary.** Starts anime playback or behavior.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool PlayAnime(const int32 AnimeId, const float PlaySpeed);
```

**Target:** a live `UMIAEventPictureWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AnimeId` | Input | `const int32` | — |
| `PlaySpeed` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-loadimage"></a>
### LoadImage


<!-- auto-summary:methods:LoadImage -->

> **Summary.** Performs load image using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void LoadImage(const int32 ID);
```

**Target:** a live `UMIAEventPictureWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hideimage"></a>
### HideImage


<!-- auto-summary:methods:HideImage -->

> **Summary.** Hides image from view.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool HideImage(const bool bFlag);
```

**Target:** a live `UMIAEventPictureWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-fixedshowimage"></a>
### FixedShowImage


<!-- auto-summary:methods:FixedShowImage -->

> **Summary.** Performs fixed show image using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool FixedShowImage();
```

**Target:** a live `UMIAEventPictureWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-animeinout"></a>
### AnimeInOut


<!-- auto-summary:methods:AnimeInOut -->

> **Summary.** Performs anime in out using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool AnimeInOut(const bool bFlag, const float PlaySpeed);
```

**Target:** a live `UMIAEventPictureWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| `PlaySpeed` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnLoadedPicture


<!-- auto-summary:fields:OnLoadedPicture -->

> **Summary.** Callback invoked when loaded picture occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintCallable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FEventPictureWidgetDelegate OnLoadedPicture;
```

Connected types: [FEventPictureWidgetDelegate](EventPictureWidgetDelegateDelegate.md).

### OnEndedAnimation


<!-- auto-summary:fields:OnEndedAnimation -->

> **Summary.** Callback invoked when ended animation occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintCallable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FEventPictureWidgetDelegate OnEndedAnimation;
```

Connected types: [FEventPictureWidgetDelegate](EventPictureWidgetDelegateDelegate.md).

### PictureId


<!-- auto-summary:fields:PictureId -->

> **Summary.** Identifier for picture.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PictureId;
```

### bIsHided


<!-- auto-summary:fields:bIsHided -->

> **Summary.** Indicates whether the object is marked hided.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsHided;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAEventPictureActor](MIAEventPictureActor.md) | property | `PictureWidget` |
