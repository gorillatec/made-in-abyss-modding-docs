# UMIAPictureBookControl

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines picture book control gameplay or editor data and behavior.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPictureBookControl">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAPictureBookControl : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [ReleasedNewCategoryOff](#fn-releasednewcategoryoff) | callable |
| [PrevTab](#fn-prevtab) | callable |
| [PrevOpenItem](#fn-prevopenitem) | callable |
| [NextTab](#fn-nexttab) | callable |
| [NextOpenItem](#fn-nextopenitem) | callable |
| [IsReleasedNewListItem](#fn-isreleasednewlistitem) | pure |
| [IsReleasedListItem](#fn-isreleasedlistitem) | pure |
| [IsReleasedList](#fn-isreleasedlist) | pure |
| [IsReleasedCategoryItem](#fn-isreleasedcategoryitem) | pure |
| [Initialize](#fn-initialize) | callable |
| [GetTabIndex](#fn-gettabindex) | pure |
| [GetShowHabitatFloor](#fn-getshowhabitatfloor) | pure |
| [GetShowHabitat](#fn-getshowhabitat) | pure |
| [GetProtistHabitatFloor](#fn-getprotisthabitatfloor) | callable |
| [GetProtistHabitat](#fn-getprotisthabitat) | callable |
| [GetProtistFeaturesText](#fn-getprotistfeaturestext) | callable |
| [GetPageIndex](#fn-getpageindex) | pure |
| [GetListItemId](#fn-getlistitemid) | pure |
| [GetListIndex](#fn-getlistindex) | pure |
| [GetListCursor](#fn-getlistcursor) | pure |
| [GetItemName](#fn-getitemname) | pure |
| [GetCharaFeaturesText](#fn-getcharafeaturestext) | callable |
| [GetCategoryItemId](#fn-getcategoryitemid) | pure |

<a id="fn-releasednewcategoryoff"></a>
### ReleasedNewCategoryOff


<!-- auto-summary:methods:ReleasedNewCategoryOff -->

> **Summary.** Builds four picture-book tabs from cooked data.

```cpp
UFUNCTION(BlueprintCallable)
void ReleasedNewCategoryOff(const uint8 InCategory);
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InCategory` | Input | `const uint8` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-prevtab"></a>
### PrevTab


<!-- auto-summary:methods:PrevTab -->

> **Summary.** Moves to the previous tab.

```cpp
UFUNCTION(BlueprintCallable)
bool PrevTab(const bool IsLoop);
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-prevopenitem"></a>
### PrevOpenItem


<!-- auto-summary:methods:PrevOpenItem -->

> **Summary.** Moves to the previous open item.

```cpp
UFUNCTION(BlueprintCallable)
bool PrevOpenItem(const bool IsLoop);
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-nexttab"></a>
### NextTab


<!-- auto-summary:methods:NextTab -->

> **Summary.** Moves to the next tab.

```cpp
UFUNCTION(BlueprintCallable)
bool NextTab(const bool IsLoop);
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-nextopenitem"></a>
### NextOpenItem


<!-- auto-summary:methods:NextOpenItem -->

> **Summary.** Moves to the next open item.

```cpp
UFUNCTION(BlueprintCallable)
bool NextOpenItem(const bool IsLoop);
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsLoop` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasednewlistitem"></a>
### IsReleasedNewListItem


<!-- auto-summary:methods:IsReleasedNewListItem -->

> **Summary.** Builds four picture-book tabs from cooked data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedNewListItem(const int32 Index) const;
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasedlistitem"></a>
### IsReleasedListItem


<!-- auto-summary:methods:IsReleasedListItem -->

> **Summary.** Checks whether the selected picture-book entry is released.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedListItem(const int32 Index) const;
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasedlist"></a>
### IsReleasedList


<!-- auto-summary:methods:IsReleasedList -->

> **Summary.** Checks whether the requested picture-book category is fully released.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedList(const int32 Index) const;
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreleasedcategoryitem"></a>
### IsReleasedCategoryItem


<!-- auto-summary:methods:IsReleasedCategoryItem -->

> **Summary.** Category 255 selects the active tab.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReleasedCategoryItem(const uint8 Category, const int32 Index) const;
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Category` | Input | `const uint8` | — |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initialize"></a>
### Initialize


<!-- auto-summary:methods:Initialize -->

> **Summary.** Builds four picture-book tabs from cooked data.

```cpp
UFUNCTION(BlueprintCallable)
void Initialize(UObject* Owner, const int32 InTabIndex, const int32 InPageSize);
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Owner` | Input | `UObject*` | — |
| `InTabIndex` | Input | `const int32` | — |
| `InPageSize` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettabindex"></a>
### GetTabIndex


<!-- auto-summary:methods:GetTabIndex -->

> **Summary.** Returns active tab.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetTabIndex() const;
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getshowhabitatfloor"></a>
### GetShowHabitatFloor


<!-- auto-summary:methods:GetShowHabitatFloor -->

> **Summary.** Returns show habitat floor.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetShowHabitatFloor() const;
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getshowhabitat"></a>
### GetShowHabitat


<!-- auto-summary:methods:GetShowHabitat -->

> **Summary.** Returns constant mode value 5 for the picture-book habitat display.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetShowHabitat() const;
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getprotisthabitatfloor"></a>
### GetProtistHabitatFloor


<!-- auto-summary:methods:GetProtistHabitatFloor -->

> **Summary.** Builds four picture-book tabs from cooked data.

```cpp
UFUNCTION(BlueprintCallable)
TArray<int32> GetProtistHabitatFloor(const int32 ID);
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getprotisthabitat"></a>
### GetProtistHabitat


<!-- auto-summary:methods:GetProtistHabitat -->

> **Summary.** Information bit 1 enables the habitat list.

```cpp
UFUNCTION(BlueprintCallable)
TArray<int32> GetProtistHabitat(const int32 ID);
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getprotistfeaturestext"></a>
### GetProtistFeaturesText


<!-- auto-summary:methods:GetProtistFeaturesText -->

> **Summary.** Builds four picture-book tabs from cooked data.

```cpp
UFUNCTION(BlueprintCallable)
FText GetProtistFeaturesText(const int32 ID);
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpageindex"></a>
### GetPageIndex


<!-- auto-summary:methods:GetPageIndex -->

> **Summary.** Returns page index.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetPageIndex() const;
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlistitemid"></a>
### GetListItemId


<!-- auto-summary:methods:GetListItemId -->

> **Summary.** Writes the index.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetListItemId(const int32 Index) const;
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlistindex"></a>
### GetListIndex


<!-- auto-summary:methods:GetListIndex -->

> **Summary.** Returns list index.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetListIndex() const;
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlistcursor"></a>
### GetListCursor


<!-- auto-summary:methods:GetListCursor -->

> **Summary.** Returns list cursor.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UListCursor* GetListCursor() const;
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UListCursor*` | [UListCursor](ListCursor.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemname"></a>
### GetItemName


<!-- auto-summary:methods:GetItemName -->

> **Summary.** Builds four picture-book tabs from cooked data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FText GetItemName(const int32 Index) const;
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcharafeaturestext"></a>
### GetCharaFeaturesText


<!-- auto-summary:methods:GetCharaFeaturesText -->

> **Summary.** Builds four picture-book tabs from cooked data.

```cpp
UFUNCTION(BlueprintCallable)
FText GetCharaFeaturesText(const int32 ID);
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FText` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcategoryitemid"></a>
### GetCategoryItemId


<!-- auto-summary:methods:GetCategoryItemId -->

> **Summary.** Returns the requested value.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetCategoryItemId(const uint8 Category, const int32 Index) const;
```

**Target:** a live `UMIAPictureBookControl` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Category` | Input | `const uint8` | — |
| `Index` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### TabInfos


<!-- auto-summary:fields:TabInfos -->

> **Summary.** Collection of tab infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPictureBookTabInfo> TabInfos;
```

Connected types: [FMIAPictureBookTabInfo](MIAPictureBookTabInfo.md).
