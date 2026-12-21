# UMIASkillPanelWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASkillPanelWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASkillPanelWidget : public UPauseUserWidget
```

## Inheritance and interfaces

- [UPauseUserWidget](PauseUserWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetSkillState](#fn-setskillstate) | callable |
| [SetPanelScroll](#fn-setpanelscroll) | callable |
| [SetEndScrollTime](#fn-setendscrolltime) | callable |
| [GetSkillIconWidget](#fn-getskilliconwidget) | callable |
| [GetPanelInfo](#fn-getpanelinfo) | pure |
| [GetPagePosition](#fn-getpageposition) | pure |
| [CollectSkillTrees](#fn-collectskilltrees) | callable |

<a id="fn-setskillstate"></a>
### SetSkillState

Header line 38 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool SetSkillState(const int32 ID, const ESkillPlateState State);
```

**Target:** a live `UMIASkillPanelWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `State` | Input | `const ESkillPlateState` | [ESkillPlateState](ESkillPlateState.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setpanelscroll"></a>
### SetPanelScroll

Header line 41 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool SetPanelScroll(const int32 ID);
```

**Target:** a live `UMIASkillPanelWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setendscrolltime"></a>
### SetEndScrollTime

Header line 44 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetEndScrollTime(const float Time);
```

**Target:** a live `UMIASkillPanelWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Time` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getskilliconwidget"></a>
### GetSkillIconWidget

Header line 47 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
UMIASkillIconWidget* GetSkillIconWidget(const int32 ID);
```

**Target:** a live `UMIASkillPanelWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `UMIASkillIconWidget*` | [UMIASkillIconWidget](MIASkillIconWidget.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpanelinfo"></a>
### GetPanelInfo

Header line 50 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetPanelInfo(float& Height, float& PageHeight) const;
```

**Target:** a live `UMIASkillPanelWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Height` | Output reference | `float&` | — |
| `PageHeight` | Output reference | `float&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpageposition"></a>
### GetPagePosition

Header line 53 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetPagePosition() const;
```

**Target:** a live `UMIASkillPanelWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-collectskilltrees"></a>
### CollectSkillTrees

Header line 56 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool CollectSkillTrees(const UPanelWidget* Panel);
```

**Target:** a live `UMIASkillPanelWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Panel` | Input | `const UPanelWidget*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnEndedScroll

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FEndedScrollDelegate OnEndedScroll;
```

Connected types: [FEndedScrollDelegate](EndedScrollDelegateDelegate.md).

### OnFinishedAnimeIn

Header line 21 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintCallable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FFinishedAnimeInDelegate OnFinishedAnimeIn;
```

Connected types: [FFinishedAnimeInDelegate](FinishedAnimeInDelegateDelegate.md).

### PanelRef

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UPanelWidget* PanelRef;
```

### ScrollAmount

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ScrollAmount;
```

### SkillTrees

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
TMap<ESkillSubCategory, UMIASkillTreeWidget*> SkillTrees;
```

Connected types: [ESkillSubCategory](ESkillSubCategory.md), [UMIASkillTreeWidget](MIASkillTreeWidget.md).

### bReverse

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bReverse;
```
