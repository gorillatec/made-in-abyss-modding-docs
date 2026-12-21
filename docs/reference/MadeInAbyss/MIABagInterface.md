# UMIABagInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines bag interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIABagInterface">Open this type in the interactive class reference</a>

```cpp
class UMIABagInterface : public UInterface
class IMIABagInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateBackpackWeight](#fn-updatebackpackweight) | overridable native event; callable |
| [SetWeightIncreaseRate](#fn-setweightincreaserate) | overridable native event; callable |
| [OperateAddItems](#fn-operateadditems) | overridable native event; callable |
| [IsHaveItemKind](#fn-ishaveitemkind) | overridable native event; pure (UE4 const/output rule) |
| [IsHaveItem](#fn-ishaveitem) | overridable native event; pure (UE4 const/output rule) |
| [IsExpandHaveItemKind](#fn-isexpandhaveitemkind) | overridable native event; pure (UE4 const/output rule) |
| [GetWeight](#fn-getweight) | overridable native event; pure (UE4 const/output rule) |
| [GetMaxWeight](#fn-getmaxweight) | overridable native event; pure (UE4 const/output rule) |
| [GetMaxCapacity](#fn-getmaxcapacity) | overridable native event; pure (UE4 const/output rule) |
| [GetItems](#fn-getitems) | overridable native event; pure (UE4 const/output rule) |
| [GetItemListOfKind](#fn-getitemlistofkind) | overridable native event; pure (UE4 const/output rule) |
| [GetItemIdList](#fn-getitemidlist) | overridable native event; pure (UE4 const/output rule) |
| [GetItemByIndex](#fn-getitembyindex) | overridable native event; pure (UE4 const/output rule) |
| [GetHaveItemNumExcEqWork](#fn-gethaveitemnumexceqwork) | overridable native event; pure (UE4 const/output rule) |
| [GetHaveItemNum](#fn-gethaveitemnum) | overridable native event; pure (UE4 const/output rule) |
| [GetDurableItemIndex](#fn-getdurableitemindex) | overridable native event; pure (UE4 const/output rule) |
| [GetCapacity](#fn-getcapacity) | overridable native event; pure (UE4 const/output rule) |
| [GetBagId](#fn-getbagid) | overridable native event; pure (UE4 const/output rule) |
| [ForcedAddItems](#fn-forcedadditems) | overridable native event; callable |
| [ForcedAddItem](#fn-forcedadditem) | overridable native event; callable |
| [DumpItems](#fn-dumpitems) | overridable native event; callable |
| [DeleteItem](#fn-deleteitem) | overridable native event; callable |
| [DecItemByIdExcEqWork](#fn-decitembyidexceqwork) | overridable native event; callable |
| [DecItemById](#fn-decitembyid) | overridable native event; callable |
| [DecDurableValue](#fn-decdurablevalue) | overridable native event; callable |
| [CanStorageItem](#fn-canstorageitem) | overridable native event; pure (UE4 const/output rule) |
| [CanAddItems](#fn-canadditems) | overridable native event; callable |
| [CanAddItem](#fn-canadditem) | overridable native event; pure (UE4 const/output rule) |
| [CanAddEvenOneItem](#fn-canaddevenoneitem) | overridable native event; callable |
| [AllDeleteItem](#fn-alldeleteitem) | overridable native event; callable |
| [AddMIAItem](#fn-addmiaitem) | overridable native event; callable |
| [AddItems](#fn-additems) | overridable native event; callable |
| [AddItem](#fn-additem) | overridable native event; callable |

<a id="fn-updatebackpackweight"></a>
### UpdateBackpackWeight


<!-- auto-summary:methods:UpdateBackpackWeight -->

> **Summary.** Recomputes backpack weight through the implementing inventory component.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void UpdateBackpackWeight();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setweightincreaserate"></a>
### SetWeightIncreaseRate


<!-- auto-summary:methods:SetWeightIncreaseRate -->

> **Summary.** Sets or updates weight increase rate.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SetWeightIncreaseRate(const float Value);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-operateadditems"></a>
### OperateAddItems


<!-- auto-summary:methods:OperateAddItems -->

> **Summary.** Performs operate add items using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
TArray<FMIAItem> OperateAddItems(const TArray<FMIAItem>& List, const bool bOperate);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `List` | Input | `const TArray<FMIAItem>&` | [FMIAItem](MIAItem.md) |
| `bOperate` | Input | `const bool` | — |
| Return value | Output | `TArray<FMIAItem>` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ishaveitemkind"></a>
### IsHaveItemKind


<!-- auto-summary:methods:IsHaveItemKind -->

> **Summary.** Reports whether have item kind is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsHaveItemKind(const EItemKind InKind) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ishaveitem"></a>
### IsHaveItem


<!-- auto-summary:methods:IsHaveItem -->

> **Summary.** Reports whether have item is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsHaveItem(const int32 ID) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isexpandhaveitemkind"></a>
### IsExpandHaveItemKind


<!-- auto-summary:methods:IsExpandHaveItemKind -->

> **Summary.** Reports whether expand have item kind is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsExpandHaveItemKind(const EItemKind InKind, const int32 InWork) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| `InWork` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getweight"></a>
### GetWeight


<!-- auto-summary:methods:GetWeight -->

> **Summary.** Returns weight data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
float GetWeight() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmaxweight"></a>
### GetMaxWeight


<!-- auto-summary:methods:GetMaxWeight -->

> **Summary.** Returns max weight data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
float GetMaxWeight() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmaxcapacity"></a>
### GetMaxCapacity


<!-- auto-summary:methods:GetMaxCapacity -->

> **Summary.** Returns max capacity data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 GetMaxCapacity() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitems"></a>
### GetItems


<!-- auto-summary:methods:GetItems -->

> **Summary.** Returns items data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
TArray<FMIAItem> GetItems() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `TArray<FMIAItem>` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemlistofkind"></a>
### GetItemListOfKind


<!-- auto-summary:methods:GetItemListOfKind -->

> **Summary.** Returns item list of kind data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
TArray<FMIAListItem> GetItemListOfKind(const EItemKind InKind) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| Return value | Output | `TArray<FMIAListItem>` | [FMIAListItem](MIAListItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemidlist"></a>
### GetItemIdList


<!-- auto-summary:methods:GetItemIdList -->

> **Summary.** Returns item identifier list data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
TArray<FMIAItem> GetItemIdList(const EItemKind InKind) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| Return value | Output | `TArray<FMIAItem>` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitembyindex"></a>
### GetItemByIndex


<!-- auto-summary:methods:GetItemByIndex -->

> **Summary.** Returns item by index data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FMIAItem GetItemByIndex(const int32 Index) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `FMIAItem` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gethaveitemnumexceqwork"></a>
### GetHaveItemNumExcEqWork


<!-- auto-summary:methods:GetHaveItemNumExcEqWork -->

> **Summary.** Returns have item num exc eq work data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 GetHaveItemNumExcEqWork(const int32 ItemId) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gethaveitemnum"></a>
### GetHaveItemNum


<!-- auto-summary:methods:GetHaveItemNum -->

> **Summary.** Returns have item num data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 GetHaveItemNum(const int32 ID) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdurableitemindex"></a>
### GetDurableItemIndex


<!-- auto-summary:methods:GetDurableItemIndex -->

> **Summary.** Returns durable item index data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 GetDurableItemIndex(const int32 ItemId) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcapacity"></a>
### GetCapacity


<!-- auto-summary:methods:GetCapacity -->

> **Summary.** Returns capacity data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 GetCapacity() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbagid"></a>
### GetBagId


<!-- auto-summary:methods:GetBagId -->

> **Summary.** Returns bag identifier data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 GetBagId() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-forcedadditems"></a>
### ForcedAddItems


<!-- auto-summary:methods:ForcedAddItems -->

> **Summary.** Performs forced add items using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool ForcedAddItems(const TArray<FMIAItem>& List);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `List` | Input | `const TArray<FMIAItem>&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-forcedadditem"></a>
### ForcedAddItem


