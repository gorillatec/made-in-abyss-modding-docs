# UMIAHoldingItemInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines holding item interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItemInterface">Open this type in the interactive class reference</a>

```cpp
class UMIAHoldingItemInterface : public UInterface
class IMIAHoldingItemInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StoreHoldingItemId](#fn-storeholdingitemid) | overridable native event; callable |
| [RestoreHoldingItemTemporary](#fn-restoreholdingitemtemporary) | overridable native event; callable |
| [RestoreHoldingItemId](#fn-restoreholdingitemid) | overridable native event; callable |
| [GetHoldingItemManagerComponent](#fn-getholdingitemmanagercomponent) | overridable native event; pure (UE4 const/output rule) |
| [GetHoldingItemInfo](#fn-getholdingiteminfo) | overridable native event; pure (UE4 const/output rule) |
| [GetHoldingItemEquipMontage](#fn-getholdingitemequipmontage) | overridable native event; pure (UE4 const/output rule) |
| [GetCurrentHoldingItemInfo](#fn-getcurrentholdingiteminfo) | overridable native event; pure (UE4 const/output rule) |
| [GetCurrentHoldingItem](#fn-getcurrentholdingitem) | overridable native event; pure (UE4 const/output rule) |
| [ChangeHoldingItemTemporary](#fn-changeholdingitemtemporary) | overridable native event; callable |
| [ChangeHoldingItem](#fn-changeholdingitem) | overridable native event; callable |
| [ChangeHeadLightItem](#fn-changeheadlightitem) | overridable native event; callable |
| [AddAndChangeHoldingItem](#fn-addandchangeholdingitem) | overridable native event; callable |

<a id="fn-storeholdingitemid"></a>
### StoreHoldingItemId


<!-- auto-summary:methods:StoreHoldingItemId -->

> **Summary.** Performs store holding item identifier using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void StoreHoldingItemId();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-restoreholdingitemtemporary"></a>
### RestoreHoldingItemTemporary


<!-- auto-summary:methods:RestoreHoldingItemTemporary -->

> **Summary.** Performs restore holding item temporary using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void RestoreHoldingItemTemporary(float Delay, bool bUpdateRingMenuSelectingItemState);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Delay` | Input | `float` | — |
| `bUpdateRingMenuSelectingItemState` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-restoreholdingitemid"></a>
### RestoreHoldingItemId


<!-- auto-summary:methods:RestoreHoldingItemId -->

> **Summary.** Performs restore holding item identifier using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void RestoreHoldingItemId(int32& outItemId, bool& outIsEmptyHand, bool bDontPop);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `outItemId` | Output reference | `int32&` | — |
| `outIsEmptyHand` | Output reference | `bool&` | — |
| `bDontPop` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getholdingitemmanagercomponent"></a>
### GetHoldingItemManagerComponent


<!-- auto-summary:methods:GetHoldingItemManagerComponent -->

> **Summary.** Returns holding item manager component data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UMIAHoldingItemManagerComponent* GetHoldingItemManagerComponent() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UMIAHoldingItemManagerComponent*` | [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getholdingiteminfo"></a>
### GetHoldingItemInfo


<!-- auto-summary:methods:GetHoldingItemInfo -->

> **Summary.** Returns holding item information data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FMIAHoldingItemInfo GetHoldingItemInfo(int32 ItemId) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `int32` | — |
| Return value | Output | `FMIAHoldingItemInfo` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getholdingitemequipmontage"></a>
### GetHoldingItemEquipMontage


<!-- auto-summary:methods:GetHoldingItemEquipMontage -->

> **Summary.** Returns holding item equip montage data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
UAnimMontage* GetHoldingItemEquipMontage(int32 ItemId, bool bWantEquip) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `int32` | — |
| `bWantEquip` | Input | `bool` | — |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentholdingiteminfo"></a>
### GetCurrentHoldingItemInfo


<!-- auto-summary:methods:GetCurrentHoldingItemInfo -->

> **Summary.** Returns current holding item information data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FMIAHoldingItemInfo GetCurrentHoldingItemInfo() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FMIAHoldingItemInfo` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentholdingitem"></a>
### GetCurrentHoldingItem


<!-- auto-summary:methods:GetCurrentHoldingItem -->

> **Summary.** Returns current holding item data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
AMIAHoldingItemBase* GetCurrentHoldingItem() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `AMIAHoldingItemBase*` | [AMIAHoldingItemBase](MIAHoldingItemBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changeholdingitemtemporary"></a>
### ChangeHoldingItemTemporary


<!-- auto-summary:methods:ChangeHoldingItemTemporary -->

> **Summary.** Changes holding item temporary from supplied input.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void ChangeHoldingItemTemporary(int32 ItemId, bool bUpdateRingMenuSelectingItemState);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `int32` | — |
| `bUpdateRingMenuSelectingItemState` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changeholdingitem"></a>
### ChangeHoldingItem


<!-- auto-summary:methods:ChangeHoldingItem -->

> **Summary.** Changes holding item from supplied input.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void ChangeHoldingItem(int32 ItemId, bool bWithMotion);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `int32` | — |
| `bWithMotion` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changeheadlightitem"></a>
### ChangeHeadLightItem


<!-- auto-summary:methods:ChangeHeadLightItem -->

> **Summary.** Changes head light item from supplied input.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void ChangeHeadLightItem(int32 HatItemId);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `HatItemId` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addandchangeholdingitem"></a>
### AddAndChangeHoldingItem


<!-- auto-summary:methods:AddAndChangeHoldingItem -->

> **Summary.** Adds and change holding item to the relevant state or collection.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void AddAndChangeHoldingItem(int32 ItemId, bool bWithMotion, int32 addNum, bool bCheckRingSlot, bool bCheckBackpack, bool bCheckImportant);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `int32` | — |
| `bWithMotion` | Input | `bool` | — |
| `addNum` | Input | `int32` | — |
| `bCheckRingSlot` | Input | `bool` | — |
| `bCheckBackpack` | Input | `bool` | — |
| `bCheckImportant` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | inherits | parent / interface |
| [AMIASeekerBase](MIASeekerBase.md) | inherits | parent / interface |
