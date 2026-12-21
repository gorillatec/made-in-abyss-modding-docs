# UMIAHoldingItemManagerComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 62 · C++ access: `public` · callable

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

Header line 65 · C++ access: `public` · callable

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

Header line 68 · C++ access: `public` · callable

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

Header line 71 · C++ access: `public` · pure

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

Header line 74 · C++ access: `public` · pure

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

Header line 77 · C++ access: `public` · callable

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

Header line 80 · C++ access: `public` · callable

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

Header line 83 · C++ access: `public` · callable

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

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAHoldingItemInfoSet* InfoSet;
```

Connected types: [UMIAHoldingItemInfoSet](MIAHoldingItemInfoSet.md).

### MontageInfoSet

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAHoldingItemMontageInfoSet* MontageInfoSet;
```

Connected types: [UMIAHoldingItemMontageInfoSet](MIAHoldingItemMontageInfoSet.md).

### SpawnedItems

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, AMIAHoldingItemBase*> SpawnedItems;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### KeepEquippedItems

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, AMIAHoldingItemBase*> KeepEquippedItems;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### CurrentHoldingItem

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAHoldingItemBase* CurrentHoldingItem;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### CurrentHeadLightItem

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAHoldingItemBase* CurrentHeadLightItem;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### CurrentWhistleItem

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAHoldingItemBase* CurrentWhistleItem;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### OnAttachedDelegate

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHoldingItemManagerComponentDelegate OnAttachedDelegate;
```

Connected types: [FMIAHoldingItemManagerComponentDelegate](MIAHoldingItemManagerComponentDelegateDelegate.md).

### OnDetachedDelegate

Header line 49 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAHoldingItemManagerDetachDelegate OnDetachedDelegate;
```

Connected types: [FMIAHoldingItemManagerDetachDelegate](MIAHoldingItemManagerDetachDelegateDelegate.md).

### PassiveItems

Header line 53 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSet<AMIAHoldingItemBase*> PassiveItems;
```

Connected types: [AMIAHoldingItemBase](MIAHoldingItemBase.md).

### TargetSkeletalMeshComp

Header line 56 · C++ `protected` · read/write in Blueprint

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