<!-- auto-summary:methods:ForcedAddItem -->

> **Summary.** Performs forced add item using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool ForcedAddItem(const FMIAItem& InItem);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InItem` | Input | `const FMIAItem&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-dumpitems"></a>
### DumpItems


<!-- auto-summary:methods:DumpItems -->

> **Summary.** Performs dump items using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void DumpItems() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-deleteitem"></a>
### DeleteItem


<!-- auto-summary:methods:DeleteItem -->

> **Summary.** Deletes item from the relevant state or collection.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool DeleteItem(const int32 Index, const int32 Num);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-decitembyidexceqwork"></a>
### DecItemByIdExcEqWork


<!-- auto-summary:methods:DecItemByIdExcEqWork -->

> **Summary.** Performs dec item by identifier exc eq work using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 DecItemByIdExcEqWork(const int32 ItemId, const int32 Num);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-decitembyid"></a>
### DecItemById


<!-- auto-summary:methods:DecItemById -->

> **Summary.** Performs dec item by identifier using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 DecItemById(const int32 ID, const int32 Num);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-decdurablevalue"></a>
### DecDurableValue


<!-- auto-summary:methods:DecDurableValue -->

> **Summary.** Performs dec durable value using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool DecDurableValue(const int32 ItemId, const float Value);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| `Value` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canstorageitem"></a>
### CanStorageItem


<!-- auto-summary:methods:CanStorageItem -->

> **Summary.** Checks whether storage item is allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
int32 CanStorageItem(const TArray<FMIAItem>& List, const int32 RemoveIdx) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `List` | Input | `const TArray<FMIAItem>&` | [FMIAItem](MIAItem.md) |
| `RemoveIdx` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canadditems"></a>
### CanAddItems


<!-- auto-summary:methods:CanAddItems -->

> **Summary.** Checks whether add items is allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool CanAddItems(const TArray<FMIAItem>& List);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `List` | Input | `const TArray<FMIAItem>&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canadditem"></a>
### CanAddItem


<!-- auto-summary:methods:CanAddItem -->

> **Summary.** Checks whether add item is allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool CanAddItem(const int32 ID, const int32 Num) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canaddevenoneitem"></a>
### CanAddEvenOneItem


<!-- auto-summary:methods:CanAddEvenOneItem -->

> **Summary.** Checks whether add even one item is allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool CanAddEvenOneItem(const TArray<FMIAItem>& List);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `List` | Input | `const TArray<FMIAItem>&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-alldeleteitem"></a>
### AllDeleteItem


<!-- auto-summary:methods:AllDeleteItem -->

> **Summary.** Performs all delete item using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void AllDeleteItem();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addmiaitem"></a>
### AddMIAItem


<!-- auto-summary:methods:AddMIAItem -->

> **Summary.** Adds item to the relevant state or collection.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool AddMIAItem(const FMIAItem& InItem);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InItem` | Input | `const FMIAItem&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-additems"></a>
### AddItems


<!-- auto-summary:methods:AddItems -->

> **Summary.** Adds items to the relevant state or collection.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool AddItems(const TArray<FMIAItem>& List);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `List` | Input | `const TArray<FMIAItem>&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-additem"></a>
### AddItem


<!-- auto-summary:methods:AddItem -->

> **Summary.** Adds item to the relevant state or collection.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool AddItem(const int32 ID, const int32 Num, const int32 Value);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| `Value` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIABackPackComponent](MIABackPackComponent.md) | inherits | parent / interface |
