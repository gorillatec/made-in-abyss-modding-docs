# UListCursor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages list cursor interface elements.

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


<!-- auto-summary:methods:SetPagePosition -->

> **Summary.** Sets or updates page position.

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


<!-- auto-summary:methods:SetListIndex -->

> **Summary.** Selects an in-range list item and normalizes the visible cursor.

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


<!-- auto-summary:methods:Select -->

> **Summary.** Selects from available choices.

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


<!-- auto-summary:methods:PrevPagePosition -->

> **Summary.** Moves to the previous page position.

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


<!-- auto-summary:methods:PrevPage -->

> **Summary.** Moves to the previous page.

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


<!-- auto-summary:methods:PrevCsr -->

> **Summary.** Moves to the previous csr.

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


<!-- auto-summary:methods:NextPagePosition -->

> **Summary.** Moves to the next page position.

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


<!-- auto-summary:methods:NextPage -->

> **Summary.** Moves to the next page.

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


<!-- auto-summary:methods:NextCsr -->

> **Summary.** Moves to the next csr.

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


<!-- auto-summary:methods:Initialize -->

> **Summary.** Sets list size, visible window size and initial selected index.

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


<!-- auto-summary:methods:GetPageSize -->

> **Summary.** Returns visible items per page.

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


<!-- auto-summary:methods:GetPagePosition -->

> **Summary.** Returns first visible item index.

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


<!-- auto-summary:methods:GetPageListIndicesWithMargin -->

> **Summary.** The leading margin includes negative placeholders for slots before the first entry.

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


<!-- auto-summary:methods:GetPageListIndicesWithBackMargin -->

> **Summary.** Starts at the first visible index.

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


<!-- auto-summary:methods:GetPageListIndices -->

> **Summary.** Returns result.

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


<!-- auto-summary:methods:GetPageIndex -->

> **Summary.** Returns relative page index.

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


<!-- auto-summary:methods:GetListSize -->

> **Summary.** Returns list size.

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


<!-- auto-summary:methods:GetListIndices -->

> **Summary.** Returns every item index in the cursor.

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


<!-- auto-summary:methods:GetListIndex -->

> **Summary.** Returns list index.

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


<!-- auto-summary:methods:GetIndexOfIndicesWithMargin -->

> **Summary.** Finds an item index within the visible page range plus the requested margin.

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


<!-- auto-summary:methods:Conv_ListCursorToString -->

> **Summary.** Formats list cursor selection, visible item count, and page size for debugging.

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


<!-- auto-summary:methods:ChangeListSize -->

> **Summary.** Changes list size from supplied input.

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


<!-- auto-summary:methods:AddCsr -->

> **Summary.** Adds csr.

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
