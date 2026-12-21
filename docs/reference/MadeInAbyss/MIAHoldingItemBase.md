# AMIAHoldingItemBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared holding item behavior and data; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItemBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAHoldingItemBase : public AActor, public IMIAEventInterface, public IMIAGameplayTagsNotify
```

## Inheritance and interfaces

- `AActor` (engine/external)
- [IMIAEventInterface](MIAEventInterface.md)
- [IMIAGameplayTagsNotify](MIAGameplayTagsNotify.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetGenericPurposeInteger](#fn-setgenericpurposeinteger) | callable |
| [SetCapacity](#fn-setcapacity) | callable |
| [Reload](#fn-reload) | callable |
| [PlaySe](#fn-playse) | callable |
| [IsLoadedBullet](#fn-isloadedbullet) | pure |
| [IsEmpty](#fn-isempty) | pure |
| [Invalidate](#fn-invalidate) | callable |
| [Hide](#fn-hide) | callable |
| [GetMaxCapacity](#fn-getmaxcapacity) | pure |
| [GetItemTag](#fn-getitemtag) | pure |
| [GetItemId](#fn-getitemid) | pure |
| [GetGenericPurposeInteger](#fn-getgenericpurposeinteger) | pure |
| [GetCapacity](#fn-getcapacity) | pure |
| [ConsumeBullet](#fn-consumebullet) | callable |
| [CanReload](#fn-canreload) | pure |
| [BP_OnThrew](#fn-bp_onthrew) | Blueprint implementation event; callable |
| [BP_OnSpawned](#fn-bp_onspawned) | Blueprint implementation event; callable |
| [BP_OnSequenceStart](#fn-bp_onsequencestart) | Blueprint implementation event; callable |
| [BP_OnSequenceEnd](#fn-bp_onsequenceend) | Blueprint implementation event; callable |
| [BP_OnPreAttach](#fn-bp_onpreattach) | Blueprint implementation event; callable |
| [BP_OnGot](#fn-bp_ongot) | Blueprint implementation event; callable |
| [BP_OnDetached](#fn-bp_ondetached) | Blueprint implementation event; callable |
| [BP_OnAttached](#fn-bp_onattached) | Blueprint implementation event; callable |

<a id="fn-setgenericpurposeinteger"></a>
### SetGenericPurposeInteger


<!-- auto-summary:methods:SetGenericPurposeInteger -->

> **Summary.** Sets or updates generic purpose integer.

```cpp
UFUNCTION(BlueprintCallable)
void SetGenericPurposeInteger(int32 idx, int32 Val);
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `idx` | Input | `int32` | — |
| `Val` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setcapacity"></a>
### SetCapacity


<!-- auto-summary:methods:SetCapacity -->

> **Summary.** Only the upper bound is clamped.

```cpp
UFUNCTION(BlueprintCallable)
void SetCapacity(float inCapacity);
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `inCapacity` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-reload"></a>
### Reload


<!-- auto-summary:methods:Reload -->

> **Summary.** Performs reload using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
int32 Reload();
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-playse"></a>
### PlaySe


<!-- auto-summary:methods:PlaySe -->

> **Summary.** Starts se playback or behavior.

```cpp
UFUNCTION(BlueprintCallable)
UAudioComponent* PlaySe(int32 ID, FVector Location);
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `int32` | — |
| `Location` | Input | `FVector` | — |
| Return value | Output | `UAudioComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isloadedbullet"></a>
### IsLoadedBullet


<!-- auto-summary:methods:IsLoadedBullet -->

> **Summary.** Reports whether loaded bullet is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsLoadedBullet() const;
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isempty"></a>
### IsEmpty


<!-- auto-summary:methods:IsEmpty -->

> **Summary.** Reports whether empty is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsEmpty() const;
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-invalidate"></a>
### Invalidate


<!-- auto-summary:methods:Invalidate -->

> **Summary.** Handles invalidate.

```cpp
UFUNCTION(BlueprintCallable)
void Invalidate(bool flg);
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `flg` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hide"></a>
### Hide


