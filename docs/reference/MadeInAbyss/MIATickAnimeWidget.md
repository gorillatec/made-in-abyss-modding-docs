# UMIATickAnimeWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages tick anime interface elements; extends pause user widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIATickAnimeWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIATickAnimeWidget : public UPauseUserWidget
```

## Inheritance and interfaces

- [UPauseUserWidget](PauseUserWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetTickAnimation](#fn-settickanimation) | callable |
| [SetAnimeWidget](#fn-setanimewidget) | Blueprint implementation event; callable |
| [SetAnimationTime](#fn-setanimationtime) | callable |
| [ResetTickAnimation](#fn-resettickanimation) | callable |
| [EndTickAnimation](#fn-endtickanimation) | overridable native event; callable |
| [CalcCurrentValue](#fn-calccurrentvalue) | pure |

<a id="fn-settickanimation"></a>
### SetTickAnimation


<!-- auto-summary:methods:SetTickAnimation -->

> **Summary.** Sets tick animation.

```cpp
UFUNCTION(BlueprintCallable)
void SetTickAnimation(const float InCurrent, const float InTarget);
```

**Target:** a live `UMIATickAnimeWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InCurrent` | Input | `const float` | — |
| `InTarget` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setanimewidget"></a>
### SetAnimeWidget


<!-- auto-summary:methods:SetAnimeWidget -->

> **Summary.** Sets or updates anime widget.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool SetAnimeWidget(const float Value, const bool bEnded);
```

**Target:** a live `UMIATickAnimeWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `const float` | — |
| `bEnded` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setanimationtime"></a>
### SetAnimationTime


<!-- auto-summary:methods:SetAnimationTime -->

> **Summary.** Sets animation time.

```cpp
UFUNCTION(BlueprintCallable)
void SetAnimationTime(const float InTime);
```

**Target:** a live `UMIATickAnimeWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InTime` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-resettickanimation"></a>
### ResetTickAnimation


<!-- auto-summary:methods:ResetTickAnimation -->

> **Summary.** Resets tick animation.

```cpp
UFUNCTION(BlueprintCallable)
void ResetTickAnimation();
```

**Target:** a live `UMIATickAnimeWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-endtickanimation"></a>
### EndTickAnimation


<!-- auto-summary:methods:EndTickAnimation -->

> **Summary.** Handles end tick animation.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool EndTickAnimation();
```

**Target:** a live `UMIATickAnimeWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-calccurrentvalue"></a>
### CalcCurrentValue


<!-- auto-summary:methods:CalcCurrentValue -->

> **Summary.** Calculates current value.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float CalcCurrentValue() const;
```

**Target:** a live `UMIATickAnimeWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnEndedTickAnime


<!-- auto-summary:fields:OnEndedTickAnime -->

> **Summary.** Callback invoked when ended tick anime occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FEndedTickAnimeDelegate OnEndedTickAnime;
```

Connected types: [FEndedTickAnimeDelegate](EndedTickAnimeDelegateDelegate.md).

### CurrentValue


<!-- auto-summary:fields:CurrentValue -->

> **Summary.** Numeric value for current value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CurrentValue;
```

### TargetValue


<!-- auto-summary:fields:TargetValue -->

> **Summary.** Numeric value for target value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TargetValue;
```

### DifferenceValue


<!-- auto-summary:fields:DifferenceValue -->

> **Summary.** Numeric value for difference value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float DifferenceValue;
```

### Time


<!-- auto-summary:fields:Time -->

> **Summary.** Timing value for time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Time;
```

### EndTime


<!-- auto-summary:fields:EndTime -->

> **Summary.** Timing value for end time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float EndTime;
```

### bIsAnimation


<!-- auto-summary:fields:bIsAnimation -->

> **Summary.** Indicates whether the object is marked animation.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsAnimation;
```

### AnimationTime


<!-- auto-summary:fields:AnimationTime -->

> **Summary.** Timing value for animation time.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AnimationTime;
```
