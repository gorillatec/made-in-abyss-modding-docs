# UMIACharacterStatus

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Tracks character health, status effects, attributes, equipment, and selected items.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACharacterStatus">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIACharacterStatus : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UseSelectWeapon](#fn-useselectweapon) | callable |
| [UseSelectOthers](#fn-useselectothers) | callable |
| [UseSelectItem](#fn-useselectitem) | callable |
| [UseSelectBullet](#fn-useselectbullet) | callable |
| [UseItemByKind](#fn-useitembykind) | callable |
| [UseItemById](#fn-useitembyid) | callable |
| [UpdateSelectItemInfoWhenAdding](#fn-updateselectiteminfowhenadding) | callable |
| [UpdateSelectItemInfo](#fn-updateselectiteminfo) | callable |
| [UpdateRisingLoadLocation](#fn-updaterisingloadlocation) | callable |
| [UpdateOrthParamater](#fn-updateorthparamater) | callable |
| [UpdateEquipItemRemove](#fn-updateequipitemremove) | callable |
| [UpdateCarrySlot](#fn-updatecarryslot) | callable |
| [UpdateAllSettingItemList](#fn-updateallsettingitemlist) | callable |
| [UpdateAcquiredSkill](#fn-updateacquiredskill) | callable |
| [UpdateAccessoryParamater](#fn-updateaccessoryparamater) | callable |
| [SwapRingIndex](#fn-swapringindex) | callable |
| [StatusTick](#fn-statustick) | callable |
| [SetTimeLifeDecrease](#fn-settimelifedecrease) | callable |
| [SetSubtractionMotion](#fn-setsubtractionmotion) | callable |
| [SetStaminaPenalty](#fn-setstaminapenalty) | callable |
| [SetShortcut](#fn-setshortcut) | callable |
| [SetSettingIndex](#fn-setsettingindex) | callable |
| [SetRisingLoadOccurTime](#fn-setrisingloadoccurtime) | callable |
| [SetRisingLoadDecreaseRate](#fn-setrisingloaddecreaserate) | callable |
| [SetRecoveryStamina](#fn-setrecoverystamina) | callable |
| [SetOrthParameter](#fn-setorthparameter) | callable |
| [SetLimitFunction](#fn-setlimitfunction) | callable |
| [SetEmptyEquipSlot](#fn-setemptyequipslot) | callable |
| [SetDamage](#fn-setdamage) | callable |
| [SelectRingPoint](#fn-selectringpoint) | callable |
| [ResetRisingLoadTimer](#fn-resetrisingloadtimer) | callable |
| [RecoverySubGauge](#fn-recoverysubgauge) | callable |
| [RecoveryLife](#fn-recoverylife) | callable |
| [RecoveryItem](#fn-recoveryitem) | callable |
| [OnChangeAbnormalState](#fn-onchangeabnormalstate) | callable |
| [IsSetBackpackComponent](#fn-issetbackpackcomponent) | pure |
| [IsRisingLoad](#fn-isrisingload) | pure |
| [InitializeRisingLoadLocation](#fn-initializerisingloadlocation) | callable |
| [Initialize](#fn-initialize) | callable |
| [GetWeaponSkillEffectValue](#fn-getweaponskilleffectvalue) | pure |
| [GetSubGaugeValue](#fn-getsubgaugevalue) | pure |
| [GetSubGaugeRate](#fn-getsubgaugerate) | pure |
| [GetStatusInfo](#fn-getstatusinfo) | pure |
| [GetStaminaRecoveryRemainingTime](#fn-getstaminarecoveryremainingtime) | pure |
| [GetSkillRank](#fn-getskillrank) | pure |
| [GetSkillNewEffectValue](#fn-getskillneweffectvalue) | pure |
| [GetSkillEffectValue](#fn-getskilleffectvalue) | pure |
| [GetShortcutInfo](#fn-getshortcutinfo) | callable |
| [GetShortcutIndex](#fn-getshortcutindex) | callable |
| [GetShortcutId](#fn-getshortcutid) | callable |
| [GetSettingIndex](#fn-getsettingindex) | callable |
| [GetSelectWeapon](#fn-getselectweapon) | callable |
| [GetSelectOthers](#fn-getselectothers) | callable |
| [GetRisingLoadInfoToString](#fn-getrisingloadinfotostring) | pure |
| [GetRecoveryInfo](#fn-getrecoveryinfo) | pure |
| [GetOffensivePower](#fn-getoffensivepower) | pure |
| [GetMaxStamina](#fn-getmaxstamina) | pure |
| [GetMaxLife](#fn-getmaxlife) | pure |
| [GetLimitFuncBit](#fn-getlimitfuncbit) | pure |
| [GetItemRingMenuInfo](#fn-getitemringmenuinfo) | callable |
| [GetItemIdByKind](#fn-getitemidbykind) | callable |
| [GetEquipCostumeInfo](#fn-getequipcostumeinfo) | callable |
| [GetDefensePower](#fn-getdefensepower) | pure |
| [GetAttackFactor](#fn-getattackfactor) | pure |
| [ForcedRecoveryStatus](#fn-forcedrecoverystatus) | callable |
| [DecSubGauge](#fn-decsubgauge) | callable |
| [DecSelectWeaponDurable](#fn-decselectweapondurable) | callable |
| [DecFastTravel](#fn-decfasttravel) | callable |
| [Conv_CharaStatusToString](#fn-conv_charastatustostring) | pure |
| [ChangeSelectItemToFirstValidItem](#fn-changeselectitemtofirstvaliditem) | callable |
| [ChangeSelectItemByKind](#fn-changeselectitembykind) | callable |
| [ChangeSelectItemById](#fn-changeselectitembyid) | callable |
| [ChangeSelectBullet](#fn-changeselectbullet) | callable |
| [CanUseShortcut](#fn-canuseshortcut) | callable |
| [CanUseRingItemByKind](#fn-canuseringitembykind) | pure |
| [CanUseRingItemById](#fn-canuseringitembyid) | pure |
| [CanSelectActionMenu](#fn-canselectactionmenu) | pure |
| [CanRecoveryItem](#fn-canrecoveryitem) | pure |
| [AddExplorerExp](#fn-addexplorerexp) | callable |
| [ActivateShortcut](#fn-activateshortcut) | callable |

<a id="fn-useselectweapon"></a>
### UseSelectWeapon


<!-- auto-summary:methods:UseSelectWeapon -->

> **Summary.** Dispatches to the bag interface.

```cpp
UFUNCTION(BlueprintCallable)
bool UseSelectWeapon();
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-useselectothers"></a>
### UseSelectOthers


<!-- auto-summary:methods:UseSelectOthers -->

> **Summary.** Dispatches to the bag interface.

```cpp
UFUNCTION(BlueprintCallable)
bool UseSelectOthers();
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-useselectitem"></a>
### UseSelectItem


<!-- auto-summary:methods:UseSelectItem -->

> **Summary.** Dispatches to the bag interface.

```cpp
UFUNCTION(BlueprintCallable)
bool UseSelectItem();
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-useselectbullet"></a>
### UseSelectBullet


<!-- auto-summary:methods:UseSelectBullet -->

> **Summary.** Dispatches to the bag interface.

```cpp
UFUNCTION(BlueprintCallable)
bool UseSelectBullet();
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-useitembykind"></a>
### UseItemByKind


<!-- auto-summary:methods:UseItemByKind -->

> **Summary.** Dispatches to the bag interface.

```cpp
UFUNCTION(BlueprintCallable)
bool UseItemByKind(const EItemKind InKind);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-useitembyid"></a>
### UseItemById


<!-- auto-summary:methods:UseItemById -->

> **Summary.** Dispatches to the bag interface.

```cpp
UFUNCTION(BlueprintCallable)
bool UseItemById(const int32 ItemId, bool bRuck);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| `bRuck` | Input | `bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updateselectiteminfowhenadding"></a>
### UpdateSelectItemInfoWhenAdding


<!-- auto-summary:methods:UpdateSelectItemInfoWhenAdding -->

> **Summary.** Updates select item information when adding from current game state.

```cpp
UFUNCTION(BlueprintCallable)
bool UpdateSelectItemInfoWhenAdding(const int32 ItemId);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updateselectiteminfo"></a>
### UpdateSelectItemInfo


<!-- auto-summary:methods:UpdateSelectItemInfo -->

> **Summary.** Updates select item information from current game state.

```cpp
UFUNCTION(BlueprintCallable)
bool UpdateSelectItemInfo(const int32 ItemId, const bool bUpdateEquip);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| `bUpdateEquip` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updaterisingloadlocation"></a>
### UpdateRisingLoadLocation


<!-- auto-summary:methods:UpdateRisingLoadLocation -->

> **Summary.** Use SetPreviewLoadFloor to supply the current floor until the native initialization path is available.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateRisingLoadLocation(const FVector InLocation, const float InModifier);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InLocation` | Input | `const FVector` | — |
| `InModifier` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updateorthparamater"></a>
### UpdateOrthParamater


<!-- auto-summary:methods:UpdateOrthParamater -->

> **Summary.** Updates orth paramater.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateOrthParamater(const FMIACharacterAttribute& InAttribute);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAttribute` | Input | `const FMIACharacterAttribute&` | [FMIACharacterAttribute](MIACharacterAttribute.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updateequipitemremove"></a>
### UpdateEquipItemRemove


<!-- auto-summary:methods:UpdateEquipItemRemove -->

> **Summary.** Updates equip item remove from current game state.

```cpp
UFUNCTION(BlueprintCallable)
bool UpdateEquipItemRemove(const int32 Index);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updatecarryslot"></a>
### UpdateCarrySlot


<!-- auto-summary:methods:UpdateCarrySlot -->

> **Summary.** Updates carry slot from current game state.

```cpp
UFUNCTION(BlueprintCallable)
bool UpdateCarrySlot(const int32 Slot, const int32 OldSlot);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Slot` | Input | `const int32` | — |
| `OldSlot` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updateallsettingitemlist"></a>
### UpdateAllSettingItemList


<!-- auto-summary:methods:UpdateAllSettingItemList -->

> **Summary.** Updates all setting item list.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateAllSettingItemList();
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updateacquiredskill"></a>
### UpdateAcquiredSkill


<!-- auto-summary:methods:UpdateAcquiredSkill -->

> **Summary.** Refreshes satiety.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateAcquiredSkill();
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updateaccessoryparamater"></a>
### UpdateAccessoryParamater


<!-- auto-summary:methods:UpdateAccessoryParamater -->

> **Summary.** Additive life bonus, multiplicative satiety and stamina suppression, unchanged life bonus skips gauge broadcasts.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateAccessoryParamater();
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-swapringindex"></a>
### SwapRingIndex


<!-- auto-summary:methods:SwapRingIndex -->

> **Summary.** Performs swap ring index using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void SwapRingIndex(const int32 Origin, const int32 Target);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Origin` | Input | `const int32` | — |
| `Target` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-statustick"></a>
### StatusTick


<!-- auto-summary:methods:StatusTick -->

> **Summary.** Uses SDK inventory and load-floor context.

```cpp
UFUNCTION(BlueprintCallable)
void StatusTick(const float deltaTime);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-settimelifedecrease"></a>
### SetTimeLifeDecrease


<!-- auto-summary:methods:SetTimeLifeDecrease -->

> **Summary.** Returns a signed delta.

```cpp
UFUNCTION(BlueprintCallable)
float SetTimeLifeDecrease(const float deltaTime, const bool bUpdateLife);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `const float` | — |
| `bUpdateLife` | Input | `const bool` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setsubtractionmotion"></a>
### SetSubtractionMotion


<!-- auto-summary:methods:SetSubtractionMotion -->

> **Summary.** Triggered motions subtract immediately unless exported.

```cpp
UFUNCTION(BlueprintCallable)
void SetSubtractionMotion(const ESubtractionMotionKind Motion, const float Rate, const bool bExport);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Motion` | Input | `const ESubtractionMotionKind` | [ESubtractionMotionKind](ESubtractionMotionKind.md) |
| `Rate` | Input | `const float` | — |
| `bExport` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setstaminapenalty"></a>
### SetStaminaPenalty


<!-- auto-summary:methods:SetStaminaPenalty -->

> **Summary.** Sets or updates stamina penalty.

```cpp
UFUNCTION(BlueprintCallable)
void SetStaminaPenalty(const bool bFlag);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setshortcut"></a>
### SetShortcut


<!-- auto-summary:methods:SetShortcut -->

> **Summary.** Sets or updates shortcut.

```cpp
UFUNCTION(BlueprintCallable)
void SetShortcut(const int32 Index, const int32 SlotIdx);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `SlotIdx` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setsettingindex"></a>
### SetSettingIndex


<!-- auto-summary:methods:SetSettingIndex -->

> **Summary.** Selects the equipment-setting slot for the requested item category.

```cpp
UFUNCTION(BlueprintCallable)
void SetSettingIndex(const int32 Index, const EItemKind itemKind);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `itemKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setrisingloadoccurtime"></a>
### SetRisingLoadOccurTime


<!-- auto-summary:methods:SetRisingLoadOccurTime -->

> **Summary.** Sets or updates rising load occur time.

```cpp
UFUNCTION(BlueprintCallable)
void SetRisingLoadOccurTime(const float Value);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setrisingloaddecreaserate"></a>
### SetRisingLoadDecreaseRate


<!-- auto-summary:methods:SetRisingLoadDecreaseRate -->

> **Summary.** Sets or updates rising load decrease rate.

```cpp
UFUNCTION(BlueprintCallable)
void SetRisingLoadDecreaseRate(const float Rate);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Rate` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setrecoverystamina"></a>
### SetRecoveryStamina


<!-- auto-summary:methods:SetRecoveryStamina -->

> **Summary.** Sets or updates recovery stamina.

```cpp
UFUNCTION(BlueprintCallable)
void SetRecoveryStamina(const bool bFlag);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setorthparameter"></a>
### SetOrthParameter


<!-- auto-summary:methods:SetOrthParameter -->

> **Summary.** Has no local gameplay work; the reviewed native body only releases its value arguments.

```cpp
UFUNCTION(BlueprintCallable)
void SetOrthParameter();
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setlimitfunction"></a>
### SetLimitFunction


<!-- auto-summary:methods:SetLimitFunction -->

> **Summary.** The setter notifies only on change.

```cpp
UFUNCTION(BlueprintCallable)
void SetLimitFunction(const ELimitFuncKind Kind, const bool bFlag);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const ELimitFuncKind` | [ELimitFuncKind](ELimitFuncKind.md) |
| `bFlag` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setemptyequipslot"></a>
### SetEmptyEquipSlot


<!-- auto-summary:methods:SetEmptyEquipSlot -->

> **Summary.** Sets or updates empty equip slot.

```cpp
UFUNCTION(BlueprintCallable)
int32 SetEmptyEquipSlot(const int32 ItemId);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setdamage"></a>
### SetDamage


<!-- auto-summary:methods:SetDamage -->

> **Summary.** Subtracts damage.

```cpp
UFUNCTION(BlueprintCallable)
void SetDamage(const float Damage);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Damage` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-selectringpoint"></a>
### SelectRingPoint


<!-- auto-summary:methods:SelectRingPoint -->

> **Summary.** Selects ring point.

```cpp
UFUNCTION(BlueprintCallable)
void SelectRingPoint(const int32 Index);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-resetrisingloadtimer"></a>
### ResetRisingLoadTimer


<!-- auto-summary:methods:ResetRisingLoadTimer -->

> **Summary.** Clears rising load timer.

```cpp
UFUNCTION(BlueprintCallable)
void ResetRisingLoadTimer();
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-recoverysubgauge"></a>
### RecoverySubGauge


<!-- auto-summary:methods:RecoverySubGauge -->

> **Summary.** Restores the selected sub-gauge and applies any associated recovery effects.

```cpp
UFUNCTION(BlueprintCallable)
void RecoverySubGauge(const ECharaStatusKind InKind, const float Value);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const ECharaStatusKind` | [ECharaStatusKind](ECharaStatusKind.md) |
| `Value` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-recoverylife"></a>
### RecoveryLife


<!-- auto-summary:methods:RecoveryLife -->

> **Summary.** A delta update, clamped against the current maximum.

```cpp
UFUNCTION(BlueprintCallable)
void RecoveryLife(float deltaLife);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaLife` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-recoveryitem"></a>
### RecoveryItem


<!-- auto-summary:methods:RecoveryItem -->

> **Summary.** Cuisine or property bit 5 requires a cooking recipe.

```cpp
UFUNCTION(BlueprintCallable)
void RecoveryItem(const FMIAItem& SetItem);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SetItem` | Input | `const FMIAItem&` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onchangeabnormalstate"></a>
### OnChangeAbnormalState


<!-- auto-summary:methods:OnChangeAbnormalState -->

> **Summary.** Handles the change abnormal state event.

```cpp
UFUNCTION(BlueprintCallable)
void OnChangeAbnormalState();
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-issetbackpackcomponent"></a>
### IsSetBackpackComponent


<!-- auto-summary:methods:IsSetBackpackComponent -->

> **Summary.** Reports whether set backpack component is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsSetBackpackComponent() const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isrisingload"></a>
### IsRisingLoad


<!-- auto-summary:methods:IsRisingLoad -->

> **Summary.** Reports whether any rising-load timer is active.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsRisingLoad() const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initializerisingloadlocation"></a>
### InitializeRisingLoadLocation


<!-- auto-summary:methods:InitializeRisingLoadLocation -->

> **Summary.** Initializes rising load location.

```cpp
UFUNCTION(BlueprintCallable)
void InitializeRisingLoadLocation(const FVector InLocation);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InLocation` | Input | `const FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initialize"></a>
### Initialize


<!-- auto-summary:methods:Initialize -->

> **Summary.** Initializes the character status state.

```cpp
UFUNCTION(BlueprintCallable)
void Initialize(const FMIACharacterAttribute& InAttribute, const int32 Floor, UMIAAbnormalState* State);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAttribute` | Input | `const FMIACharacterAttribute&` | [FMIACharacterAttribute](MIACharacterAttribute.md) |
| `Floor` | Input | `const int32` | — |
| `State` | Input | `UMIAAbnormalState*` | [UMIAAbnormalState](MIAAbnormalState.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getweaponskilleffectvalue"></a>
### GetWeaponSkillEffectValue


<!-- auto-summary:methods:GetWeaponSkillEffectValue -->

> **Summary.** Returns weapon skill effect value data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetWeaponSkillEffectValue(const EWeaponKind WpKind, const ESkillEffectKind Effect) const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WpKind` | Input | `const EWeaponKind` | [EWeaponKind](EWeaponKind.md) |
| `Effect` | Input | `const ESkillEffectKind` | [ESkillEffectKind](ESkillEffectKind.md) |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsubgaugevalue"></a>
### GetSubGaugeValue


<!-- auto-summary:methods:GetSubGaugeValue -->

> **Summary.** Returns satiety for status kind zero or stamina for kind one.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetSubGaugeValue(const ECharaStatusKind InKind) const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const ECharaStatusKind` | [ECharaStatusKind](ECharaStatusKind.md) |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsubgaugerate"></a>
### GetSubGaugeRate


<!-- auto-summary:methods:GetSubGaugeRate -->

> **Summary.** Returns sub gauge rate data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetSubGaugeRate(const ECharaStatusKind InKind) const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const ECharaStatusKind` | [ECharaStatusKind](ECharaStatusKind.md) |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getstatusinfo"></a>
### GetStatusInfo


<!-- auto-summary:methods:GetStatusInfo -->

> **Summary.** Writes value, rate output values.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetStatusInfo(const ECharaStatusKind Kind, float& Value, float& Rate);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const ECharaStatusKind` | [ECharaStatusKind](ECharaStatusKind.md) |
| `Value` | Output reference | `float&` | — |
| `Rate` | Output reference | `float&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getstaminarecoveryremainingtime"></a>
### GetStaminaRecoveryRemainingTime


<!-- auto-summary:methods:GetStaminaRecoveryRemainingTime -->

> **Summary.** Returns stamina recovery remaining time data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetStaminaRecoveryRemainingTime(float overrideStamina) const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `overrideStamina` | Input | `float` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getskillrank"></a>
### GetSkillRank


<!-- auto-summary:methods:GetSkillRank -->

> **Summary.** Returns skill rank data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetSkillRank(const ESkillKind Kind, const bool bSupporter) const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const ESkillKind` | [ESkillKind](ESkillKind.md) |
| `bSupporter` | Input | `const bool` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getskillneweffectvalue"></a>
### GetSkillNewEffectValue


<!-- auto-summary:methods:GetSkillNewEffectValue -->

> **Summary.** Writes the result, result.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetSkillNewEffectValue(const ESkillEffectKind Effect, const ESkillSubCategory SubCate) const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Effect` | Input | `const ESkillEffectKind` | [ESkillEffectKind](ESkillEffectKind.md) |
| `SubCate` | Input | `const ESkillSubCategory` | [ESkillSubCategory](ESkillSubCategory.md) |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getskilleffectvalue"></a>
### GetSkillEffectValue


<!-- auto-summary:methods:GetSkillEffectValue -->

> **Summary.** Returns skill effect value.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetSkillEffectValue(const ESkillKind Kind, const ESkillEffectKind Effect) const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const ESkillKind` | [ESkillKind](ESkillKind.md) |
| `Effect` | Input | `const ESkillEffectKind` | [ESkillEffectKind](ESkillEffectKind.md) |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getshortcutinfo"></a>
### GetShortcutInfo


<!-- auto-summary:methods:GetShortcutInfo -->

> **Summary.** Writes slot idx, item identifier output values.

```cpp
UFUNCTION(BlueprintCallable)
void GetShortcutInfo(const EShortcutKey Key, int32& SlotIdx, int32& ItemId);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Key` | Input | `const EShortcutKey` | [EShortcutKey](EShortcutKey.md) |
| `SlotIdx` | Output reference | `int32&` | — |
| `ItemId` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getshortcutindex"></a>
### GetShortcutIndex


<!-- auto-summary:methods:GetShortcutIndex -->

> **Summary.** Always returns INDEX_NONE, indicating no shortcut slot is selected.

```cpp
UFUNCTION(BlueprintCallable)
int32 GetShortcutIndex(const int32 Index);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getshortcutid"></a>
### GetShortcutId


<!-- auto-summary:methods:GetShortcutId -->

> **Summary.** Returns shortcut identifier data or state.

```cpp
UFUNCTION(BlueprintCallable)
int32 GetShortcutId(const EShortcutKey Key);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Key` | Input | `const EShortcutKey` | [EShortcutKey](EShortcutKey.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsettingindex"></a>
### GetSettingIndex


<!-- auto-summary:methods:GetSettingIndex -->

> **Summary.** Returns the selected quick-slot index for an item category.

```cpp
UFUNCTION(BlueprintCallable)
int32 GetSettingIndex(const EItemKind itemKind);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `itemKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getselectweapon"></a>
### GetSelectWeapon


<!-- auto-summary:methods:GetSelectWeapon -->

> **Summary.** Returns select weapon.

```cpp
UFUNCTION(BlueprintCallable)
void GetSelectWeapon(FMIAItem& Item, FMIAItem& Setting);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Output reference | `FMIAItem&` | [FMIAItem](MIAItem.md) |
| `Setting` | Output reference | `FMIAItem&` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getselectothers"></a>
### GetSelectOthers


<!-- auto-summary:methods:GetSelectOthers -->

> **Summary.** Returns the selected non-weapon ring item.

```cpp
UFUNCTION(BlueprintCallable)
FMIAItem GetSelectOthers();
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIAItem` | [FMIAItem](MIAItem.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getrisingloadinfotostring"></a>
### GetRisingLoadInfoToString


<!-- auto-summary:methods:GetRisingLoadInfoToString -->

> **Summary.** Returns rising load info to string.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FString GetRisingLoadInfoToString() const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getrecoveryinfo"></a>
### GetRecoveryInfo


<!-- auto-summary:methods:GetRecoveryInfo -->

> **Summary.** Writes value, rate output values.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetRecoveryInfo(const ECharaStatusKind Kind, const float SetVal, const bool bCalc, float& Value, float& Rate);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Kind` | Input | `const ECharaStatusKind` | [ECharaStatusKind](ECharaStatusKind.md) |
| `SetVal` | Input | `const float` | — |
| `bCalc` | Input | `const bool` | — |
| `Value` | Output reference | `float&` | — |
| `Rate` | Output reference | `float&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getoffensivepower"></a>
### GetOffensivePower


<!-- auto-summary:methods:GetOffensivePower -->

> **Summary.** Returns base offense plus accessory bonuses and, when requested, selected weapon and ammunition offense.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetOffensivePower(const bool bWeapon, int32& Value, int32& Correction);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bWeapon` | Input | `const bool` | — |
| `Value` | Output reference | `int32&` | — |
| `Correction` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmaxstamina"></a>
### GetMaxStamina


<!-- auto-summary:methods:GetMaxStamina -->

> **Summary.** Returns max stamina data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetMaxStamina() const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmaxlife"></a>
### GetMaxLife


<!-- auto-summary:methods:GetMaxLife -->

> **Summary.** Returns max life.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetMaxLife() const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlimitfuncbit"></a>
### GetLimitFuncBit


<!-- auto-summary:methods:GetLimitFuncBit -->

> **Summary.** Returns limit func bit data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetLimitFuncBit() const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemringmenuinfo"></a>
### GetItemRingMenuInfo


<!-- auto-summary:methods:GetItemRingMenuInfo -->

> **Summary.** Returns ring.

```cpp
UFUNCTION(BlueprintCallable)
FMIAItemRingMenuInfo GetItemRingMenuInfo();
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIAItemRingMenuInfo` | [FMIAItemRingMenuInfo](MIAItemRingMenuInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemidbykind"></a>
### GetItemIdByKind


<!-- auto-summary:methods:GetItemIdByKind -->

> **Summary.** Returns item id by kind.

```cpp
UFUNCTION(BlueprintCallable)
int32 GetItemIdByKind(const EItemKind InKind);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getequipcostumeinfo"></a>
### GetEquipCostumeInfo


<!-- auto-summary:methods:GetEquipCostumeInfo -->

> **Summary.** Writes item identifier output values.

```cpp
UFUNCTION(BlueprintCallable)
void GetEquipCostumeInfo(const ECostumePart Part, int32& ItemId);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Part` | Input | `const ECostumePart` | [ECostumePart](ECostumePart.md) |
| `ItemId` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdefensepower"></a>
### GetDefensePower


<!-- auto-summary:methods:GetDefensePower -->

> **Summary.** Returns base defense plus bonuses from the five armor slots.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetDefensePower(int32& Value, int32& Correction);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Output reference | `int32&` | — |
| `Correction` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getattackfactor"></a>
### GetAttackFactor


<!-- auto-summary:methods:GetAttackFactor -->

> **Summary.** Returns attack factor data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetAttackFactor() const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-forcedrecoverystatus"></a>
### ForcedRecoveryStatus


<!-- auto-summary:methods:ForcedRecoveryStatus -->

> **Summary.** Applies recovery amounts, clamps health and gauges, then handles status-specific effects.

```cpp
UFUNCTION(BlueprintCallable)
void ForcedRecoveryStatus();
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-decsubgauge"></a>
### DecSubGauge


<!-- auto-summary:methods:DecSubGauge -->

> **Summary.** Uses pre-decrement positivity.

```cpp
UFUNCTION(BlueprintCallable)
bool DecSubGauge(const ECharaStatusKind InKind, const float Value);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const ECharaStatusKind` | [ECharaStatusKind](ECharaStatusKind.md) |
| `Value` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-decselectweapondurable"></a>
### DecSelectWeaponDurable


<!-- auto-summary:methods:DecSelectWeaponDurable -->

> **Summary.** Tutorial 101 runs before decrement.

```cpp
UFUNCTION(BlueprintCallable)
bool DecSelectWeaponDurable();
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-decfasttravel"></a>
### DecFastTravel


<!-- auto-summary:methods:DecFastTravel -->

> **Summary.** Handles dec fast travel.

```cpp
UFUNCTION(BlueprintCallable)
void DecFastTravel(const float InLife, const float InSatiety);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InLife` | Input | `const float` | — |
| `InSatiety` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-conv_charastatustostring"></a>
### Conv_CharaStatusToString


<!-- auto-summary:methods:Conv_CharaStatusToString -->

> **Summary.** Performs conv chara status to string using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FString Conv_CharaStatusToString() const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FString` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changeselectitemtofirstvaliditem"></a>
### ChangeSelectItemToFirstValidItem


<!-- auto-summary:methods:ChangeSelectItemToFirstValidItem -->

> **Summary.** Changes select item to first valid item from supplied input.

```cpp
UFUNCTION(BlueprintCallable)
bool ChangeSelectItemToFirstValidItem();
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changeselectitembykind"></a>
### ChangeSelectItemByKind


<!-- auto-summary:methods:ChangeSelectItemByKind -->

> **Summary.** Changes select item by kind from supplied input.

```cpp
UFUNCTION(BlueprintCallable)
bool ChangeSelectItemByKind(const EItemKind InKind);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changeselectitembyid"></a>
### ChangeSelectItemById


<!-- auto-summary:methods:ChangeSelectItemById -->

> **Summary.** Moves the selected item slot to the slot containing the requested ID.

```cpp
UFUNCTION(BlueprintCallable)
bool ChangeSelectItemById(const int32 ItemId);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changeselectbullet"></a>
### ChangeSelectBullet


<!-- auto-summary:methods:ChangeSelectBullet -->

> **Summary.** Changes select bullet from supplied input.

```cpp
UFUNCTION(BlueprintCallable)
bool ChangeSelectBullet(const bool bAdd);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bAdd` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canuseshortcut"></a>
### CanUseShortcut


<!-- auto-summary:methods:CanUseShortcut -->

> **Summary.** Checks whether use shortcut is allowed.

```cpp
UFUNCTION(BlueprintCallable)
bool CanUseShortcut(const EShortcutKey Key);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Key` | Input | `const EShortcutKey` | [EShortcutKey](EShortcutKey.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canuseringitembykind"></a>
### CanUseRingItemByKind


<!-- auto-summary:methods:CanUseRingItemByKind -->

> **Summary.** Checks whether use ring item by kind is allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanUseRingItemByKind(const EItemKind itemKind);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `itemKind` | Input | `const EItemKind` | [EItemKind](EItemKind.md) |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canuseringitembyid"></a>
### CanUseRingItemById


<!-- auto-summary:methods:CanUseRingItemById -->

> **Summary.** Checks whether use ring item by identifier is allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanUseRingItemById(const int32 ItemId);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canselectactionmenu"></a>
### CanSelectActionMenu


<!-- auto-summary:methods:CanSelectActionMenu -->

> **Summary.** Always reports that status actions can be selected.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 CanSelectActionMenu(const EStatusActionItem Item) const;
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const EStatusActionItem` | [EStatusActionItem](EStatusActionItem.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canrecoveryitem"></a>
### CanRecoveryItem


<!-- auto-summary:methods:CanRecoveryItem -->

> **Summary.** Eligibility uses displayed values and overlapping detoxification bits.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanRecoveryItem(const int32 ID);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addexplorerexp"></a>
### AddExplorerExp


<!-- auto-summary:methods:AddExplorerExp -->

> **Summary.** Returns whether a level was gained.

```cpp
UFUNCTION(BlueprintCallable)
bool AddExplorerExp(const int32 Value, const bool bEvent);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Value` | Input | `const int32` | — |
| `bEvent` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-activateshortcut"></a>
### ActivateShortcut


<!-- auto-summary:methods:ActivateShortcut -->

> **Summary.** Performs activate shortcut using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void ActivateShortcut(const EShortcutKey Key);
```

**Target:** a live `UMIACharacterStatus` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Key` | Input | `const EShortcutKey` | [EShortcutKey](EShortcutKey.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnEndedInitialzeDelegate


<!-- auto-summary:fields:OnEndedInitialzeDelegate -->

> **Summary.** Callback invoked when ended initialze delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterStatusDelegate OnEndedInitialzeDelegate;
```

Connected types: [FMIACharacterStatusDelegate](MIACharacterStatusDelegateDelegate.md).

### OnTriggeredRisingLoadDelegate


<!-- auto-summary:fields:OnTriggeredRisingLoadDelegate -->

> **Summary.** Callback invoked when triggered rising load delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIARisingLoadDelegate OnTriggeredRisingLoadDelegate;
```

Connected types: [FMIARisingLoadDelegate](MIARisingLoadDelegateDelegate.md).

### OnSignOfRisingLoadDelegate


<!-- auto-summary:fields:OnSignOfRisingLoadDelegate -->

> **Summary.** Callback invoked when sign of rising load delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASignOfRisingLoadDelegate OnSignOfRisingLoadDelegate;
```

Connected types: [FMIASignOfRisingLoadDelegate](MIASignOfRisingLoadDelegateDelegate.md).

### OnRateOfRisingLoadDelegate


<!-- auto-summary:fields:OnRateOfRisingLoadDelegate -->

> **Summary.** Callback invoked when rate of rising load delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIARateOfRisingLoadDelegate OnRateOfRisingLoadDelegate;
```

Connected types: [FMIARateOfRisingLoadDelegate](MIARateOfRisingLoadDelegateDelegate.md).

### OnCancelingRisingLoadSign


<!-- auto-summary:fields:OnCancelingRisingLoadSign -->

> **Summary.** Callback invoked when canceling rising load sign occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterStatusDelegate OnCancelingRisingLoadSign;
```

Connected types: [FMIACharacterStatusDelegate](MIACharacterStatusDelegateDelegate.md).

### OnChangedFatigueMotionDelegate


<!-- auto-summary:fields:OnChangedFatigueMotionDelegate -->

> **Summary.** Callback invoked when changed fatigue motion delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAStatusMotionDelegate OnChangedFatigueMotionDelegate;
```

Connected types: [FMIAStatusMotionDelegate](MIAStatusMotionDelegateDelegate.md).

### OnChangedMaxLifeGaugeDelegate


<!-- auto-summary:fields:OnChangedMaxLifeGaugeDelegate -->

> **Summary.** Callback invoked when changed max life gauge delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIALifeGaugeDelegate OnChangedMaxLifeGaugeDelegate;
```

Connected types: [FMIALifeGaugeDelegate](MIALifeGaugeDelegateDelegate.md).

### OnUpdateLifeGaugeDelegate


<!-- auto-summary:fields:OnUpdateLifeGaugeDelegate -->

> **Summary.** Callback invoked when update life gauge delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIALifeGaugeDelegate OnUpdateLifeGaugeDelegate;
```

Connected types: [FMIALifeGaugeDelegate](MIALifeGaugeDelegateDelegate.md).

### OnChangedSubGaugeValue


<!-- auto-summary:fields:OnChangedSubGaugeValue -->

> **Summary.** Callback invoked when changed sub gauge value occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAChangeSubGaugeDelegate OnChangedSubGaugeValue;
```

Connected types: [FMIAChangeSubGaugeDelegate](MIAChangeSubGaugeDelegateDelegate.md).

### OnUpdateSelectItemDelegate


<!-- auto-summary:fields:OnUpdateSelectItemDelegate -->

> **Summary.** Callback invoked when update select item delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASelectItemDelegate OnUpdateSelectItemDelegate;
```

Connected types: [FMIASelectItemDelegate](MIASelectItemDelegateDelegate.md).

### OnPreSelectRingPointDelegate


<!-- auto-summary:fields:OnPreSelectRingPointDelegate -->

> **Summary.** Callback invoked when pre select ring point delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASelectItemDelegate OnPreSelectRingPointDelegate;
```

Connected types: [FMIASelectItemDelegate](MIASelectItemDelegateDelegate.md).

### OnExplorerLevelUpDelegate


<!-- auto-summary:fields:OnExplorerLevelUpDelegate -->

> **Summary.** Callback invoked when explorer level up delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterStatusDelegate OnExplorerLevelUpDelegate;
```

Connected types: [FMIACharacterStatusDelegate](MIACharacterStatusDelegateDelegate.md).

### OnSkillRankUpDelegate


<!-- auto-summary:fields:OnSkillRankUpDelegate -->

> **Summary.** Callback invoked when skill rank up delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASkillRankUpDelegate OnSkillRankUpDelegate;
```

Connected types: [FMIASkillRankUpDelegate](MIASkillRankUpDelegateDelegate.md).

### OnSetSettingIndexDelegate


<!-- auto-summary:fields:OnSetSettingIndexDelegate -->

> **Summary.** Callback invoked when set setting index delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASetSettingIndexDelegate OnSetSettingIndexDelegate;
```

Connected types: [FMIASetSettingIndexDelegate](MIASetSettingIndexDelegateDelegate.md).

### OnTutorialDelegate


<!-- auto-summary:fields:OnTutorialDelegate -->

> **Summary.** Callback invoked when tutorial delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIATutorialDelegate OnTutorialDelegate;
```

Connected types: [FMIATutorialDelegate](MIATutorialDelegateDelegate.md).

### OnStaminaPenaltyDelegate


<!-- auto-summary:fields:OnStaminaPenaltyDelegate -->

> **Summary.** Callback invoked when stamina penalty delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAStaminaPenaltyDelegate OnStaminaPenaltyDelegate;
```

Connected types: [FMIAStaminaPenaltyDelegate](MIAStaminaPenaltyDelegateDelegate.md).

### OnStarvingDelegate


<!-- auto-summary:fields:OnStarvingDelegate -->

> **Summary.** Callback invoked when starving delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterStatusDelegate OnStarvingDelegate;
```

Connected types: [FMIACharacterStatusDelegate](MIACharacterStatusDelegateDelegate.md).

### Attribute


<!-- auto-summary:fields:Attribute -->

> **Summary.** Stored attribute value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterAttribute Attribute;
```

Connected types: [FMIACharacterAttribute](MIACharacterAttribute.md).

### Life


<!-- auto-summary:fields:Life -->

> **Summary.** Numeric value for life.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Life;
```

### Parameter


<!-- auto-summary:fields:Parameter -->

> **Summary.** Stored parameter value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIALvParameter Parameter;
```

Connected types: [FMIALvParameter](MIALvParameter.md).

### bIsCalculate


<!-- auto-summary:fields:bIsCalculate -->

> **Summary.** Indicates whether the object is marked calculate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsCalculate;
```

### bInitializeStatus


<!-- auto-summary:fields:bInitializeStatus -->

> **Summary.** Boolean flag for initialize status.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInitializeStatus;
```

### Satiety


<!-- auto-summary:fields:Satiety -->

> **Summary.** Numeric value for satiety.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Satiety;
```

### Stamina


<!-- auto-summary:fields:Stamina -->

> **Summary.** Numeric value for stamina.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Stamina;
```

### RisingLoadGauge


<!-- auto-summary:fields:RisingLoadGauge -->

> **Summary.** Numeric value for rising load gauge.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RisingLoadGauge;
```

### RisingLoadReleaseTimer


<!-- auto-summary:fields:RisingLoadReleaseTimer -->

> **Summary.** Timing value for rising load release timer.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RisingLoadReleaseTimer;
```

### StatusInfo


<!-- auto-summary:fields:StatusInfo -->

> **Summary.** Reference to the status information object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIACharaStatusSetting* StatusInfo;
```

Connected types: [UMIACharaStatusSetting](MIACharaStatusSetting.md).

### AccSuppRates


<!-- auto-summary:fields:AccSuppRates -->

> **Summary.** Collection of accessory suppression rates values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> AccSuppRates;
```

### RisingLoadTimers


<!-- auto-summary:fields:RisingLoadTimers -->

> **Summary.** Collection of rising load timers values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> RisingLoadTimers;
```

### SubGaugeWorks


<!-- auto-summary:fields:SubGaugeWorks -->

> **Summary.** Collection of sub gauge works values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIASubGaugeWork> SubGaugeWorks;
```

Connected types: [FMIASubGaugeWork](MIASubGaugeWork.md).

### BulletList


<!-- auto-summary:fields:BulletList -->

> **Summary.** Collection of bullet list values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAItem> BulletList;
```

Connected types: [FMIAItem](MIAItem.md).

### ArrowList


<!-- auto-summary:fields:ArrowList -->

> **Summary.** Collection of arrow list values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAItem> ArrowList;
```

Connected types: [FMIAItem](MIAItem.md).

### BaitList


<!-- auto-summary:fields:BaitList -->

> **Summary.** Collection of bait list values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAItem> BaitList;
```

Connected types: [FMIAItem](MIAItem.md).

### DurableRedRates


<!-- auto-summary:fields:DurableRedRates -->

> **Summary.** Collection of durable red rates values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> DurableRedRates;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAHoldingItem_RangedWeaponBase](MIAHoldingItem_RangedWeaponBase.md) | property | `RefCharaStatus` |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `StatusManager` |
| [UMIACharacterInterface](MIACharacterInterface.md) | returns | [GetCharacterStatus](MIACharacterInterface.md#fn-getcharacterstatus) |
| [UMIACookingControl](MIACookingControl.md) | Input | [Initialize / InStatus](MIACookingControl.md#fn-initialize) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | Input | [Initialize / InStatus](MIAMenuItemListInfomation.md#fn-initialize) |
| [UMIAMenuItemListInfomation](MIAMenuItemListInfomation.md) | property | `Status` |
| [UMIAPresentControl](MIAPresentControl.md) | Input | [Initialize / InStatus](MIAPresentControl.md#fn-initialize) |
| [UMIAQuestControl](MIAQuestControl.md) | Input | [Initialize / InStatus](MIAQuestControl.md#fn-initialize) |
| [UMIASkillControl](MIASkillControl.md) | Input | [Initialize / InStatus](MIASkillControl.md#fn-initialize) |
