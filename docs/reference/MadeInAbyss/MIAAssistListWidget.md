# UMIAAssistListWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAssistListWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAssistListWidget : public UPauseUserWidget, public IMIAPadInterface
```

## Inheritance and interfaces

- [UPauseUserWidget](PauseUserWidget.md)
- [IMIAPadInterface](MIAPadInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [GetSelectSubItem](#fn-getselectsubitem) | pure |
| [GetSelectMainItem](#fn-getselectmainitem) | pure |
| [GetListItem](#fn-getlistitem) | pure |
| [DisplayAssistList](#fn-displayassistlist) | overridable native event; callable |
| [CloseAssistList](#fn-closeassistlist) | Blueprint implementation event; callable |

<a id="fn-getselectsubitem"></a>
### GetSelectSubItem

Header line 34 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIAListItem GetSelectSubItem() const;
```

**Target:** a live `UMIAAssistListWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIAListItem` | [FMIAListItem](MIAListItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getselectmainitem"></a>
### GetSelectMainItem

Header line 37 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIAListItem GetSelectMainItem() const;
```

**Target:** a live `UMIAAssistListWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIAListItem` | [FMIAListItem](MIAListItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlistitem"></a>
### GetListItem

Header line 40 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIAListItem GetListItem(const int32 PanelIndex, const int32 ListIndex) const;
```

**Target:** a live `UMIAAssistListWidget` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PanelIndex` | Input | `const int32` | — |
| `ListIndex` | Input | `const int32` | — |
| Return value | Output | `FMIAListItem` | [FMIAListItem](MIAListItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-displayassistlist"></a>
### DisplayAssistList

Header line 43 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool DisplayAssistList(const TArray<FMIAListItem>& InMainItems, const TArray<FMIAListItem>& InSubItems);
```

**Target:** a live `UMIAAssistListWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InMainItems` | Input | `const TArray<FMIAListItem>&` | [FMIAListItem](MIAListItem.md) |
| `InSubItems` | Input | `const TArray<FMIAListItem>&` | [FMIAListItem](MIAListItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-closeassistlist"></a>
### CloseAssistList

Header line 46 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool CloseAssistList();
```

**Target:** a live `UMIAAssistListWidget` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ListPageSize

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ListPageSize;
```

### MainItems

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAListItem> MainItems;
```

Connected types: [FMIAListItem](MIAListItem.md).

### SubItems

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAListItem> SubItems;
```

Connected types: [FMIAListItem](MIAListItem.md).

### PanelCursor

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UListCursor* PanelCursor;
```

Connected types: [UListCursor](ListCursor.md).

### ListCursors

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<UListCursor*> ListCursors;
```

Connected types: [UListCursor](ListCursor.md).

### WorkListCursor

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UListCursor* WorkListCursor;
```

Connected types: [UListCursor](ListCursor.md).
