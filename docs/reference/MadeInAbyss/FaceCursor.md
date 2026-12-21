# UFaceCursor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.FaceCursor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UFaceCursor : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [PrevCsr](#fn-prevcsr) | callable |
| [NextCsr](#fn-nextcsr) | callable |
| [Initialize](#fn-initialize) | callable |
| [GetShowList](#fn-getshowlist) | callable |
| [GetPageSize](#fn-getpagesize) | pure |
| [GetPagePosition](#fn-getpageposition) | pure |
| [GetPageIndex](#fn-getpageindex) | pure |
| [GetListSize](#fn-getlistsize) | pure |
| [GetListIndex](#fn-getlistindex) | pure |
| [Conv_FaceCursorToString](#fn-conv_facecursortostring) | pure |

<a id="fn-prevcsr"></a>
### PrevCsr

Header line 12 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool PrevCsr(const bool IsLoop);
```

**Target:** a live `UFaceCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-nextcsr"></a>
### NextCsr

Header line 15 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool NextCsr(const bool IsLoop);
```

**Target:** a live `UFaceCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initialize"></a>
### Initialize

Header line 18 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void Initialize(const int32 ListSize, const int32 PageSize, const int32 ListIndex);
```

**Target:** a live `UFaceCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ListSize` | Input | `const int32` | — |
| `PageSize` | Input | `const int32` | — |
| `ListIndex` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getshowlist"></a>
### GetShowList

Header line 21 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
TArray<int32> GetShowList(const int32 Margin);
```

**Target:** a live `UFaceCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Margin` | Input | `const int32` | — |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpagesize"></a>
### GetPageSize

Header line 24 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetPageSize() const;
```

**Target:** a live `UFaceCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpageposition"></a>
### GetPagePosition

Header line 27 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetPagePosition() const;
```

**Target:** a live `UFaceCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpageindex"></a>
### GetPageIndex

Header line 30 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetPageIndex() const;
```

**Target:** a live `UFaceCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlistsize"></a>
### GetListSize

Header line 33 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetListSize() const;
```

**Target:** a live `UFaceCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlistindex"></a>
### GetListIndex

Header line 36 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetListIndex() const;
```

**Target:** a live `UFaceCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-conv_facecursortostring"></a>
### Conv_FaceCursorToString

Header line 39 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FString Conv_FaceCursorToString() const;
```

**Target:** a live `UFaceCursor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
