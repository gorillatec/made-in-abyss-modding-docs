# UMIACharacterStatus

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 148 · C++ access: `public` · callable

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

Header line 151 · C++ access: `public` · callable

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

Header line 154 · C++ access: `public` · callable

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

Header line 157 · C++ access: `public` · callable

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

Header line 160 · C++ access: `public` · callable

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

Header line 163 · C++ access: `public` · callable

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

Header line 166 · C++ access: `public` · callable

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

Header line 169 · C++ access: `public` · callable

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

Header line 172 · C++ access: `public` · callable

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

Header line 175 · C++ access: `public` · callable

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

Header line 178 · C++ access: `public` · callable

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

Header line 181 · C++ access: `public` · callable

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

Header line 184 · C++ access: `public` · callable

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

Header line 187 · C++ access: `public` · callable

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

Header line 190 · C++ access: `public` · callable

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

Header line 193 · C++ access: `public` · callable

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

Header line 196 · C++ access: `public` · callable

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

Header line 199 · C++ access: `public` · callable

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

Header line 202 · C++ access: `public` · callable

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

Header line 205 · C++ access: `public` · callable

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

Header line 208 · C++ access: `public` · callable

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

Header line 211 · C++ access: `public` · callable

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

Header line 214 · C++ access: `public` · callable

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

Header line 217 · C++ access: `public` · callable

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

Header line 220 · C++ access: `public` · callable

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

Header line 223 · C++ access: `public` · callable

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

Header line 226 · C++ access: `public` · callable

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

Header line 229 · C++ access: `public` · callable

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

Header line 232 · C++ access: `public` · callable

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

Header line 235 · C++ access: `public` · callable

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

Header line 238 · C++ access: `public` · callable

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

Header line 241 · C++ access: `public` · callable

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

Header line 244 · C++ access: `public` · callable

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

Header line 247 · C++ access: `public` · callable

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

Header line 250 · C++ access: `public` · callable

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

Header line 253 · C++ access: `public` · pure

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

Header line 256 · C++ access: `public` · pure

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

Header line 259 · C++ access: `public` · callable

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

Header line 262 · C++ access: `public` · callable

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

Header line 265 · C++ access: `public` · pure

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

Header line 268 · C++ access: `public` · pure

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

Header line 271 · C++ access: `public` · pure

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

Header line 274 · C++ access: `public` · pure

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

Header line 277 · C++ access: `public` · pure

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

Header line 280 · C++ access: `public` · pure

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

Header line 283 · C++ access: `public` · pure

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

Header line 286 · C++ access: `public` · pure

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

Header line 289 · C++ access: `public` · callable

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

Header line 292 · C++ access: `public` · callable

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

Header line 295 · C++ access: `public` · callable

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

Header line 298 · C++ access: `public` · callable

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

Header line 301 · C++ access: `public` · callable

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

Header line 304 · C++ access: `public` · callable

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

Header line 307 · C++ access: `public` · pure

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

Header line 310 · C++ access: `public` · pure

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

Header line 313 · C++ access: `public` · pure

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

Header line 316 · C++ access: `public` · pure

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

Header line 319 · C++ access: `public` · pure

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

Header line 322 · C++ access: `public` · pure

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

Header line 325 · C++ access: `public` · callable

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

Header line 328 · C++ access: `public` · callable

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

Header line 331 · C++ access: `public` · callable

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

Header line 334 · C++ access: `public` · pure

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

Header line 337 · C++ access: `public` · pure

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

Header line 340 · C++ access: `public` · callable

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

Header line 343 · C++ access: `public` · callable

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

Header line 346 · C++ access: `public` · callable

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

Header line 349 · C++ access: `public` · callable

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

Header line 352 · C++ access: `public` · pure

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

Header line 355 · C++ access: `public` · callable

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

Header line 358 · C++ access: `public` · callable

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

Header line 361 · C++ access: `public` · callable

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

Header line 364 · C++ access: `public` · callable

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

Header line 367 · C++ access: `public` · callable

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

Header line 370 · C++ access: `public` · pure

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

Header line 373 · C++ access: `public` · pure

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

Header line 376 · C++ access: `public` · pure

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

Header line 379 · C++ access: `public` · pure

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

Header line 382 · C++ access: `public` · callable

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

Header line 385 · C++ access: `public` · callable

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

Header line 42 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterStatusDelegate OnEndedInitialzeDelegate;
```

Connected types: [FMIACharacterStatusDelegate](MIACharacterStatusDelegateDelegate.md).

### OnTriggeredRisingLoadDelegate

Header line 45 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIARisingLoadDelegate OnTriggeredRisingLoadDelegate;
```

Connected types: [FMIARisingLoadDelegate](MIARisingLoadDelegateDelegate.md).

### OnSignOfRisingLoadDelegate

Header line 48 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASignOfRisingLoadDelegate OnSignOfRisingLoadDelegate;
```

Connected types: [FMIASignOfRisingLoadDelegate](MIASignOfRisingLoadDelegateDelegate.md).

### OnRateOfRisingLoadDelegate

Header line 51 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIARateOfRisingLoadDelegate OnRateOfRisingLoadDelegate;
```

