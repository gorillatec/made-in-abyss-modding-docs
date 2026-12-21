# UMIAHUDWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages hud interface elements; extends pause user widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHUDWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAHUDWidget : public UPauseUserWidget
```

## Inheritance and interfaces

- [UPauseUserWidget](PauseUserWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [ShowPlateOmitAnime](#fn-showplateomitanime) | overridable native event; callable |
| [ShowPlate](#fn-showplate) | overridable native event; callable |
| [SetRisingLoad](#fn-setrisingload) | overridable native event; callable |
| [SetDisplayLimit](#fn-setdisplaylimit) | overridable native event; callable |
| [IsShowPlate](#fn-isshowplate) | pure |
| [ForceHideProcess](#fn-forcehideprocess) | overridable native event; callable |
| [AnimeSkipIn](#fn-animeskipin) | overridable native event; callable |
| [AnimeOut](#fn-animeout) | overridable native event; callable |
| [AnimeIn](#fn-animein) | overridable native event; callable |

<a id="fn-showplateomitanime"></a>
### ShowPlateOmitAnime


<!-- auto-summary:methods:ShowPlateOmitAnime -->

> **Summary.** Shows plate omit anime.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void ShowPlateOmitAnime(const bool bDisplay);
```

**Target:** a live `UMIAHUDWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bDisplay` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-showplate"></a>
### ShowPlate


<!-- auto-summary:methods:ShowPlate -->

> **Summary.** Displays the widget plate and updates its content.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void ShowPlate(const bool bDisplay);
```

**Target:** a live `UMIAHUDWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bDisplay` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setrisingload"></a>
### SetRisingLoad


<!-- auto-summary:methods:SetRisingLoad -->

> **Summary.** Sets rising load.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetRisingLoad(const bool bFlag);
```

**Target:** a live `UMIAHUDWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setdisplaylimit"></a>
### SetDisplayLimit


<!-- auto-summary:methods:SetDisplayLimit -->

> **Summary.** Sets display limit.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool SetDisplayLimit(const bool bFlag);
```

**Target:** a live `UMIAHUDWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isshowplate"></a>
### IsShowPlate


<!-- auto-summary:methods:IsShowPlate -->

> **Summary.** Checks whether the HUD plate is currently visible.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsShowPlate() const;
```

**Target:** a live `UMIAHUDWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-forcehideprocess"></a>
### ForceHideProcess


<!-- auto-summary:methods:ForceHideProcess -->

> **Summary.** Always returns false.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool ForceHideProcess();
```

**Target:** a live `UMIAHUDWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-animeskipin"></a>
### AnimeSkipIn


<!-- auto-summary:methods:AnimeSkipIn -->

> **Summary.** Handles anime skip in.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void AnimeSkipIn();
```

**Target:** a live `UMIAHUDWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-animeout"></a>
### AnimeOut


<!-- auto-summary:methods:AnimeOut -->

> **Summary.** Handles anime out.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void AnimeOut(const float DelayTime);
```

**Target:** a live `UMIAHUDWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `DelayTime` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-animein"></a>
### AnimeIn


<!-- auto-summary:methods:AnimeIn -->

> **Summary.** Handles anime in.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void AnimeIn(const float DelayTime);
```

**Target:** a live `UMIAHUDWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `DelayTime` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### InOutRef


<!-- auto-summary:fields:InOutRef -->

> **Summary.** Reference to the in out ref object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UWidgetAnimation* InOutRef;
```

### bIsEndedInOutAnime


<!-- auto-summary:fields:bIsEndedInOutAnime -->

> **Summary.** Indicates whether the object is marked ended in out anime.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsEndedInOutAnime;
```

### bIsPlayOut


<!-- auto-summary:fields:bIsPlayOut -->

> **Summary.** Indicates whether the object is marked play out.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsPlayOut;
```

### bHidedPlate


<!-- auto-summary:fields:bHidedPlate -->

> **Summary.** Boolean flag for hided plate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bHidedPlate;
```

### bDisplayLimit


<!-- auto-summary:fields:bDisplayLimit -->

> **Summary.** Boolean flag for display limit.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDisplayLimit;
```

### bRisingLoad


<!-- auto-summary:fields:bRisingLoad -->

> **Summary.** Boolean flag for rising load.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bRisingLoad;
```
