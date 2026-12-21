# UMIAMenuItemListInfomation

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAMenuItemListInfomation">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAMenuItemListInfomation : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateSettingItem](#fn-updatesettingitem) | callable |
| [UpdateCursor](#fn-updatecursor) | callable |
| [UpdateCarrySlot](#fn-updatecarryslot) | callable |
| [ThrowAwayCarryItem](#fn-throwawaycarryitem) | callable |
| [SynthesizeItem](#fn-synthesizeitem) | callable |
| [SetWorkValue](#fn-setworkvalue) | callable |
| [SetRelicExp](#fn-setrelicexp) | callable |
| [SellItem](#fn-sellitem) | callable |
| [ResetWorkValue](#fn-resetworkvalue) | callable |
| [RemoveCarryItem](#fn-removecarryitem) | callable |
| [RemoveAccessory](#fn-removeaccessory) | callable |
| [ReflectOrthParamater](#fn-reflectorthparamater) | callable |
| [NewSynthesizeCategoryOff](#fn-newsynthesizecategoryoff) | callable |
| [MoveCarryItem](#fn-movecarryitem) | callable |
| [MakeSyntheticInfo](#fn-makesyntheticinfo) | callable |
| [IsThrowAwayItem](#fn-isthrowawayitem) | pure |
| [IsRemoveAccessory](#fn-isremoveaccessory) | pure |
| [IsReadyToEquip](#fn-isreadytoequip) | pure |
| [IsNewSynthesizeItem](#fn-isnewsynthesizeitem) | pure |
| [IsNewedSyntheticCategory](#fn-isnewedsyntheticcategory) | pure |
| [IsNewedSyntheticAll](#fn-isnewedsyntheticall) | pure |
| [IsNewDisplay](#fn-isnewdisplay) | pure |
| [IsMoveItem](#fn-ismoveitem) | pure |
| [IsItemEquipCostume](#fn-isitemequipcostume) | pure |
| [IsItemEquipCarry](#fn-isitemequipcarry) | pure |
| [IsItemEquipAccessory](#fn-isitemequipaccessory) | pure |
| [IsEquipItem](#fn-isequipitem) | callable |
| [IsCarryThrowAway](#fn-iscarrythrowaway) | pure |
| [IsCarryRemove](#fn-iscarryremove) | pure |
| [InitNewDisplay](#fn-initnewdisplay) | callable |
| [InitMoveVolume](#fn-initmovevolume) | callable |
| [Initialize](#fn-initialize) | callable |
| [GetWeight](#fn-getweight) | pure |
| [GetTradeItemMax](#fn-gettradeitemmax) | pure |
| [GetTotalNum](#fn-gettotalnum) | pure |
| [GetThrowAwayNumMax](#fn-getthrowawaynummax) | pure |
| [GetTargetItem](#fn-gettargetitem) | pure |
| [GetSyntheticError](#fn-getsyntheticerror) | pure |
| [GetSyntheticCategoryIndex](#fn-getsyntheticcategoryindex) | pure |
| [GetSyntheticCategory](#fn-getsyntheticcategory) | pure |
| [GetSynthesizeItemMax](#fn-getsynthesizeitemmax) | pure |
| [GetSynthesizeBackpackWeight](#fn-getsynthesizebackpackweight) | pure |
| [GetStorageNum](#fn-getstoragenum) | pure |
| [GetOriginEquipCostume](#fn-getoriginequipcostume) | pure |
| [GetMoveVolume](#fn-getmovevolume) | pure |
| [GetMoveItemMax](#fn-getmoveitemmax) | pure |
| [GetMIAItem](#fn-getmiaitem) | pure |
| [GetMaxCapacity](#fn-getmaxcapacity) | pure |
| [GetLimitWeight](#fn-getlimitweight) | pure |
| [GetItems](#fn-getitems) | callable |
| [GetItemListMenuInfo](#fn-getitemlistmenuinfo) | callable |
| [GetItemEquipKind](#fn-getitemequipkind) | pure |
| [GetItem](#fn-getitem) | pure |
| [GetEquipItemId](#fn-getequipitemid) | pure |
| [GetEquipItem](#fn-getequipitem) | pure |
| [GetEquipDetail](#fn-getequipdetail) | callable |
| [GetEquipCostumeInfo](#fn-getequipcostumeinfo) | callable |
| [GetEquipCostumeId](#fn-getequipcostumeid) | pure |
| [GetEquipCostume](#fn-getequipcostume) | pure |
| [GetCostumePartFromId](#fn-getcostumepartfromid) | pure |
| [GetChangeCostumeSelectBit](#fn-getchangecostumeselectbit) | pure |
| [GetCarryThrowAwayMax](#fn-getcarrythrowawaymax) | pure |
| [GetCarryMoveMax](#fn-getcarrymovemax) | pure |
| [GetCapacity](#fn-getcapacity) | pure |
| [GetAccessorySlot](#fn-getaccessoryslot) | pure |
| [GetAccessoryId](#fn-getaccessoryid) | pure |
| [ForcedAddItem](#fn-forcedadditem) | callable |
| [ExtractMenuTabKinds](#fn-extractmenutabkinds) | pure |
| [EquipItem](#fn-equipitem) | callable |
| [DeleteItem](#fn-deleteitem) | callable |
| [CreateSyntheticTabInfo](#fn-createsynthetictabinfo) | callable |
| [CreateShopTabInfo](#fn-createshoptabinfo) | callable |
| [CreateMenuTabInfos](#fn-createmenutabinfos) | callable |
| [CheckItemEquipError](#fn-checkitemequiperror) | callable |
| [ChangeTabInfo](#fn-changetabinfo) | callable |
| [CanTradeItem](#fn-cantradeitem) | callable |
| [CanSynthesizeMenuItem](#fn-cansynthesizemenuitem) | pure |
| [CanSynthesizeItem](#fn-cansynthesizeitem) | pure |
| [CanSelectCarryItems](#fn-canselectcarryitems) | pure |
| [BuyItem](#fn-buyitem) | callable |
| [AllDeleteItem](#fn-alldeleteitem) | callable |
| [AddMIAItem](#fn-addmiaitem) | callable |
| [AddItem](#fn-additem) | callable |

<a id="fn-updatesettingitem"></a>
### UpdateSettingItem

Header line 74 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool UpdateSettingItem(const EMenuItemTabKind Kind, const int32 ID);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updatecursor"></a>
### UpdateCursor

Header line 77 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void UpdateCursor(UPARAM(Ref) FMIAMenuItemTabInfo& Tab, const FMIAMenuItemInfo& WorkItem);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tab` | Input reference (UPARAM Ref) | `FMIAMenuItemTabInfo&` | [FMIAMenuItemTabInfo](MIAMenuItemTabInfo.md) |
| `WorkItem` | Input | `const FMIAMenuItemInfo&` | [FMIAMenuItemInfo](MIAMenuItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updatecarryslot"></a>
### UpdateCarrySlot

Header line 80 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool UpdateCarrySlot(const int32 Slot, const int32 OldSlot);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Slot` | Input | `const int32` | — |
| `OldSlot` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-throwawaycarryitem"></a>
### ThrowAwayCarryItem

Header line 83 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ThrowAwayCarryItem(const int32 Index, const int32 Num);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-synthesizeitem"></a>
### SynthesizeItem

Header line 86 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SynthesizeItem(const FMIASyntheticInfo& Info, const int32 Num);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Info` | Input | `const FMIASyntheticInfo&` | [FMIASyntheticInfo](MIASyntheticInfo.md) |
| `Num` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setworkvalue"></a>
### SetWorkValue

Header line 89 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetWorkValue(const int32 Value);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setrelicexp"></a>
### SetRelicExp

Header line 92 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool SetRelicExp(const int32 Exp);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Exp` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-sellitem"></a>
### SellItem

Header line 95 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool SellItem(const EMenuItemTabKind eKind, const int32 Index, const int32 Num);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `eKind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Index` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-resetworkvalue"></a>
### ResetWorkValue

Header line 98 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ResetWorkValue();
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removecarryitem"></a>
### RemoveCarryItem

Header line 101 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void RemoveCarryItem(const int32 Index);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removeaccessory"></a>
### RemoveAccessory

Header line 104 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void RemoveAccessory(const ECostumePart Part, const int32 Index);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Part` | Input | `const ECostumePart` | [ECostumePart](ECostumePart.md) |
| `Index` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-reflectorthparamater"></a>
### ReflectOrthParamater

Header line 107 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ReflectOrthParamater();
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-newsynthesizecategoryoff"></a>
### NewSynthesizeCategoryOff

Header line 110 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void NewSynthesizeCategoryOff(const ESyntheticCategory Category);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Category` | Input | `const ESyntheticCategory` | [ESyntheticCategory](ESyntheticCategory.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-movecarryitem"></a>
### MoveCarryItem

Header line 113 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void MoveCarryItem(const int32 Index, const int32 Num);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-makesyntheticinfo"></a>
### MakeSyntheticInfo

Header line 116 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
FMIASyntheticInfo MakeSyntheticInfo(const int32 ID);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `FMIASyntheticInfo` | [FMIASyntheticInfo](MIASyntheticInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isthrowawayitem"></a>
### IsThrowAwayItem

Header line 119 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsThrowAwayItem(const FMIAMenuItemInfo& Item) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const FMIAMenuItemInfo&` | [FMIAMenuItemInfo](MIAMenuItemInfo.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isremoveaccessory"></a>
### IsRemoveAccessory

Header line 122 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsRemoveAccessory(const ECostumePart Part, const int32 Index) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Part` | Input | `const ECostumePart` | [ECostumePart](ECostumePart.md) |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isreadytoequip"></a>
### IsReadyToEquip

Header line 125 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsReadyToEquip() const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isnewsynthesizeitem"></a>
### IsNewSynthesizeItem

Header line 128 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsNewSynthesizeItem(const ESyntheticCategory Category, const int32 ID) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Category` | Input | `const ESyntheticCategory` | [ESyntheticCategory](ESyntheticCategory.md) |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isnewedsyntheticcategory"></a>
### IsNewedSyntheticCategory

Header line 131 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsNewedSyntheticCategory(const ESyntheticCategory Category) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Category` | Input | `const ESyntheticCategory` | [ESyntheticCategory](ESyntheticCategory.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isnewedsyntheticall"></a>
### IsNewedSyntheticAll

Header line 134 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsNewedSyntheticAll() const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isnewdisplay"></a>
### IsNewDisplay

Header line 137 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsNewDisplay(const int32 ID) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ismoveitem"></a>
### IsMoveItem

Header line 140 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsMoveItem(const EMenuItemTabKind From, const EMenuItemTabKind Destination, const FMIAMenuItemInfo& Item) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `From` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Destination` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Item` | Input | `const FMIAMenuItemInfo&` | [FMIAMenuItemInfo](MIAMenuItemInfo.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isitemequipcostume"></a>
### IsItemEquipCostume

Header line 143 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsItemEquipCostume(const EMenuItemTabKind Kind, const int32 Index, const ECostumePart Part) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Index` | Input | `const int32` | — |
| `Part` | Input | `const ECostumePart` | [ECostumePart](ECostumePart.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isitemequipcarry"></a>
### IsItemEquipCarry

Header line 146 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsItemEquipCarry(const EMenuItemTabKind Kind, const int32 Index, const int32 Slot) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Index` | Input | `const int32` | — |
| `Slot` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isitemequipaccessory"></a>
### IsItemEquipAccessory

Header line 149 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsItemEquipAccessory(const EMenuItemTabKind Kind, const int32 Index, const ECostumePart Part, const int32 AcceIdx) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Index` | Input | `const int32` | — |
| `Part` | Input | `const ECostumePart` | [ECostumePart](ECostumePart.md) |
| `AcceIdx` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isequipitem"></a>
### IsEquipItem

Header line 152 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool IsEquipItem(const FMIASelectItemInfo& SelInfo, const EMenuItemTabKind Kind, const FMIAMenuItemInfo& Item);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SelInfo` | Input | `const FMIASelectItemInfo&` | [FMIASelectItemInfo](MIASelectItemInfo.md) |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Item` | Input | `const FMIAMenuItemInfo&` | [FMIAMenuItemInfo](MIAMenuItemInfo.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-iscarrythrowaway"></a>
### IsCarryThrowAway

Header line 155 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsCarryThrowAway(const int32 Index) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-iscarryremove"></a>
### IsCarryRemove

Header line 158 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsCarryRemove(const int32 Index) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initnewdisplay"></a>
### InitNewDisplay

Header line 161 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void InitNewDisplay(const EShopKind eKind);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `eKind` | Input | `const EShopKind` | [EShopKind](EShopKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initmovevolume"></a>
### InitMoveVolume

Header line 164 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void InitMoveVolume(const EMenuItemTabKind Kind);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initialize"></a>
### Initialize

Header line 167 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void Initialize(UMIACharacterStatus* InStatus, UObject* InBackPack, const bool bInIsAbys, const bool bInCtlBox, const bool bInCallTent, const bool bInSafeHouse);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InStatus` | Input | `UMIACharacterStatus*` | [UMIACharacterStatus](MIACharacterStatus.md) |
| `InBackPack` | Input | `UObject*` | — |
| `bInIsAbys` | Input | `const bool` | — |
| `bInCtlBox` | Input | `const bool` | — |
| `bInCallTent` | Input | `const bool` | — |
| `bInSafeHouse` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getweight"></a>
### GetWeight

Header line 170 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetWeight(const EMenuItemTabKind Kind) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettradeitemmax"></a>
### GetTradeItemMax

Header line 173 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetTradeItemMax(const EShopActionKind InAct, const FMIAListItem& ListItem, const int32 Storage) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAct` | Input | `const EShopActionKind` | [EShopActionKind](EShopActionKind.md) |
| `ListItem` | Input | `const FMIAListItem&` | [FMIAListItem](MIAListItem.md) |
| `Storage` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettotalnum"></a>
### GetTotalNum

Header line 176 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetTotalNum(const int32 ID) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getthrowawaynummax"></a>
### GetThrowAwayNumMax

Header line 179 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetThrowAwayNumMax(const FMIAItem& Item) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const FMIAItem&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettargetitem"></a>
### GetTargetItem

Header line 182 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIAItem GetTargetItem(const ESelectItemKind Kind, const int32 Index, const int32 SlotIdx) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const ESelectItemKind` | [ESelectItemKind](ESelectItemKind.md) |
| `Index` | Input | `const int32` | — |
| `SlotIdx` | Input | `const int32` | — |
| Return value | Output | `FMIAItem` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsyntheticerror"></a>
### GetSyntheticError

Header line 185 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetSyntheticError(const int32 ID);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsyntheticcategoryindex"></a>
### GetSyntheticCategoryIndex

Header line 188 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetSyntheticCategoryIndex(const ESyntheticCategory InCategory) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InCategory` | Input | `const ESyntheticCategory` | [ESyntheticCategory](ESyntheticCategory.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsyntheticcategory"></a>
### GetSyntheticCategory

Header line 191 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
ESyntheticCategory GetSyntheticCategory(const int32 Index) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `ESyntheticCategory` | [ESyntheticCategory](ESyntheticCategory.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsynthesizeitemmax"></a>
### GetSynthesizeItemMax

Header line 194 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetSynthesizeItemMax(const int32 ID);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsynthesizebackpackweight"></a>
### GetSynthesizeBackpackWeight

Header line 197 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetSynthesizeBackpackWeight(const FMIASyntheticInfo& Info, const int32 Num) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Info` | Input | `const FMIASyntheticInfo&` | [FMIASyntheticInfo](MIASyntheticInfo.md) |
| `Num` | Input | `const int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getstoragenum"></a>
### GetStorageNum

Header line 200 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetStorageNum(const int32 ID) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getoriginequipcostume"></a>
### GetOriginEquipCostume

Header line 203 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIAEquipCostume GetOriginEquipCostume() const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmovevolume"></a>
### GetMoveVolume

Header line 206 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetMoveVolume(const EMenuItemTabKind Kind, const EItemListMenuSubProcess Process, const int32 ID, const int32 Num, const int32 Work) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Process` | Input | `const EItemListMenuSubProcess` | [EItemListMenuSubProcess](EItemListMenuSubProcess.md) |
| `ID` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| `Work` | Input | `const int32` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmoveitemmax"></a>
### GetMoveItemMax

Header line 209 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetMoveItemMax(const EMenuItemTabKind Kind, const FMIAItem& Item) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Item` | Input | `const FMIAItem&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmiaitem"></a>
### GetMIAItem

Header line 212 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIAItem GetMIAItem(const EMenuItemTabKind Kind, const int32 Index) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Index` | Input | `const int32` | — |
| Return value | Output | `FMIAItem` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmaxcapacity"></a>
### GetMaxCapacity

Header line 215 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetMaxCapacity(const EMenuItemTabKind eKind) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `eKind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlimitweight"></a>
### GetLimitWeight

Header line 218 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetLimitWeight(const EMenuItemTabKind Kind) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitems"></a>
### GetItems

Header line 221 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
TArray<FMIAMenuItemInfo> GetItems(const EMenuItemTabKind Kind, const TArray<uint8>& NewRefineBits, const bool bExcludeEquip);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `NewRefineBits` | Input | `const TArray<uint8>&` | — |
| `bExcludeEquip` | Input | `const bool` | — |
| Return value | Output | `TArray<FMIAMenuItemInfo>` | [FMIAMenuItemInfo](MIAMenuItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemlistmenuinfo"></a>
### GetItemListMenuInfo

Header line 224 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetItemListMenuInfo(const EMenuItemTabKind Kind, const int32 Index, TArray<EItemListMenuSubProcess>& Processes, int32& SelectBit);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Index` | Input | `const int32` | — |
| `Processes` | Output reference | `TArray<EItemListMenuSubProcess>&` | [EItemListMenuSubProcess](EItemListMenuSubProcess.md) |
| `SelectBit` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemequipkind"></a>
### GetItemEquipKind

Header line 227 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
EItemEquipKind GetItemEquipKind(const int32 ID) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `EItemEquipKind` | [EItemEquipKind](EItemEquipKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitem"></a>
### GetItem

Header line 230 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIAMenuItemInfo GetItem(const EMenuItemTabKind Kind, const int32 Index) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Index` | Input | `const int32` | — |
| Return value | Output | `FMIAMenuItemInfo` | [FMIAMenuItemInfo](MIAMenuItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getequipitemid"></a>
### GetEquipItemId

Header line 233 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetEquipItemId(const int32 Index) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getequipitem"></a>
### GetEquipItem

Header line 236 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIAItem GetEquipItem(const int32 Index) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `FMIAItem` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getequipdetail"></a>
### GetEquipDetail

Header line 239 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetEquipDetail(const FMIAMenuItemInfo& InItem, EItemEquipKind& EquipKind, int32& Index);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InItem` | Input | `const FMIAMenuItemInfo&` | [FMIAMenuItemInfo](MIAMenuItemInfo.md) |
| `EquipKind` | Output reference | `EItemEquipKind&` | [EItemEquipKind](EItemEquipKind.md) |
| `Index` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getequipcostumeinfo"></a>
### GetEquipCostumeInfo

Header line 242 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetEquipCostumeInfo(const ECostumePart Part, int32& ItemId, TArray<int32>& AccId);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Part` | Input | `const ECostumePart` | [ECostumePart](ECostumePart.md) |
| `ItemId` | Output reference | `int32&` | — |
| `AccId` | Output reference | `TArray<int32>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getequipcostumeid"></a>
### GetEquipCostumeId

Header line 245 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetEquipCostumeId(const ECostumePart Part) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Part` | Input | `const ECostumePart` | [ECostumePart](ECostumePart.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getequipcostume"></a>
### GetEquipCostume

Header line 248 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FMIAEquipCostume GetEquipCostume() const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcostumepartfromid"></a>
### GetCostumePartFromId

Header line 251 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
ECostumePart GetCostumePartFromId(const int32 ID) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `ECostumePart` | [ECostumePart](ECostumePart.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getchangecostumeselectbit"></a>
### GetChangeCostumeSelectBit

Header line 254 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetChangeCostumeSelectBit() const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcarrythrowawaymax"></a>
### GetCarryThrowAwayMax

Header line 257 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetCarryThrowAwayMax(const int32 ItemId) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcarrymovemax"></a>
### GetCarryMoveMax

Header line 260 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetCarryMoveMax(const int32 ItemId) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcapacity"></a>
### GetCapacity

Header line 263 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetCapacity(const EMenuItemTabKind eKind) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `eKind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getaccessoryslot"></a>
### GetAccessorySlot

Header line 266 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
TArray<int32> GetAccessorySlot(const ECostumePart Part) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Part` | Input | `const ECostumePart` | [ECostumePart](ECostumePart.md) |
| Return value | Output | `TArray<int32>` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getaccessoryid"></a>
### GetAccessoryId

Header line 269 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetAccessoryId(const ECostumePart Part, const int32 Index) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Part` | Input | `const ECostumePart` | [ECostumePart](ECostumePart.md) |
| `Index` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-forcedadditem"></a>
### ForcedAddItem

Header line 272 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool ForcedAddItem(const EMenuItemTabKind Kind, const FMIAItem& InItem);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `InItem` | Input | `const FMIAItem&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-extractmenutabkinds"></a>
### ExtractMenuTabKinds

Header line 275 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
TArray<EMenuItemTabKind> ExtractMenuTabKinds(const TArray<FMIAMenuItemTabInfo>& Tabs) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tabs` | Input | `const TArray<FMIAMenuItemTabInfo>&` | [FMIAMenuItemTabInfo](MIAMenuItemTabInfo.md) |
| Return value | Output | `TArray<EMenuItemTabKind>` | [EMenuItemTabKind](EMenuItemTabKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-equipitem"></a>
### EquipItem

Header line 278 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void EquipItem(const FMIASelectItemInfo& SelInfo, const EMenuItemTabKind Kind, const int32 Index, const int32 Num, int32& OldSlot, bool& bDelResize);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SelInfo` | Input | `const FMIASelectItemInfo&` | [FMIASelectItemInfo](MIASelectItemInfo.md) |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Index` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| `OldSlot` | Output reference | `int32&` | — |
| `bDelResize` | Output reference | `bool&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-deleteitem"></a>
### DeleteItem

Header line 281 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool DeleteItem(const EMenuItemTabKind Kind, const int32 Index, const int32 Num);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Index` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-createsynthetictabinfo"></a>
### CreateSyntheticTabInfo

Header line 284 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
TArray<FSimpleTabInfo> CreateSyntheticTabInfo(UObject* Owner, const int32 InPageSize);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Owner` | Input | `UObject*` | — |
| `InPageSize` | Input | `const int32` | — |
| Return value | Output | `TArray<FSimpleTabInfo>` | [FSimpleTabInfo](SimpleTabInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-createshoptabinfo"></a>
### CreateShopTabInfo

Header line 287 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
TArray<FMIAMenuItemTabInfo> CreateShopTabInfo(UObject* Owner, const TArray<uint8>& InRefBits, const int32 InLineSize, const int32 InPageSize, const int32 InKind);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Owner` | Input | `UObject*` | — |
| `InRefBits` | Input | `const TArray<uint8>&` | — |
| `InLineSize` | Input | `const int32` | — |
| `InPageSize` | Input | `const int32` | — |
| `InKind` | Input | `const int32` | — |
| Return value | Output | `TArray<FMIAMenuItemTabInfo>` | [FMIAMenuItemTabInfo](MIAMenuItemTabInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-createmenutabinfos"></a>
### CreateMenuTabInfos

Header line 290 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
TArray<FMIAMenuItemTabInfo> CreateMenuTabInfos(UObject* Owner, const TArray<uint8>& InRefBits, const int32 InLineSize, const int32 InPageSize, const bool bIsSelect, const ESelectItemKind InSelKind);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Owner` | Input | `UObject*` | — |
| `InRefBits` | Input | `const TArray<uint8>&` | — |
| `InLineSize` | Input | `const int32` | — |
| `InPageSize` | Input | `const int32` | — |
| `bIsSelect` | Input | `const bool` | — |
| `InSelKind` | Input | `const ESelectItemKind` | [ESelectItemKind](ESelectItemKind.md) |
| Return value | Output | `TArray<FMIAMenuItemTabInfo>` | [FMIAMenuItemTabInfo](MIAMenuItemTabInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkitemequiperror"></a>
### CheckItemEquipError

Header line 293 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
int32 CheckItemEquipError(const EMenuItemTabKind Kind, const int32 Index);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Index` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changetabinfo"></a>
### ChangeTabInfo

Header line 296 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ChangeTabInfo(UPARAM(Ref) FMIAMenuItemTabInfo& Tab, const TArray<uint8>& NewRefineBits, const bool IsResize);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Tab` | Input reference (UPARAM Ref) | `FMIAMenuItemTabInfo&` | [FMIAMenuItemTabInfo](MIAMenuItemTabInfo.md) |
| `NewRefineBits` | Input | `const TArray<uint8>&` | — |
| `IsResize` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cantradeitem"></a>
### CanTradeItem

Header line 299 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool CanTradeItem(const EShopActionKind InAct, const FMIAMenuItemInfo& Item, const int32 Storage);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAct` | Input | `const EShopActionKind` | [EShopActionKind](EShopActionKind.md) |
| `Item` | Input | `const FMIAMenuItemInfo&` | [FMIAMenuItemInfo](MIAMenuItemInfo.md) |
| `Storage` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cansynthesizemenuitem"></a>
### CanSynthesizeMenuItem

Header line 302 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanSynthesizeMenuItem(const int32 ID) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cansynthesizeitem"></a>
### CanSynthesizeItem

Header line 305 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanSynthesizeItem(const ESyntheticCategory Category, const int32 ID) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Category` | Input | `const ESyntheticCategory` | [ESyntheticCategory](ESyntheticCategory.md) |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canselectcarryitems"></a>
### CanSelectCarryItems

Header line 308 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 CanSelectCarryItems(const EMenuItemTabKind Kind, const int32 Index) const;
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `Index` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-buyitem"></a>
### BuyItem

Header line 311 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void BuyItem(const int32 ID, const int32 Num, const int32 Storage);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| `Storage` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-alldeleteitem"></a>
### AllDeleteItem

Header line 314 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void AllDeleteItem(const EMenuItemTabKind Kind);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addmiaitem"></a>
### AddMIAItem

Header line 317 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool AddMIAItem(const EMenuItemTabKind Kind, const FMIAItem& InItem);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `InItem` | Input | `const FMIAItem&` | [FMIAItem](MIAItem.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-additem"></a>
### AddItem

Header line 320 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool AddItem(const EMenuItemTabKind Kind, const int32 ID, const int32 Num, const int32 Value);
```

**Target:** a live `UMIAMenuItemListInfomation` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const EMenuItemTabKind` | [EMenuItemTabKind](EMenuItemTabKind.md) |
| `ID` | Input | `const int32` | — |
| `Num` | Input | `const int32` | — |
| `Value` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Status

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<UMIACharacterStatus> Status;
```

Connected types: [UMIACharacterStatus](MIACharacterStatus.md).

### Rucksack

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<UObject> Rucksack;
```

### bIsAbys

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsAbys;
```

### bCtlBox

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCtlBox;
```

### bSafeHouse

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSafeHouse;
```

### WorkValue

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WorkValue;
```

### RefineBits

Header line 49 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> RefineBits;
```

### RefineKind

Header line 52 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EItemRefineKind RefineKind;
```

Connected types: [EItemRefineKind](EItemRefineKind.md).

### SortKind

Header line 55 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EItemSortKind SortKind;
```

Connected types: [EItemSortKind](EItemSortKind.md).

### SortOrder

Header line 58 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EItemSortOrder SortOrder;
```

Connected types: [EItemSortOrder](EItemSortOrder.md).

### SubRefine

Header line 61 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EItemRefineKind SubRefine;
```

Connected types: [EItemRefineKind](EItemRefineKind.md).

### SyntheticCategories

Header line 65 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<ESyntheticCategory> SyntheticCategories;
```

Connected types: [ESyntheticCategory](ESyntheticCategory.md).

### ItemDisplayFlags

Header line 68 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> ItemDisplayFlags;
```