Connected types: [FMIARateOfRisingLoadDelegate](MIARateOfRisingLoadDelegateDelegate.md).

### OnCancelingRisingLoadSign

Header line 54 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterStatusDelegate OnCancelingRisingLoadSign;
```

Connected types: [FMIACharacterStatusDelegate](MIACharacterStatusDelegateDelegate.md).

### OnChangedFatigueMotionDelegate

Header line 57 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAStatusMotionDelegate OnChangedFatigueMotionDelegate;
```

Connected types: [FMIAStatusMotionDelegate](MIAStatusMotionDelegateDelegate.md).

### OnChangedMaxLifeGaugeDelegate

Header line 60 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIALifeGaugeDelegate OnChangedMaxLifeGaugeDelegate;
```

Connected types: [FMIALifeGaugeDelegate](MIALifeGaugeDelegateDelegate.md).

### OnUpdateLifeGaugeDelegate

Header line 63 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIALifeGaugeDelegate OnUpdateLifeGaugeDelegate;
```

Connected types: [FMIALifeGaugeDelegate](MIALifeGaugeDelegateDelegate.md).

### OnChangedSubGaugeValue

Header line 66 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAChangeSubGaugeDelegate OnChangedSubGaugeValue;
```

Connected types: [FMIAChangeSubGaugeDelegate](MIAChangeSubGaugeDelegateDelegate.md).

### OnUpdateSelectItemDelegate

Header line 69 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASelectItemDelegate OnUpdateSelectItemDelegate;
```

Connected types: [FMIASelectItemDelegate](MIASelectItemDelegateDelegate.md).

### OnPreSelectRingPointDelegate

Header line 72 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASelectItemDelegate OnPreSelectRingPointDelegate;
```

Connected types: [FMIASelectItemDelegate](MIASelectItemDelegateDelegate.md).

### OnExplorerLevelUpDelegate

Header line 75 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterStatusDelegate OnExplorerLevelUpDelegate;
```

Connected types: [FMIACharacterStatusDelegate](MIACharacterStatusDelegateDelegate.md).

### OnSkillRankUpDelegate

Header line 78 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASkillRankUpDelegate OnSkillRankUpDelegate;
```

Connected types: [FMIASkillRankUpDelegate](MIASkillRankUpDelegateDelegate.md).

### OnSetSettingIndexDelegate

Header line 81 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIASetSettingIndexDelegate OnSetSettingIndexDelegate;
```

Connected types: [FMIASetSettingIndexDelegate](MIASetSettingIndexDelegateDelegate.md).

### OnTutorialDelegate

Header line 84 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIATutorialDelegate OnTutorialDelegate;
```

Connected types: [FMIATutorialDelegate](MIATutorialDelegateDelegate.md).

### OnStaminaPenaltyDelegate

Header line 87 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAStaminaPenaltyDelegate OnStaminaPenaltyDelegate;
```

Connected types: [FMIAStaminaPenaltyDelegate](MIAStaminaPenaltyDelegateDelegate.md).

### OnStarvingDelegate

Header line 90 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterStatusDelegate OnStarvingDelegate;
```

Connected types: [FMIACharacterStatusDelegate](MIACharacterStatusDelegateDelegate.md).

### Attribute

Header line 93 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterAttribute Attribute;
```

Connected types: [FMIACharacterAttribute](MIACharacterAttribute.md).

### Life

Header line 96 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Life;
```

### Parameter

Header line 99 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIALvParameter Parameter;
```

Connected types: [FMIALvParameter](MIALvParameter.md).

### bIsCalculate

Header line 102 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsCalculate;
```

### bInitializeStatus

Header line 105 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInitializeStatus;
```

### Satiety

Header line 108 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Satiety;
```

### Stamina

Header line 111 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Stamina;
```

### RisingLoadGauge

Header line 114 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RisingLoadGauge;
```

### RisingLoadReleaseTimer

Header line 117 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RisingLoadReleaseTimer;
```

### StatusInfo

Header line 121 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIACharaStatusSetting* StatusInfo;
```

Connected types: [UMIACharaStatusSetting](MIACharaStatusSetting.md).

### AccSuppRates

Header line 124 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> AccSuppRates;
```

### RisingLoadTimers

Header line 127 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> RisingLoadTimers;
```

### SubGaugeWorks

Header line 130 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIASubGaugeWork> SubGaugeWorks;
```

Connected types: [FMIASubGaugeWork](MIASubGaugeWork.md).

### BulletList

Header line 133 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAItem> BulletList;
```

Connected types: [FMIAItem](MIAItem.md).

### ArrowList

Header line 136 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAItem> ArrowList;
```

Connected types: [FMIAItem](MIAItem.md).

### BaitList

Header line 139 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAItem> BaitList;
```

Connected types: [FMIAItem](MIAItem.md).

### DurableRedRates

Header line 142 · C++ `private` · read/write in Blueprint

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
