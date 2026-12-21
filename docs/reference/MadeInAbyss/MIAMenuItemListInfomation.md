# UMIAMenuItemListInfomation

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores menu item list infomation information used by game systems.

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


<!-- auto-summary:methods:UpdateSettingItem -->

> **Summary.** Updates setting item.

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


<!-- auto-summary:methods:UpdateCursor -->

> **Summary.** Updates cursor.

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


<!-- auto-summary:methods:UpdateCarrySlot -->

> **Summary.** Updates carry slot.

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


<!-- auto-summary:methods:ThrowAwayCarryItem -->

> **Summary.** Handles throw away carry item.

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


<!-- auto-summary:methods:SynthesizeItem -->

> **Summary.** Handles synthesize item.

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


<!-- auto-summary:methods:SetWorkValue -->

> **Summary.** Sets work value.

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


<!-- auto-summary:methods:SetRelicExp -->

> **Summary.** Sets relic exp.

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


<!-- auto-summary:methods:SellItem -->

> **Summary.** Handles sell item.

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


<!-- auto-summary:methods:ResetWorkValue -->

> **Summary.** Resets work value.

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


<!-- auto-summary:methods:RemoveCarryItem -->

> **Summary.** Removes carry item.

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


<!-- auto-summary:methods:RemoveAccessory -->

> **Summary.** Removes accessory.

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


<!-- auto-summary:methods:ReflectOrthParamater -->

> **Summary.** Handles reflect orth paramater.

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


<!-- auto-summary:methods:NewSynthesizeCategoryOff -->

> **Summary.** Handles new synthesize category off.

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


<!-- auto-summary:methods:MoveCarryItem -->

> **Summary.** Decrements the carry item, refreshes equipment, and re-creates a default-work item for the box.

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


<!-- auto-summary:methods:MakeSyntheticInfo -->

> **Summary.** Builds synthetic info.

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


<!-- auto-summary:methods:IsThrowAwayItem -->

> **Summary.** Protects reserved accessories and the final equipped garment.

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


<!-- auto-summary:methods:IsRemoveAccessory -->

> **Summary.** Checks whether an accessory occupies the requested slot.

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


<!-- auto-summary:methods:IsReadyToEquip -->

> **Summary.** Checks whether the player can equip an item in the current world state.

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


<!-- auto-summary:methods:IsNewSynthesizeItem -->

> **Summary.** Checks whether the synthesis entry is marked new.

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


<!-- auto-summary:methods:IsNewedSyntheticCategory -->

> **Summary.** Checks whether the record is marked new synthetic category.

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


<!-- auto-summary:methods:IsNewedSyntheticAll -->

> **Summary.** Checks whether the record is marked new synthetic all.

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


<!-- auto-summary:methods:IsNewDisplay -->

> **Summary.** Checks whether the item’s new-display flag is set.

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


<!-- auto-summary:methods:IsMoveItem -->

> **Summary.** Box-to-pack rejects backpacks.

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


<!-- auto-summary:methods:IsItemEquipCostume -->

> **Summary.** Always returns true.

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


<!-- auto-summary:methods:IsItemEquipCarry -->

> **Summary.** Checks whether the selected carried item matches the requested equipment slot.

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


<!-- auto-summary:methods:IsItemEquipAccessory -->

> **Summary.** Always returns true.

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


<!-- auto-summary:methods:IsEquipItem -->

> **Summary.** Checks whether the selected item can be equipped in the requested slot.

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


<!-- auto-summary:methods:IsCarryThrowAway -->

> **Summary.** Checks whether a carried item can be discarded and is not important.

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


<!-- auto-summary:methods:IsCarryRemove -->

> **Summary.** Checks whether the selected carried item can be removed.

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


<!-- auto-summary:methods:InitNewDisplay -->

> **Summary.** Initializes new display.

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


<!-- auto-summary:methods:InitMoveVolume -->

> **Summary.** Initializes move volume.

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


<!-- auto-summary:methods:Initialize -->

> **Summary.** Initializes the menu item list infomation state.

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


<!-- auto-summary:methods:GetWeight -->

> **Summary.** Writes the kind.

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