<!-- auto-summary:methods:Hide -->

> **Summary.** Hides or shows the held item and its attached components.

```cpp
UFUNCTION(BlueprintCallable)
void Hide(bool flg);
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `flg` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmaxcapacity"></a>
### GetMaxCapacity


<!-- auto-summary:methods:GetMaxCapacity -->

> **Summary.** Returns max capacity data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetMaxCapacity() const;
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemtag"></a>
### GetItemTag


<!-- auto-summary:methods:GetItemTag -->

> **Summary.** Returns held item tag.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FGameplayTag GetItemTag() const;
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FGameplayTag` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getitemid"></a>
### GetItemId


<!-- auto-summary:methods:GetItemId -->

> **Summary.** Returns held item id.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetItemId() const;
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getgenericpurposeinteger"></a>
### GetGenericPurposeInteger


<!-- auto-summary:methods:GetGenericPurposeInteger -->

> **Summary.** Returns generic purpose integer.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetGenericPurposeInteger(int32 idx) const;
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `idx` | Input | `int32` | — |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcapacity"></a>
### GetCapacity


<!-- auto-summary:methods:GetCapacity -->

> **Summary.** Returns capacity data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
float GetCapacity() const;
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-consumebullet"></a>
### ConsumeBullet


<!-- auto-summary:methods:ConsumeBullet -->

> **Summary.** Performs consume bullet using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void ConsumeBullet();
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-canreload"></a>
### CanReload


<!-- auto-summary:methods:CanReload -->

> **Summary.** Checks whether reload is allowed.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool CanReload() const;
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onthrew"></a>
### BP_OnThrew


<!-- auto-summary:methods:BP_OnThrew -->

