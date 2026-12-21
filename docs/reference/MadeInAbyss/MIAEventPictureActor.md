# AMIAEventPictureActor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines event picture actor gameplay or editor data and behavior; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAEventPictureActor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAEventPictureActor : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetRenderOffset](#fn-setrenderoffset) | callable |
| [PlayAnime](#fn-playanime) | Blueprint implementation event; callable |
| [Hide](#fn-hide) | Blueprint implementation event; callable |
| [GetRenderOffset](#fn-getrenderoffset) | pure |
| [AnimeInOut](#fn-animeinout) | Blueprint implementation event; callable |

<a id="fn-setrenderoffset"></a>
### SetRenderOffset


<!-- auto-summary:methods:SetRenderOffset -->

> **Summary.** Sets or updates render offset.

```cpp
UFUNCTION(BlueprintCallable)
bool SetRenderOffset(const FVector2D renderOffset, const bool bApplyingDPIScale);
```

**Target:** a live `AMIAEventPictureActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `renderOffset` | Input | `const FVector2D` | — |
| `bApplyingDPIScale` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playanime"></a>
### PlayAnime


<!-- auto-summary:methods:PlayAnime -->

> **Summary.** Starts anime playback or behavior.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool PlayAnime(const int32 AnimeId, const bool bSkip);
```

**Target:** a live `AMIAEventPictureActor` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `AnimeId` | Input | `const int32` | — |
| `bSkip` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hide"></a>
### Hide


<!-- auto-summary:methods:Hide -->

> **Summary.** Hides from view.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool Hide(const bool bFlag);
```

**Target:** a live `AMIAEventPictureActor` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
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

**Target:** a live `AMIAEventPictureActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector2D` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-animeinout"></a>
### AnimeInOut


<!-- auto-summary:methods:AnimeInOut -->

> **Summary.** Performs anime in out using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool AnimeInOut(const bool bFlag, const bool bSkip);
```

**Target:** a live `AMIAEventPictureActor` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| `bSkip` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### WidgetComponent


<!-- auto-summary:fields:WidgetComponent -->

> **Summary.** Reference to the widget component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAWidgetComponent* WidgetComponent;
```

Connected types: [UMIAWidgetComponent](MIAWidgetComponent.md).

### PictureWidget


<!-- auto-summary:fields:PictureWidget -->

> **Summary.** Reference to the picture widget object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAEventPictureWidget* PictureWidget;
```

Connected types: [UMIAEventPictureWidget](MIAEventPictureWidget.md).

### ID


<!-- auto-summary:fields:ID -->

> **Summary.** Identifier for the associated record.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ID;
```

### PlaySpeed


<!-- auto-summary:fields:PlaySpeed -->

> **Summary.** Rate or multiplier for play speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float PlaySpeed;
```

### Space


<!-- auto-summary:fields:Space -->

> **Summary.** Category or mode used for space.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWidgetSpace Space;
```

### bIsLoading


<!-- auto-summary:fields:bIsLoading -->

> **Summary.** Indicates whether the object is marked loading.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsLoading;
```

### bIsBusy


<!-- auto-summary:fields:bIsBusy -->

> **Summary.** Indicates whether the object is marked busy.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsBusy;
```
