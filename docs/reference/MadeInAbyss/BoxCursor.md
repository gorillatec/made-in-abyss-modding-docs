# UBoxCursor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 14 · C++ access: `public` · callable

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

Header line 17 · C++ access: `public` · callable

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

Header line 20 · C++ access: `public` · callable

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

Header line 23 · C++ access: `public` · callable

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

Header line 26 · C++ access: `public` · callable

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

Header line 29 · C++ access: `public` · callable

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

Header line 32 · C++ access: `public` · callable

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

Header line 35 · C++ access: `public` · callable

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

Header line 38 · C++ access: `public` · callable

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

Header line 41 · C++ access: `public` · callable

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

Header line 44 · C++ access: `public` · pure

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

Header line 47 · C++ access: `public` · pure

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

Header line 50 · C++ access: `public` · callable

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

Header line 53 · C++ access: `public` · pure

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

Header line 56 · C++ access: `public` · pure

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

Header line 59 · C++ access: `public` · pure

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

Header line 62 · C++ access: `public` · pure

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

Header line 65 · C++ access: `public` · pure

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

Header line 68 · C++ access: `public` · pure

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

Header line 71 · C++ access: `public` · callable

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

Header line 74 · C++ access: `public` · pure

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

Header line 77 · C++ access: `public` · callable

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

Header line 80 · C++ access: `public` · callable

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