<!-- auto-summary:methods:GetTradeItemMax -->

> **Summary.** Returns trade item max.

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


<!-- auto-summary:methods:GetTotalNum -->

> **Summary.** Returns total num.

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


<!-- auto-summary:methods:GetThrowAwayNumMax -->

> **Summary.** Returns throw away num max.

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


<!-- auto-summary:methods:GetTargetItem -->

> **Summary.** Writes the kind, kind, kind.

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


<!-- auto-summary:methods:GetSyntheticError -->

> **Summary.** Writes the information.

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


<!-- auto-summary:methods:GetSyntheticCategoryIndex -->

> **Summary.** Returns synthetic category index.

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


<!-- auto-summary:methods:GetSyntheticCategory -->

> **Summary.** Returns synthetic category.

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


<!-- auto-summary:methods:GetSynthesizeItemMax -->

> **Summary.** Returns synthesize item max.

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


<!-- auto-summary:methods:GetSynthesizeBackpackWeight -->

> **Summary.** Returns weight.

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


<!-- auto-summary:methods:GetStorageNum -->

> **Summary.** Returns storage num.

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


<!-- auto-summary:methods:GetOriginEquipCostume -->

> **Summary.** Copies both original arrays without substituting the current backpack.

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


<!-- auto-summary:methods:GetMoveVolume -->

> **Summary.** Writes the kind, kind.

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


<!-- auto-summary:methods:GetMoveItemMax -->

> **Summary.** Writes the kind.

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


<!-- auto-summary:methods:GetMIAItem -->

> **Summary.** The conversion helper carries ID, entire count, work and native equipment reservation.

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


<!-- auto-summary:methods:GetMaxCapacity -->

> **Summary.** Returns max capacity.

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


<!-- auto-summary:methods:GetLimitWeight -->

> **Summary.** Returns limit weight.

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


<!-- auto-summary:methods:GetItems -->

> **Summary.** Applies SubRefine first, then ORs the selected refine mask.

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


<!-- auto-summary:methods:GetItemListMenuInfo -->

> **Summary.** Writes the kind.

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


<!-- auto-summary:methods:GetItemEquipKind -->

> **Summary.** Writes the kind.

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


<!-- auto-summary:methods:GetItem -->

> **Summary.** Writes the index, kind, kind.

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


<!-- auto-summary:methods:GetEquipItemId -->

> **Summary.** Returns equip item id.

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


<!-- auto-summary:methods:GetEquipItem -->

> **Summary.** Returns equip item.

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


<!-- auto-summary:methods:GetEquipDetail -->

> **Summary.** Writes the index, kind, kind.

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


<!-- auto-summary:methods:GetEquipCostumeInfo -->

> **Summary.** Writes the index.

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


<!-- auto-summary:methods:GetEquipCostumeId -->

> **Summary.** Uses the unmodified costume array from current status or game data.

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


<!-- auto-summary:methods:GetEquipCostume -->

> **Summary.** Returns out.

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


<!-- auto-summary:methods:GetCostumePartFromId -->

> **Summary.** Writes the kind.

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


<!-- auto-summary:methods:GetChangeCostumeSelectBit -->

> **Summary.** Returns change costume select bit.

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


<!-- auto-summary:methods:GetCarryThrowAwayMax -->

> **Summary.** Returns carry throw away max.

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


<!-- auto-summary:methods:GetCarryMoveMax -->

> **Summary.** Limits the query to 99 units and counts available partial and new stacks.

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


<!-- auto-summary:methods:GetCapacity -->

> **Summary.** Returns capacity.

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


<!-- auto-summary:methods:GetAccessorySlot -->

> **Summary.** Writes the index.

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


<!-- auto-summary:methods:GetAccessoryId -->

> **Summary.** Writes the index.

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


<!-- auto-summary:methods:ForcedAddItem -->

> **Summary.** Retains incoming work and reservation values when appending.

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


<!-- auto-summary:methods:ExtractMenuTabKinds -->

> **Summary.** Handles extract menu tab kinds.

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


<!-- auto-summary:methods:EquipItem -->