> **Summary.** Performs Blueprint on threw using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnThrew(AMIAProjectileBase* threwActor);
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `threwActor` | Input | `AMIAProjectileBase*` | [AMIAProjectileBase](MIAProjectileBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onspawned"></a>
### BP_OnSpawned


<!-- auto-summary:methods:BP_OnSpawned -->

> **Summary.** Performs Blueprint on spawned using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnSpawned();
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onsequencestart"></a>
### BP_OnSequenceStart


<!-- auto-summary:methods:BP_OnSequenceStart -->

> **Summary.** Performs Blueprint on sequence start using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnSequenceStart();
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onsequenceend"></a>
### BP_OnSequenceEnd


<!-- auto-summary:methods:BP_OnSequenceEnd -->

> **Summary.** Performs Blueprint on sequence end using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnSequenceEnd();
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onpreattach"></a>
### BP_OnPreAttach


<!-- auto-summary:methods:BP_OnPreAttach -->

> **Summary.** Performs Blueprint on pre attach using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnPreAttach(const FName InSocketName, const FVector inOffsetLoc, const FRotator inOffsetRot, FName& outSocketName, FVector& outOffsetLoc, FRotator& outOffsetRot);
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InSocketName` | Input | `const FName` | — |
| `inOffsetLoc` | Input | `const FVector` | — |
| `inOffsetRot` | Input | `const FRotator` | — |
| `outSocketName` | Output reference | `FName&` | — |
| `outOffsetLoc` | Output reference | `FVector&` | — |
| `outOffsetRot` | Output reference | `FRotator&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_ongot"></a>
### BP_OnGot


<!-- auto-summary:methods:BP_OnGot -->

> **Summary.** Performs Blueprint on got using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnGot(AMIAGimmickBase* gotGimmick);
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `gotGimmick` | Input | `AMIAGimmickBase*` | [AMIAGimmickBase](MIAGimmickBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_ondetached"></a>
### BP_OnDetached


<!-- auto-summary:methods:BP_OnDetached -->

> **Summary.** Performs Blueprint on detached using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnDetached();
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onattached"></a>
### BP_OnAttached


<!-- auto-summary:methods:BP_OnAttached -->

> **Summary.** Performs Blueprint on attached using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnAttached();
```

**Target:** a live `AMIAHoldingItemBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ArrowComponent


<!-- auto-summary:fields:ArrowComponent -->

> **Summary.** Reference to the arrow component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UArrowComponent* ArrowComponent;
```

### SkeletalMeshComponent


<!-- auto-summary:fields:SkeletalMeshComponent -->

> **Summary.** Reference to the skeletal mesh component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USkeletalMeshComponent* SkeletalMeshComponent;
```

### StaticMeshComponent


<!-- auto-summary:fields:StaticMeshComponent -->

> **Summary.** Reference to the static mesh component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UStaticMeshComponent* StaticMeshComponent;
```

### UCelCharaComponent


<!-- auto-summary:fields:UCelCharaComponent -->

> **Summary.** Reference to the u cel chara component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UUCelCharaComponent* UCelCharaComponent;
```

Connected types: [UUCelCharaComponent](UCelCharaComponent.md).

### Capacity


<!-- auto-summary:fields:Capacity -->

> **Summary.** Numeric value for capacity.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Capacity;
```

### MaxCapacity


<!-- auto-summary:fields:MaxCapacity -->

> **Summary.** Numeric value for max capacity.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxCapacity;
```

### bInvalid


<!-- auto-summary:fields:bInvalid -->

> **Summary.** Boolean flag for invalid.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInvalid;
```

### bHide


<!-- auto-summary:fields:bHide -->

> **Summary.** Boolean flag for hide.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bHide;
```

### SoundAsset


<!-- auto-summary:fields:SoundAsset -->

> **Summary.** Reference to the sound asset object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
USoundCue* SoundAsset;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | property | `RefWeapon` |
| [AMIAHoldingItemWithAsyncLoadBase](MIAHoldingItemWithAsyncLoadBase.md) | inherits | parent / interface |
| [AMIAHoldingItem_FieldScopeBase](MIAHoldingItem_FieldScopeBase.md) | inherits | parent / interface |
| [AMIAHoldingItem_FishingRodBase](MIAHoldingItem_FishingRodBase.md) | inherits | parent / interface |
| [AMIAHoldingItem_MeleeWeaponBase](MIAHoldingItem_MeleeWeaponBase.md) | inherits | parent / interface |
| [AMIAHoldingItem_WithReuseTimeBase](MIAHoldingItem_WithReuseTimeBase.md) | inherits | parent / interface |
| [FMIAHeadLightItemInfo](MIAHeadLightItemInfo.md) | property | `HoldingHeadLightItemClass` |
| [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) | property | `HoldingItemClass` |
| [FMIAHoldingItemSimilarInfo](MIAHoldingItemSimilarInfo.md) | property | `HoldingItemClass` |
| [FMIAHoldingItemSimilarInfo](MIAHoldingItemSimilarInfo.md) | property | `ItemClass` |
| [UMIAGA_Player_UseItemWithReuseTimeBase](MIAGA_Player_UseItemWithReuseTimeBase.md) | property | `RefHoldingItem` |
| [UMIAHoldingItemComponent](MIAHoldingItemComponent.md) | property | `EquippedItems` |
| [UMIAHoldingItemComponent](MIAHoldingItemComponent.md) | property | `KeepEquippedItems` |
| [UMIAHoldingItemInterface](MIAHoldingItemInterface.md) | returns | [GetCurrentHoldingItem](MIAHoldingItemInterface.md#fn-getcurrentholdingitem) |
| [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md) | property | `CurrentHeadLightItem` |
| [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md) | property | `CurrentHoldingItem` |
| [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md) | property | `CurrentWhistleItem` |
| [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md) | property | `KeepEquippedItems` |
| [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md) | property | `PassiveItems` |
| [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md) | property | `SpawnedItems` |
| [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md) | returns | [GetCurrentHeadLightItem](MIAHoldingItemManagerComponent.md#fn-getcurrentheadlightitem) |
| [UMIAHoldingItem_DataAsset](MIAHoldingItem_DataAsset.md) | property | `HoldingItemClass` |
