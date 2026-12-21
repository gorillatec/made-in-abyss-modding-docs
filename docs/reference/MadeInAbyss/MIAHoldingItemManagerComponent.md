# UMIAHoldingItemManagerComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Coordinates holding item objects and lifecycle; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItemManagerComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAHoldingItemManagerComponent : public UActorComponent, public IMIAGameplayTagsNotify, public IMIAPlayParticleEffectInterface
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)
- [IMIAGameplayTagsNotify](MIAGameplayTagsNotify.md)
- [IMIAPlayParticleEffectInterface](MIAPlayParticleEffectInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetTargetSkeletalMeshComponent](#fn-settargetskeletalmeshcomponent) | callable |
| [SetOverrideAttachSocket](#fn-setoverrideattachsocket) | callable |
| [SetHide](#fn-sethide) | callable |
| [GetEquipMontage](#fn-getequipmontage) | pure |
| [GetCurrentHeadLightItem](#fn-getcurrentheadlightitem) | pure |
| [DisableItem](#fn-disableitem) | callable |
| [Copy](#fn-copy) | callable |
| [ChangeHoldingItem](#fn-changeholdingitem) | callable |

<a id="fn-settargetskeletalmeshcomponent"></a>
### SetTargetSkeletalMeshComponent


<!-- auto-summary:methods:SetTargetSkeletalMeshComponent -->

> **Summary.** Stores the target component directly, including null.

```cpp
UFUNCTION(BlueprintCallable)
void SetTargetSkeletalMeshComponent(USkeletalMeshComponent* MeshComp);
```

**Target:** a live `UMIAHoldingItemManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MeshComp` | Input | `USkeletalMeshComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setoverrideattachsocket"></a>
### SetOverrideAttachSocket


<!-- auto-summary:methods:SetOverrideAttachSocket -->

> **Summary.** Stores all three native attachment overrides.

```cpp
UFUNCTION(BlueprintCallable)
void SetOverrideAttachSocket(FName SocketName, FVector attachOffsetLoc, FRotator attachOffsetRot);
```

**Target:** a live `UMIAHoldingItemManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SocketName` | Input | `FName` | — |
| `attachOffsetLoc` | Input | `FVector` | — |
| `attachOffsetRot` | Input | `FRotator` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-sethide"></a>
### SetHide


<!-- auto-summary:methods:SetHide -->

> **Summary.** Sets or updates hide.

```cpp
UFUNCTION(BlueprintCallable)
void SetHide(bool bHide);
```

**Target:** a live `UMIAHoldingItemManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bHide` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getequipmontage"></a>
### GetEquipMontage


<!-- auto-summary:methods:GetEquipMontage -->

> **Summary.** Native cached item ID lookup uses SDK row arrays and aliases.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UAnimMontage* GetEquipMontage(int32 ItemId, bool bWantEuip, EMIAHoldingItemMontageType Type) const;
```

**Target:** a live `UMIAHoldingItemManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `int32` | — |
| `bWantEuip` | Input | `bool` | — |
| `Type` | Input | `EMIAHoldingItemMontageType` | [EMIAHoldingItemMontageType](EMIAHoldingItemMontageType.md) |
| Return value | Output | `UAnimMontage*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentheadlightitem"></a>
### GetCurrentHeadLightItem


<!-- auto-summary:methods:GetCurrentHeadLightItem -->

> **Summary.** Returns current head light item.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
AMIAHoldingItemBase* GetCurrentHeadLightItem() const;
```

**Target:** a live `UMIAHoldingItemManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `AMIAHoldingItemBase*` | [AMIAHoldingItemBase](MIAHoldingItemBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-disableitem"></a>
### DisableItem


<!-- auto-summary:methods:DisableItem -->

> **Summary.** Disables item behavior.

```cpp
UFUNCTION(BlueprintCallable)
void DisableItem(FGameplayTag ItemTag, bool bDisable);
```

**Target:** a live `UMIAHoldingItemManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemTag` | Input | `FGameplayTag` | — |
| `bDisable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-copy"></a>
### Copy


<!-- auto-summary:methods:Copy -->

> **Summary.** The source item supplies its ID.

```cpp
UFUNCTION(BlueprintCallable)
void Copy(const UMIAHoldingItemManagerComponent* sourceComp, bool bCopyHeadLight);
```

**Target:** a live `UMIAHoldingItemManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `sourceComp` | Input | `const UMIAHoldingItemManagerComponent*` | [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md) |
| `bCopyHeadLight` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changeholdingitem"></a>
### ChangeHoldingItem


<!-- auto-summary:methods:ChangeHoldingItem -->

> **Summary.** Switches the active held item and updates its associated item record.

```cpp
UFUNCTION(BlueprintCallable)
void ChangeHoldingItem(int32 ItemId);
```

**Target:** a live `UMIAHoldingItemManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemId` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### InfoSet


<!-- auto-summary:fields:InfoSet -->

> **Summary.** Reference to the information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAHoldingItemInfoSet* InfoSet;
```

Connected types: [UMIAHoldingItemInfoSet](MIAHoldingItemInfoSet.md).

### MontageInfoSet


<!-- auto-summary:fields:MontageInfoSet -->

> **Summary.** Reference to the montage information set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAHoldingItemMontageInfoSet* MontageInfoSet;
```

Connected types: [UMIAHoldingItemMontageInfoSet](MIAHoldingItemMontageInfoSet.md).

### SpawnedItems


<!-- auto-summary:fields:SpawnedItems -->

> **Summary.** Lookup table for spawned items.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, AMIAHoldingItemBase*> SpawnedItems;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### KeepEquippedItems


<!-- auto-summary:fields:KeepEquippedItems -->

> **Summary.** Lookup table for keep equipped items.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, AMIAHoldingItemBase*> KeepEquippedItems;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### CurrentHoldingItem


<!-- auto-summary:fields:CurrentHoldingItem -->

> **Summary.** Reference to the current holding item object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAHoldingItemBase* CurrentHoldingItem;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### CurrentHeadLightItem


<!-- auto-summary:fields:CurrentHeadLightItem -->

> **Summary.** Reference to the current head light item object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAHoldingItemBase* CurrentHeadLightItem;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### CurrentWhistleItem


<!-- auto-summary:fields:CurrentWhistleItem -->

> **Summary.** Reference to the current whistle item object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAHoldingItemBase* CurrentWhistleItem;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### OnAttachedDelegate


<!-- auto-summary:fields:OnAttachedDelegate -->

> **Summary.** Callback invoked when attached delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHoldingItemManagerComponentDelegate OnAttachedDelegate;
```

Connected types: [FMIAHoldingItemManagerComponentDelegate](MIAHoldingItemManagerComponentDelegateDelegate.md).

### OnDetachedDelegate


<!-- auto-summary:fields:OnDetachedDelegate -->

> **Summary.** Callback invoked when detached delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHoldingItemManagerDetachDelegate OnDetachedDelegate;
```

Connected types: [FMIAHoldingItemManagerDetachDelegate](MIAHoldingItemManagerDetachDelegateDelegate.md).

### PassiveItems


<!-- auto-summary:fields:PassiveItems -->

> **Summary.** Collection of passive items values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSet<AMIAHoldingItemBase*> PassiveItems;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### TargetSkeletalMeshComp


<!-- auto-summary:fields:TargetSkeletalMeshComp -->

> **Summary.** Reference to the target skeletal mesh comp object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USkeletalMeshComponent* TargetSkeletalMeshComp;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | property | `HoldingItemManagerComponent` |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | property | `HoldingItemManagerComponent` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `HoldingItemManagerComponent` |
| [UMIAHoldingItemComponent](MIAHoldingItemComponent.md) | property | `RefManager` |
| [UMIAHoldingItemInterface](MIAHoldingItemInterface.md) | returns | [GetHoldingItemManagerComponent](MIAHoldingItemInterface.md#fn-getholdingitemmanagercomponent) |