> **Summary.** Handles equip item.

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


<!-- auto-summary:methods:DeleteItem -->

> **Summary.** Deletes item.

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


<!-- auto-summary:methods:CreateSyntheticTabInfo -->

> **Summary.** Creates synthetic tab info.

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


<!-- auto-summary:methods:CreateShopTabInfo -->

> **Summary.** Creates shop tab info.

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


<!-- auto-summary:methods:CreateMenuTabInfos -->

> **Summary.** Creates menu tab infos.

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


<!-- auto-summary:methods:CheckItemEquipError -->

> **Summary.** Checks item equip error.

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


<!-- auto-summary:methods:ChangeTabInfo -->

> **Summary.** Changes tab info.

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


<!-- auto-summary:methods:CanTradeItem -->

> **Summary.** Checks whether trade item is allowed.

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


<!-- auto-summary:methods:CanSynthesizeMenuItem -->

> **Summary.** Checks whether synthesize menu item is allowed.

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


<!-- auto-summary:methods:CanSynthesizeItem -->

> **Summary.** Checks whether synthesize item is allowed.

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


<!-- auto-summary:methods:CanSelectCarryItems -->

> **Summary.** Checks whether select carry items is allowed.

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


<!-- auto-summary:methods:BuyItem -->

> **Summary.** Handles buy item.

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


<!-- auto-summary:methods:AllDeleteItem -->

> **Summary.** Only tabs 0 and 2 clear.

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


<!-- auto-summary:methods:AddMIAItem -->

> **Summary.** Adds mia item.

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


<!-- auto-summary:methods:AddItem -->

> **Summary.** The scalar add returns true when no new slot was created.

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


<!-- auto-summary:fields:Status -->

> **Summary.** Reference to the status object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<UMIACharacterStatus> Status;
```

Connected types: [UMIACharacterStatus](MIACharacterStatus.md).

### Rucksack


<!-- auto-summary:fields:Rucksack -->

> **Summary.** Reference to the rucksack object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TWeakObjectPtr<UObject> Rucksack;
```

### bIsAbys


<!-- auto-summary:fields:bIsAbys -->

> **Summary.** Indicates whether the object is marked abys.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsAbys;
```

### bCtlBox


<!-- auto-summary:fields:bCtlBox -->

> **Summary.** Boolean flag for ctl box.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCtlBox;
```

### bSafeHouse


<!-- auto-summary:fields:bSafeHouse -->

> **Summary.** Boolean flag for safe house.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSafeHouse;
```

### WorkValue


<!-- auto-summary:fields:WorkValue -->

> **Summary.** Numeric value for work value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 WorkValue;
```

### RefineBits


<!-- auto-summary:fields:RefineBits -->

> **Summary.** Collection of refine bits values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> RefineBits;
```

### RefineKind


<!-- auto-summary:fields:RefineKind -->

> **Summary.** Category or mode used for refine kind.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EItemRefineKind RefineKind;
```

Connected types: [EItemRefineKind](EItemRefineKind.md).

### SortKind


<!-- auto-summary:fields:SortKind -->

> **Summary.** Category or mode used for sort kind.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EItemSortKind SortKind;
```

Connected types: [EItemSortKind](EItemSortKind.md).

### SortOrder


<!-- auto-summary:fields:SortOrder -->

> **Summary.** Category or mode used for sort order.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EItemSortOrder SortOrder;
```

Connected types: [EItemSortOrder](EItemSortOrder.md).

### SubRefine


<!-- auto-summary:fields:SubRefine -->

> **Summary.** Category or mode used for sub refine.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EItemRefineKind SubRefine;
```

Connected types: [EItemRefineKind](EItemRefineKind.md).

### SyntheticCategories


<!-- auto-summary:fields:SyntheticCategories -->

> **Summary.** Collection of synthetic categories values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<ESyntheticCategory> SyntheticCategories;
```

Connected types: [ESyntheticCategory](ESyntheticCategory.md).

### ItemDisplayFlags


<!-- auto-summary:fields:ItemDisplayFlags -->

> **Summary.** Collection of item display flags values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<uint8> ItemDisplayFlags;
```
