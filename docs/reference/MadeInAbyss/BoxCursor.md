# UBoxCursor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages box cursor interface elements.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.BoxCursor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UBoxCursor : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetListIndex](#fn-setlistindex) | callable |
| [Select](#fn-select) | callable |
| [PrevPage](#fn-prevpage) | callable |
| [PrevLine](#fn-prevline) | callable |
| [PrevCsr](#fn-prevcsr) | callable |
| [NextPage](#fn-nextpage) | callable |
| [NextLine](#fn-nextline) | callable |
| [NextCsr](#fn-nextcsr) | callable |
| [Initialize](#fn-initialize) | callable |
| [GetScrollBarListCursor](#fn-getscrollbarlistcursor) | callable |
| [GetPageSize](#fn-getpagesize) | pure |
| [GetPagePosition](#fn-getpageposition) | pure |
| [GetPageListIndices](#fn-getpagelistindices) | callable |
| [GetPageLinePosition](#fn-getpagelineposition) | pure |
| [GetPageIndex](#fn-getpageindex) | pure |
| [GetListSize](#fn-getlistsize) | pure |
| [GetListIndex](#fn-getlistindex) | pure |
| [GetLineSize](#fn-getlinesize) | pure |
| [GetLinePosition](#fn-getlineposition) | pure |
| [DecCsr](#fn-deccsr) | callable |
| [Conv_BoxCursorToString](#fn-conv_boxcursortostring) | pure |
| [ChangeListSize](#fn-changelistsize) | callable |
| [AddCsr](#fn-addcsr) | callable |

<a id="fn-setlistindex"></a>
### SetListIndex


<!-- auto-summary:methods:SetListIndex -->

> **Summary.** Sets list index.

```cpp
UFUNCTION(BlueprintCallable)
bool SetListIndex(const int32 Index);
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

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

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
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

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-prevline"></a>
### PrevLine


<!-- auto-summary:methods:PrevLine -->

> **Summary.** Moves to the previous line.

```cpp
UFUNCTION(BlueprintCallable)
bool PrevLine(const bool IsLoop);
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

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

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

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

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-nextline"></a>
### NextLine


<!-- auto-summary:methods:NextLine -->

> **Summary.** Moves to the next line.

```cpp
UFUNCTION(BlueprintCallable)
bool NextLine(const bool IsLoop);
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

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

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initialize"></a>
### Initialize


<!-- auto-summary:methods:Initialize -->

> **Summary.** Initializes the box cursor state.

```cpp
UFUNCTION(BlueprintCallable)
void Initialize(const int32 ListSize, const int32 LineSize, const int32 PageSize, const int32 ListIndex);
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ListSize` | Input | `const int32` | — |
| `LineSize` | Input | `const int32` | — |
| `PageSize` | Input | `const int32` | — |
| `ListIndex` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getscrollbarlistcursor"></a>
### GetScrollBarListCursor


<!-- auto-summary:methods:GetScrollBarListCursor -->

> **Summary.** Copies the box cursor’s row, selection, and scroll state into a list cursor.

```cpp
UFUNCTION(BlueprintCallable)
bool GetScrollBarListCursor(UListCursor* Object);
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Object` | Input | `UListCursor*` | [UListCursor](ListCursor.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpagesize"></a>
### GetPageSize


<!-- auto-summary:methods:GetPageSize -->

> **Summary.** Returns page size data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetPageSize() const;
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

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

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpagelistindices"></a>
### GetPageListIndices


<!-- auto-summary:methods:GetPageListIndices -->

> **Summary.** Returns the visible item indices on the current page.

```cpp
UFUNCTION(BlueprintCallable)
TArray<int32> GetPageListIndices();
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpagelineposition"></a>
### GetPageLinePosition


<!-- auto-summary:methods:GetPageLinePosition -->

> **Summary.** Returns the selected item’s row within the current page.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetPageLinePosition() const;
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpageindex"></a>
### GetPageIndex


<!-- auto-summary:methods:GetPageIndex -->

> **Summary.** Returns relative page index.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetPageIndex() const;
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlistsize"></a>
### GetListSize


<!-- auto-summary:methods:GetListSize -->

> **Summary.** Returns number of items.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetListSize() const;
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlistindex"></a>
### GetListIndex


<!-- auto-summary:methods:GetListIndex -->

> **Summary.** Returns selected item index.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetListIndex() const;
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlinesize"></a>
### GetLineSize


<!-- auto-summary:methods:GetLineSize -->

> **Summary.** Returns line size data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetLineSize() const;
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlineposition"></a>
### GetLinePosition


<!-- auto-summary:methods:GetLinePosition -->

> **Summary.** Returns line position data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetLinePosition() const;
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-deccsr"></a>
### DecCsr


<!-- auto-summary:methods:DecCsr -->

> **Summary.** Performs dec csr using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
bool DecCsr(const bool IsLoop);
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-conv_boxcursortostring"></a>
### Conv_BoxCursorToString


<!-- auto-summary:methods:Conv_BoxCursorToString -->

> **Summary.** Formats box cursor selection.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FString Conv_BoxCursorToString() const;
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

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

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InListSize` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addcsr"></a>
### AddCsr


<!-- auto-summary:methods:AddCsr -->

> **Summary.** Adds csr to the relevant state or collection.

```cpp
UFUNCTION(BlueprintCallable)
bool AddCsr(const bool IsLoop);
```

**Target:** a live `UBoxCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [FMIAMenuItemTabInfo](MIAMenuItemTabInfo.md) | property | `Curosor` |
| [USupporterCursor](SupporterCursor.md) | inherits | parent / interface |
