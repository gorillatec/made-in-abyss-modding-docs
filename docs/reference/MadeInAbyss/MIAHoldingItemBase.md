# AMIAHoldingItemBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 53 · C++ access: `public` · callable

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

Header line 56 · C++ access: `public` · callable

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

Header line 59 · C++ access: `public` · callable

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

Header line 62 · C++ access: `public` · callable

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

Header line 65 · C++ access: `public` · pure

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

Header line 68 · C++ access: `public` · pure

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

Header line 71 · C++ access: `public` · callable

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

Header line 74 · C++ access: `public` · callable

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

Header line 77 · C++ access: `public` · pure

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

Header line 80 · C++ access: `public` · pure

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

Header line 83 · C++ access: `public` · pure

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

Header line 86 · C++ access: `public` · pure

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

Header line 89 · C++ access: `public` · pure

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

Header line 92 · C++ access: `public` · callable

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

Header line 95 · C++ access: `public` · pure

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

Header line 98 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 101 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 104 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 107 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 110 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 113 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 116 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 119 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 24 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UArrowComponent* ArrowComponent;
```

### SkeletalMeshComponent

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USkeletalMeshComponent* SkeletalMeshComponent;
```

### StaticMeshComponent

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UStaticMeshComponent* StaticMeshComponent;
```

### UCelCharaComponent

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UUCelCharaComponent* UCelCharaComponent;
```

Connected types: [UUCelCharaComponent](UCelCharaComponent.md).

### Capacity

Header line 36 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Capacity;
```

### MaxCapacity

Header line 39 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxCapacity;
```

### bInvalid

Header line 42 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInvalid;
```

### bHide

Header line 45 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bHide;
```

### SoundAsset

Header line 48 · C++ `public` · read/write in Blueprint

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
