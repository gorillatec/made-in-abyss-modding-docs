# UListCursor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.ListCursor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UListCursor : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetPagePosition](#fn-setpageposition) | callable |
| [SetListIndex](#fn-setlistindex) | callable |
| [Select](#fn-select) | callable |
| [PrevPagePosition](#fn-prevpageposition) | callable |
| [PrevPage](#fn-prevpage) | callable |
| [PrevCsr](#fn-prevcsr) | callable |
| [NextPagePosition](#fn-nextpageposition) | callable |
| [NextPage](#fn-nextpage) | callable |
| [NextCsr](#fn-nextcsr) | callable |
| [Initialize](#fn-initialize) | callable |
| [GetPageSize](#fn-getpagesize) | pure |
| [GetPagePosition](#fn-getpageposition) | pure |
| [GetPageListIndicesWithMargin](#fn-getpagelistindiceswithmargin) | callable |
| [GetPageListIndicesWithBackMargin](#fn-getpagelistindiceswithbackmargin) | callable |
| [GetPageListIndices](#fn-getpagelistindices) | callable |
| [GetPageIndex](#fn-getpageindex) | pure |
| [GetListSize](#fn-getlistsize) | pure |
| [GetListIndices](#fn-getlistindices) | callable |
| [GetListIndex](#fn-getlistindex) | pure |
| [GetIndexOfIndicesWithMargin](#fn-getindexofindiceswithmargin) | callable |
| [Conv_ListCursorToString](#fn-conv_listcursortostring) | pure |
| [ChangeListSize](#fn-changelistsize) | callable |
| [AddCsr](#fn-addcsr) | callable |

<a id="fn-setpageposition"></a>
### SetPagePosition

Header line 12 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool SetPagePosition(const int32 Position);
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Position` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setlistindex"></a>
### SetListIndex

Header line 15 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool SetListIndex(const int32 Index);
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-select"></a>
### Select

Header line 18 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool Select(const int32 Index);
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-prevpageposition"></a>
### PrevPagePosition

Header line 21 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool PrevPagePosition(const bool IsLoop);
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-prevpage"></a>
### PrevPage

Header line 24 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool PrevPage(const bool IsLoop);
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-prevcsr"></a>
### PrevCsr

Header line 27 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool PrevCsr(const bool IsLoop);
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-nextpageposition"></a>
### NextPagePosition

Header line 30 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool NextPagePosition(const bool IsLoop);
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-nextpage"></a>
### NextPage

Header line 33 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool NextPage(const bool IsLoop);
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-nextcsr"></a>
### NextCsr

Header line 36 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool NextCsr(const bool IsLoop);
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initialize"></a>
### Initialize

Header line 39 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void Initialize(const int32 ListSize, const int32 PageSize, const int32 ListIndex);
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ListSize` | Input | `const int32` | — |
| `PageSize` | Input | `const int32` | — |
| `ListIndex` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpagesize"></a>
### GetPageSize

Header line 42 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetPageSize() const;
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpageposition"></a>
### GetPagePosition

Header line 45 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetPagePosition() const;
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpagelistindiceswithmargin"></a>
### GetPageListIndicesWithMargin

Header line 48 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
TArray<int32> GetPageListIndicesWithMargin(const int32 Margin);
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Margin` | Input | `const int32` | — |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpagelistindiceswithbackmargin"></a>
### GetPageListIndicesWithBackMargin

Header line 51 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
TArray<int32> GetPageListIndicesWithBackMargin(const int32 Margin);
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Margin` | Input | `const int32` | — |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpagelistindices"></a>
### GetPageListIndices

Header line 54 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
TArray<int32> GetPageListIndices();
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpageindex"></a>
### GetPageIndex

Header line 57 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetPageIndex() const;
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlistsize"></a>
### GetListSize

Header line 60 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetListSize() const;
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlistindices"></a>
### GetListIndices

Header line 63 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
TArray<int32> GetListIndices();
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlistindex"></a>
### GetListIndex

Header line 66 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetListIndex() const;
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getindexofindiceswithmargin"></a>
### GetIndexOfIndicesWithMargin

Header line 69 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
int32 GetIndexOfIndicesWithMargin(const int32 Index, const int32 Margin);
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `Margin` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-conv_listcursortostring"></a>
### Conv_ListCursorToString

Header line 72 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FString Conv_ListCursorToString() const;
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changelistsize"></a>
### ChangeListSize

Header line 75 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ChangeListSize(const int32 InListSize);
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InListSize` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addcsr"></a>
### AddCsr

Header line 78 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool AddCsr(const int32 Value, const bool IsLoop);
```

**Target:** a live `UListCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `const int32` | — |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAPictureBookTabInfo](MIAPictureBookTabInfo.md) | property | `ListCursor` |
| [FSimpleTabInfo](SimpleTabInfo.md) | property | `ListCursor` |
| [UBoxCursor](BoxCursor.md) | Input | [GetScrollBarListCursor / Object](BoxCursor.md#fn-getscrollbarlistcursor) |
| [UMIAAssistListWidget](MIAAssistListWidget.md) | property | `ListCursors` |
| [UMIAAssistListWidget](MIAAssistListWidget.md) | property | `PanelCursor` |
| [UMIAAssistListWidget](MIAAssistListWidget.md) | property | `WorkListCursor` |
| [UMIAPictureBookControl](MIAPictureBookControl.md) | returns | [GetListCursor](MIAPictureBookControl.md#fn-getlistcursor) |
| [UMenuCursor](MenuCursor.md) | inherits | parent / interface |
