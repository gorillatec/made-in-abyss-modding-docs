# USortWinCursor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.SortWinCursor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API USortWinCursor : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpCsr](#fn-upcsr) | callable |
| [RightCsr](#fn-rightcsr) | callable |
| [LeftCsr](#fn-leftcsr) | callable |
| [Initialize](#fn-initialize) | callable |
| [GetSortKindListIndex](#fn-getsortkindlistindex) | pure |
| [GetSortKindList](#fn-getsortkindlist) | pure |
| [GetFocusSortKind](#fn-getfocussortkind) | pure |
| [GetFocusRefineKind](#fn-getfocusrefinekind) | pure |
| [GetFocus](#fn-getfocus) | pure |
| [DownCsr](#fn-downcsr) | callable |

<a id="fn-upcsr"></a>
### UpCsr

Header line 18 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool UpCsr(const bool IsLoop);
```

**Target:** a live `USortWinCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-rightcsr"></a>
### RightCsr

Header line 21 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool RightCsr(const bool IsLoop);
```

**Target:** a live `USortWinCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-leftcsr"></a>
### LeftCsr

Header line 24 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool LeftCsr(const bool IsLoop);
```

**Target:** a live `USortWinCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initialize"></a>
### Initialize

Header line 27 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void Initialize(const TArray<uint8>& InRefineBits, const EItemSortKind InSortKind, const EItemSortOrder InSortOrder, const bool bInIsSelect, const bool bInShopBuy);
```

**Target:** a live `USortWinCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InRefineBits` | Input | `const TArray<uint8>&` | — |
| `InSortKind` | Input | `const EItemSortKind` | [EItemSortKind](EItemSortKind.md) |
| `InSortOrder` | Input | `const EItemSortOrder` | [EItemSortOrder](EItemSortOrder.md) |
| `bInIsSelect` | Input | `const bool` | — |
| `bInShopBuy` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsortkindlistindex"></a>
### GetSortKindListIndex

Header line 30 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetSortKindListIndex(const EItemSortKind InSortKind) const;
```

**Target:** a live `USortWinCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InSortKind` | Input | `const EItemSortKind` | [EItemSortKind](EItemSortKind.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsortkindlist"></a>
### GetSortKindList

Header line 33 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
TArray<EItemSortKind> GetSortKindList();
```

**Target:** a live `USortWinCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<EItemSortKind>` | [EItemSortKind](EItemSortKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfocussortkind"></a>
### GetFocusSortKind

Header line 36 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
EItemSortKind GetFocusSortKind() const;
```

**Target:** a live `USortWinCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `EItemSortKind` | [EItemSortKind](EItemSortKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfocusrefinekind"></a>
### GetFocusRefineKind

Header line 39 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetFocusRefineKind() const;
```

**Target:** a live `USortWinCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getfocus"></a>
### GetFocus

Header line 42 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetFocus(ESortWinCategory& OutCate, int32& OutIndex);
```

**Target:** a live `USortWinCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OutCate` | Output reference | `ESortWinCategory&` | [ESortWinCategory](ESortWinCategory.md) |
| `OutIndex` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-downcsr"></a>
### DownCsr

Header line 45 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool DownCsr(const bool IsLoop);
```

**Target:** a live `USortWinCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SortKindList

Header line 13 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<EItemSortKind> SortKindList;
```

Connected types: [EItemSortKind](EItemSortKind.md).
