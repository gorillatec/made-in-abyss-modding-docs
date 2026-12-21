# UMIAModularCharacterComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds modular character behavior to its owning actor; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAModularCharacterComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAModularCharacterComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SwitchConditionedPartsMesh](#fn-switchconditionedpartsmesh) | callable |
| [SetVisibilityParts](#fn-setvisibilityparts) | callable |
| [SetTargetSkeletalMeshComponent](#fn-settargetskeletalmeshcomponent) | callable |
| [GetPartsId](#fn-getpartsid) | pure |
| [GetMeshComponents](#fn-getmeshcomponents) | pure |
| [GetMeshComponent](#fn-getmeshcomponent) | pure |
| [EnableCachedObject](#fn-enablecachedobject) | callable |
| [CostumePartToPartsMeshType](#fn-costumeparttopartsmeshtype) | pure |
| [Copy](#fn-copy) | callable |
| [ClearCachedObject](#fn-clearcachedobject) | callable |
| [ChangePartsMesh](#fn-changepartsmesh) | callable |
| [BP_SyncChangeWhistle](#fn-bp_syncchangewhistle) | callable |
| [BP_SyncChangePartsMesh](#fn-bp_syncchangepartsmesh) | callable |
| [BP_SyncChangeCostumeById](#fn-bp_syncchangecostumebyid) | callable |

<a id="fn-switchconditionedpartsmesh"></a>
### SwitchConditionedPartsMesh


<!-- auto-summary:methods:SwitchConditionedPartsMesh -->

> **Summary.** Updates conditional backpack and hat mesh visibility from their condition and suppression bits.

```cpp
UFUNCTION(BlueprintCallable)
void SwitchConditionedPartsMesh(bool IsEquippingBackpack);
```

**Target:** a live `UMIAModularCharacterComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `IsEquippingBackpack` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setvisibilityparts"></a>
### SetVisibilityParts


<!-- auto-summary:methods:SetVisibilityParts -->

> **Summary.** Sets visibility parts.

```cpp
UFUNCTION(BlueprintCallable)
void SetVisibilityParts(EMIAPartsMeshVisibilityPartsType Type, bool onoff);
```

**Target:** a live `UMIAModularCharacterComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Type` | Input | `EMIAPartsMeshVisibilityPartsType` | [EMIAPartsMeshVisibilityPartsType](EMIAPartsMeshVisibilityPartsType.md) |
| `onoff` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-settargetskeletalmeshcomponent"></a>
### SetTargetSkeletalMeshComponent


<!-- auto-summary:methods:SetTargetSkeletalMeshComponent -->

> **Summary.** Stores the target directly, including null.

```cpp
UFUNCTION(BlueprintCallable)
void SetTargetSkeletalMeshComponent(USkeletalMeshComponent* MeshComp);
```

**Target:** a live `UMIAModularCharacterComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MeshComp` | Input | `USkeletalMeshComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getpartsid"></a>
### GetPartsId


<!-- auto-summary:methods:GetPartsId -->

> **Summary.** Looks up the current manager ID by mesh type.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetPartsId(const EMIAPartsMeshType Type) const;
```

**Target:** a live `UMIAModularCharacterComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Type` | Input | `const EMIAPartsMeshType` | [EMIAPartsMeshType](EMIAPartsMeshType.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmeshcomponents"></a>
### GetMeshComponents


<!-- auto-summary:methods:GetMeshComponents -->

> **Summary.** Returns mesh components.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
void GetMeshComponents(const EMIAPartsMeshType Type, TArray<USkeletalMeshComponent*>& outMeshComponents) const;
```

**Target:** a live `UMIAModularCharacterComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Type` | Input | `const EMIAPartsMeshType` | [EMIAPartsMeshType](EMIAPartsMeshType.md) |
| `outMeshComponents` | Output reference | `TArray<USkeletalMeshComponent*>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmeshcomponent"></a>
### GetMeshComponent


<!-- auto-summary:methods:GetMeshComponent -->

> **Summary.** Returns mesh component.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
USkeletalMeshComponent* GetMeshComponent(const EMIAPartsMeshType Type) const;
```

**Target:** a live `UMIAModularCharacterComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Type` | Input | `const EMIAPartsMeshType` | [EMIAPartsMeshType](EMIAPartsMeshType.md) |
| Return value | Output | `USkeletalMeshComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enablecachedobject"></a>
### EnableCachedObject


<!-- auto-summary:methods:EnableCachedObject -->

> **Summary.** Has no local gameplay work; the reviewed native body only releases its value arguments.

```cpp
UFUNCTION(BlueprintCallable)
void EnableCachedObject(bool bCache);
```

**Target:** a live `UMIAModularCharacterComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bCache` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-costumeparttopartsmeshtype"></a>
### CostumePartToPartsMeshType


<!-- auto-summary:methods:CostumePartToPartsMeshType -->

> **Summary.** The six native lookup pairs map slots 0–5 to mesh types 4–9.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
EMIAPartsMeshType CostumePartToPartsMeshType(const ECostumePart costumePart) const;
```

**Target:** a live `UMIAModularCharacterComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `costumePart` | Input | `const ECostumePart` | [ECostumePart](ECostumePart.md) |
| Return value | Output | `EMIAPartsMeshType` | [EMIAPartsMeshType](EMIAPartsMeshType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-copy"></a>
### Copy


<!-- auto-summary:methods:Copy -->

> **Summary.** Uses the SDK synchronized appearance fields as current state.

```cpp
UFUNCTION(BlueprintCallable)
void Copy(const UMIAModularCharacterComponent* sourceComp, const TArray<int32>& appendAddParts);
```

**Target:** a live `UMIAModularCharacterComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `sourceComp` | Input | `const UMIAModularCharacterComponent*` | [UMIAModularCharacterComponent](MIAModularCharacterComponent.md) |
| `appendAddParts` | Input | `const TArray<int32>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-clearcachedobject"></a>
### ClearCachedObject


<!-- auto-summary:methods:ClearCachedObject -->

> **Summary.** Clears cached object.

```cpp
UFUNCTION(BlueprintCallable)
void ClearCachedObject();
```

**Target:** a live `UMIAModularCharacterComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-changepartsmesh"></a>
### ChangePartsMesh


<!-- auto-summary:methods:ChangePartsMesh -->

> **Summary.** Body assignment targets the specified component or owner character.

```cpp
UFUNCTION(BlueprintCallable)
void ChangePartsMesh(USkeletalMesh* Mesh, const EMIAPartsMeshType Type, int32 PartsId, const EGender Gender, FName SocketName, uint8 cond);
```

**Target:** a live `UMIAModularCharacterComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Mesh` | Input | `USkeletalMesh*` | — |
| `Type` | Input | `const EMIAPartsMeshType` | [EMIAPartsMeshType](EMIAPartsMeshType.md) |
| `PartsId` | Input | `int32` | — |
| `Gender` | Input | `const EGender` | [EGender](EGender.md) |
| `SocketName` | Input | `FName` | — |
| `cond` | Input | `uint8` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_syncchangewhistle"></a>
### BP_SyncChangeWhistle


<!-- auto-summary:methods:BP_SyncChangeWhistle -->

> **Summary.** Handles Blueprint sync change whistle.

```cpp
UFUNCTION(BlueprintCallable)
void BP_SyncChangeWhistle(EWhistleRank whistleRank, bool bSecondWhistle);
```

**Target:** a live `UMIAModularCharacterComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `whistleRank` | Input | `EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bSecondWhistle` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_syncchangepartsmesh"></a>
### BP_SyncChangePartsMesh


<!-- auto-summary:methods:BP_SyncChangePartsMesh -->

> **Summary.** Performs Blueprint sync change parts mesh using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void BP_SyncChangePartsMesh(const FMIACharacterAppearance Appearance, FMIAEquipCostume Costume, TArray<int32> miscAdditionalParts, bool inbNamed, bool inbRoomwear, EWhistleRank whistleRank, bool bSecondWhistle);
```

**Target:** a live `UMIAModularCharacterComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Appearance` | Input | `const FMIACharacterAppearance` | [FMIACharacterAppearance](MIACharacterAppearance.md) |
| `Costume` | Input | `FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |
| `miscAdditionalParts` | Input | `TArray<int32>` | — |
| `inbNamed` | Input | `bool` | — |
| `inbRoomwear` | Input | `bool` | — |
| `whistleRank` | Input | `EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bSecondWhistle` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_syncchangecostumebyid"></a>
### BP_SyncChangeCostumeById


<!-- auto-summary:methods:BP_SyncChangeCostumeById -->

> **Summary.** Performs Blueprint sync change costume by identifier using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void BP_SyncChangeCostumeById(const ECostumePart costumePart, int32 PartsId);
```

**Target:** a live `UMIAModularCharacterComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `costumePart` | Input | `const ECostumePart` | [ECostumePart](ECostumePart.md) |
| `PartsId` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnCompletedDelegate


<!-- auto-summary:fields:OnCompletedDelegate -->

> **Summary.** Callback invoked when completed delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAModularCharacterVoidDelegate OnCompletedDelegate;
```

Connected types: [FMIAModularCharacterVoidDelegate](MIAModularCharacterVoidDelegateDelegate.md).

### OnChangedVisibilityPartsDelegate


<!-- auto-summary:fields:OnChangedVisibilityPartsDelegate -->

> **Summary.** Callback invoked when changed visibility parts delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAModularCharacterChangedVisibilityDelegate OnChangedVisibilityPartsDelegate;
```

Connected types: [FMIAModularCharacterChangedVisibilityDelegate](MIAModularCharacterChangedVisibilityDelegateDelegate.md).

### GenericPartsMeshSourceDataSet


<!-- auto-summary:fields:GenericPartsMeshSourceDataSet -->

> **Summary.** Reference to the generic parts mesh source data set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshSourceDataSet* GenericPartsMeshSourceDataSet;
```

Connected types: [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md).

### NamedPartsMeshSourceDataSet


<!-- auto-summary:fields:NamedPartsMeshSourceDataSet -->

> **Summary.** Reference to the named parts mesh source data set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshSourceDataSet* NamedPartsMeshSourceDataSet;
```

Connected types: [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md).

### PartsMaterialSourceDataSet


<!-- auto-summary:fields:PartsMaterialSourceDataSet -->

> **Summary.** Reference to the parts material source data set object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMaterialSourceDataSet* PartsMaterialSourceDataSet;
```

Connected types: [UMIAPartsMaterialSourceDataSet](MIAPartsMaterialSourceDataSet.md).

### bForceAllMipStreaming


<!-- auto-summary:fields:bForceAllMipStreaming -->

> **Summary.** Boolean flag for force all mip streaming.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bForceAllMipStreaming;
```

### bDefaultConstruction


<!-- auto-summary:fields:bDefaultConstruction -->

> **Summary.** Boolean flag for default construction.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDefaultConstruction;
```

### bNamed


<!-- auto-summary:fields:bNamed -->

> **Summary.** Boolean flag for named.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNamed;
```

### bRoomwear


<!-- auto-summary:fields:bRoomwear -->

> **Summary.** Boolean flag for roomwear.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bRoomwear;
```

### DefaultWhistleRank


<!-- auto-summary:fields:DefaultWhistleRank -->

> **Summary.** Category or mode used for default whistle rank.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWhistleRank DefaultWhistleRank;
```

Connected types: [EWhistleRank](EWhistleRank.md).

### bDefaultSecondWhistle


<!-- auto-summary:fields:bDefaultSecondWhistle -->

> **Summary.** Boolean flag for default second whistle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDefaultSecondWhistle;
```

### DefaultAppearance


<!-- auto-summary:fields:DefaultAppearance -->

> **Summary.** Stored default appearance value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterAppearance DefaultAppearance;
```

Connected types: [FMIACharacterAppearance](MIACharacterAppearance.md).

### DefaultCostume


<!-- auto-summary:fields:DefaultCostume -->

> **Summary.** Stored default costume value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEquipCostume DefaultCostume;
```

Connected types: [FMIAEquipCostume](MIAEquipCostume.md).

### DefaultMiscAdditionalParts


<!-- auto-summary:fields:DefaultMiscAdditionalParts -->

> **Summary.** Collection of default misc additional parts values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> DefaultMiscAdditionalParts;
```

### RefFaceMeshManager


<!-- auto-summary:fields:RefFaceMeshManager -->

> **Summary.** Reference to the ref face mesh manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefFaceMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefHairMeshManager


<!-- auto-summary:fields:RefHairMeshManager -->

> **Summary.** Reference to the ref hair mesh manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefHairMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefHatMeshManager


<!-- auto-summary:fields:RefHatMeshManager -->

> **Summary.** Reference to the ref hat mesh manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefHatMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefTopsMeshManager


<!-- auto-summary:fields:RefTopsMeshManager -->

> **Summary.** Reference to the ref tops mesh manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefTopsMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefBottomsMeshManager


<!-- auto-summary:fields:RefBottomsMeshManager -->

> **Summary.** Reference to the ref bottoms mesh manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefBottomsMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefGloveMeshManager


<!-- auto-summary:fields:RefGloveMeshManager -->

> **Summary.** Reference to the ref glove mesh manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefGloveMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefBootsMeshManager


<!-- auto-summary:fields:RefBootsMeshManager -->

> **Summary.** Reference to the ref boots mesh manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefBootsMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefBackpackMeshManager


<!-- auto-summary:fields:RefBackpackMeshManager -->

> **Summary.** Reference to the ref backpack mesh manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefBackpackMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefWhistleMeshManager


<!-- auto-summary:fields:RefWhistleMeshManager -->

> **Summary.** Reference to the ref whistle mesh manager object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefWhistleMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefMiscMeshManagers


<!-- auto-summary:fields:RefMiscMeshManagers -->

> **Summary.** Collection of ref misc mesh managers values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UMIAPartsMeshManager*> RefMiscMeshManagers;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### PartsMeshManagerBodies


<!-- auto-summary:fields:PartsMeshManagerBodies -->

> **Summary.** Collection of parts mesh manager bodies values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UMIAPartsMeshManager*> PartsMeshManagerBodies;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### CachedObjects


<!-- auto-summary:fields:CachedObjects -->

> **Summary.** Collection of cached objects values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UObject*> CachedObjects;
```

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
| [AMIAAISupporterBase](MIAAISupporterBase.md) | property | `ModularCharacterComponent` |
| [AMIACaptureCharacter](MIACaptureCharacter.md) | property | `ModCharaComponent` |
| [AMIAPhantomActor](MIAPhantomActor.md) | property | `ModularCharacterComponent` |
| [AMIASeekerBase](MIASeekerBase.md) | property | `ModularCharacterComponent` |
| [AMIATestModularCharacter](MIATestModularCharacter.md) | property | `ModCharaComponent` |
| [UMIAAsyncLoadModularCharacter](MIAAsyncLoadModularCharacter.md) | Input | [AsyncChangeCostumeById / modCharaComp](MIAAsyncLoadModularCharacter.md#fn-asyncchangecostumebyid) |
| [UMIAAsyncLoadModularCharacter](MIAAsyncLoadModularCharacter.md) | Input | [AsyncChangePartsMesh / modCharaComp](MIAAsyncLoadModularCharacter.md#fn-asyncchangepartsmesh) |
| [UMIAAsyncLoadModularCharacter](MIAAsyncLoadModularCharacter.md) | Input | [AsyncChangeWhistle / modCharaComp](MIAAsyncLoadModularCharacter.md#fn-asyncchangewhistle) |
| [UMIACharacterInterface](MIACharacterInterface.md) | returns | [GetModularCharacterComponent](MIACharacterInterface.md#fn-getmodularcharactercomponent) |
