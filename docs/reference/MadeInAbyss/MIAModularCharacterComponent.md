# UMIAModularCharacterComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 112 · C++ access: `public` · callable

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

Header line 115 · C++ access: `public` · callable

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

Header line 118 · C++ access: `public` · callable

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

Header line 121 · C++ access: `public` · pure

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

Header line 124 · C++ access: `public` · pure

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

Header line 127 · C++ access: `public` · pure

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

Header line 130 · C++ access: `public` · callable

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

Header line 133 · C++ access: `public` · pure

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

Header line 136 · C++ access: `public` · callable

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

Header line 139 · C++ access: `public` · callable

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

Header line 142 · C++ access: `public` · callable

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

Header line 145 · C++ access: `public` · callable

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

Header line 148 · C++ access: `public` · callable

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

Header line 151 · C++ access: `public` · callable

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

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAModularCharacterVoidDelegate OnCompletedDelegate;
```

Connected types: [FMIAModularCharacterVoidDelegate](MIAModularCharacterVoidDelegateDelegate.md).

### OnChangedVisibilityPartsDelegate

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAModularCharacterChangedVisibilityDelegate OnChangedVisibilityPartsDelegate;
```

Connected types: [FMIAModularCharacterChangedVisibilityDelegate](MIAModularCharacterChangedVisibilityDelegateDelegate.md).

### GenericPartsMeshSourceDataSet

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshSourceDataSet* GenericPartsMeshSourceDataSet;
```

Connected types: [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md).

### NamedPartsMeshSourceDataSet

Header line 36 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshSourceDataSet* NamedPartsMeshSourceDataSet;
```

Connected types: [UMIAPartsMeshSourceDataSet](MIAPartsMeshSourceDataSet.md).

### PartsMaterialSourceDataSet

Header line 39 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMaterialSourceDataSet* PartsMaterialSourceDataSet;
```

Connected types: [UMIAPartsMaterialSourceDataSet](MIAPartsMaterialSourceDataSet.md).

### bForceAllMipStreaming

Header line 42 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bForceAllMipStreaming;
```

### bDefaultConstruction

Header line 45 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDefaultConstruction;
```

### bNamed

Header line 48 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bNamed;
```

### bRoomwear

Header line 51 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bRoomwear;
```

### DefaultWhistleRank

Header line 54 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWhistleRank DefaultWhistleRank;
```

Connected types: [EWhistleRank](EWhistleRank.md).

### bDefaultSecondWhistle

Header line 57 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDefaultSecondWhistle;
```

### DefaultAppearance

Header line 60 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterAppearance DefaultAppearance;
```

Connected types: [FMIACharacterAppearance](MIACharacterAppearance.md).

### DefaultCostume

Header line 63 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEquipCostume DefaultCostume;
```

Connected types: [FMIAEquipCostume](MIAEquipCostume.md).

### DefaultMiscAdditionalParts

Header line 66 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> DefaultMiscAdditionalParts;
```

### RefFaceMeshManager

Header line 69 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefFaceMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefHairMeshManager

Header line 72 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefHairMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefHatMeshManager

Header line 75 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefHatMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefTopsMeshManager

Header line 78 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefTopsMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefBottomsMeshManager

Header line 81 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefBottomsMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefGloveMeshManager

Header line 84 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefGloveMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefBootsMeshManager

Header line 87 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefBootsMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefBackpackMeshManager

Header line 90 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefBackpackMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefWhistleMeshManager

Header line 93 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMIAPartsMeshManager* RefWhistleMeshManager;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### RefMiscMeshManagers

Header line 96 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UMIAPartsMeshManager*> RefMiscMeshManagers;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### PartsMeshManagerBodies

Header line 99 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UMIAPartsMeshManager*> PartsMeshManagerBodies;
```

Connected types: [UMIAPartsMeshManager](MIAPartsMeshManager.md).

### CachedObjects

Header line 103 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<UObject*> CachedObjects;
```

### TargetSkeletalMeshComp

Header line 106 · C++ `protected` · read/write in Blueprint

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
