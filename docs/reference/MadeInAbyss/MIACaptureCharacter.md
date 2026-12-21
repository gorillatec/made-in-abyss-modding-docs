# AMIACaptureCharacter

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines capture character gameplay or editor data and behavior; extends character.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACaptureCharacter">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIACaptureCharacter : public ACharacter
```

## Inheritance and interfaces

- `ACharacter` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [ShowParts](#fn-showparts) | Blueprint implementation event; callable |
| [SetRuckId](#fn-setruckid) | callable |
| [SetRequestToGeneratedInfo](#fn-setrequesttogeneratedinfo) | callable |
| [SetRequestInfo](#fn-setrequestinfo) | callable |
| [SetIdleWalkRun](#fn-setidlewalkrun) | callable |
| [SetGeneratedInfo](#fn-setgeneratedinfo) | callable |
| [SetFixedFlag](#fn-setfixedflag) | callable |
| [SetBleedingFlag](#fn-setbleedingflag) | callable |
| [SetBleeding](#fn-setbleeding) | callable |
| [RequestNamedChara](#fn-requestnamedchara) | Blueprint implementation event; callable |
| [RequestHelloPlayer](#fn-requesthelloplayer) | Blueprint implementation event; callable |
| [RequestGenericChara](#fn-requestgenericchara) | Blueprint implementation event; callable |
| [OnDetachedHoldingItem](#fn-ondetachedholdingitem) | callable |
| [OnCompletedModularCharacter](#fn-oncompletedmodularcharacter) | callable |
| [OnAttachedHoldingItem](#fn-onattachedholdingitem) | callable |
| [LoadCharacter](#fn-loadcharacter) | Blueprint implementation event; callable |
| [IsSameRequest](#fn-issamerequest) | pure |
| [InitNamedChara](#fn-initnamedchara) | Blueprint implementation event; callable |
| [InitHelloPlayer](#fn-inithelloplayer) | Blueprint implementation event; callable |
| [InitGenericChara](#fn-initgenericchara) | Blueprint implementation event; callable |

<a id="fn-showparts"></a>
### ShowParts


<!-- auto-summary:methods:ShowParts -->

> **Summary.** Shows parts in the current view.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool ShowParts(const bool bFlag);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setruckid"></a>
### SetRuckId


<!-- auto-summary:methods:SetRuckId -->

> **Summary.** Sets ruck id.

```cpp
UFUNCTION(BlueprintCallable)
FMIAEquipCostume SetRuckId(const FMIAEquipCostume InCostume, const int32 RuckId);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InCostume` | Input | `const FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |
| `RuckId` | Input | `const int32` | — |
| Return value | Output | `FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setrequesttogeneratedinfo"></a>
### SetRequestToGeneratedInfo


<!-- auto-summary:methods:SetRequestToGeneratedInfo -->

> **Summary.** Sets request to generated info.

```cpp
UFUNCTION(BlueprintCallable)
void SetRequestToGeneratedInfo();
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setrequestinfo"></a>
### SetRequestInfo


<!-- auto-summary:methods:SetRequestInfo -->

> **Summary.** Sets request info.

```cpp
UFUNCTION(BlueprintCallable)
void SetRequestInfo(const FMIACharacterAppearance InAppearance, const FMIAEquipCostume InCostume, const TArray<int32>& InParts, const bool bInNamed, const int32 InCharaId, const bool bInPlayer, const EWhistleRank InWhistleRank, const bool bInSecondWhistle, const bool bInRoomWear);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAppearance` | Input | `const FMIACharacterAppearance` | [FMIACharacterAppearance](MIACharacterAppearance.md) |
| `InCostume` | Input | `const FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |
| `InParts` | Input | `const TArray<int32>&` | — |
| `bInNamed` | Input | `const bool` | — |
| `InCharaId` | Input | `const int32` | — |
| `bInPlayer` | Input | `const bool` | — |
| `InWhistleRank` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bInSecondWhistle` | Input | `const bool` | — |
| `bInRoomWear` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setidlewalkrun"></a>
### SetIdleWalkRun


<!-- auto-summary:methods:SetIdleWalkRun -->

> **Summary.** Sets idle walk run.

```cpp
UFUNCTION(BlueprintCallable)
void SetIdleWalkRun(UBlendSpaceBase* Asset);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Asset` | Input | `UBlendSpaceBase*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setgeneratedinfo"></a>
### SetGeneratedInfo


<!-- auto-summary:methods:SetGeneratedInfo -->

> **Summary.** Sets generated info.

```cpp
UFUNCTION(BlueprintCallable)
void SetGeneratedInfo(const FMIACharacterAppearance InAppearance, const FMIAEquipCostume InCostume, const TArray<int32>& InParts, const bool bInNamed, const int32 InCharaId, const bool bInPlayer, const EWhistleRank InWhistleRank, const bool bInSecondWhistle, const bool bInRoomWear);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAppearance` | Input | `const FMIACharacterAppearance` | [FMIACharacterAppearance](MIACharacterAppearance.md) |
| `InCostume` | Input | `const FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |
| `InParts` | Input | `const TArray<int32>&` | — |
| `bInNamed` | Input | `const bool` | — |
| `InCharaId` | Input | `const int32` | — |
| `bInPlayer` | Input | `const bool` | — |
| `InWhistleRank` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bInSecondWhistle` | Input | `const bool` | — |
| `bInRoomWear` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setfixedflag"></a>
### SetFixedFlag


<!-- auto-summary:methods:SetFixedFlag -->

> **Summary.** Sets fixed flag.

```cpp
UFUNCTION(BlueprintCallable)
void SetFixedFlag(const bool bFlag);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setbleedingflag"></a>
### SetBleedingFlag


<!-- auto-summary:methods:SetBleedingFlag -->

> **Summary.** Sets bleeding flag.

```cpp
UFUNCTION(BlueprintCallable)
bool SetBleedingFlag(const bool bFlag);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bFlag` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setbleeding"></a>
### SetBleeding


<!-- auto-summary:methods:SetBleeding -->

> **Summary.** Sets bleeding.

```cpp
UFUNCTION(BlueprintCallable)
bool SetBleeding();
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-requestnamedchara"></a>
### RequestNamedChara


<!-- auto-summary:methods:RequestNamedChara -->

> **Summary.** Performs request named chara using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void RequestNamedChara(const int32 ID, const EWhistleRank InWhistleRank, const bool bInSecondWhistle);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `InWhistleRank` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bInSecondWhistle` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-requesthelloplayer"></a>
### RequestHelloPlayer


<!-- auto-summary:methods:RequestHelloPlayer -->

> **Summary.** Performs request hello player using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void RequestHelloPlayer(const int32 RuckId, const EWhistleRank InWhistleRank, const bool bInSecondWhistle);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `RuckId` | Input | `const int32` | — |
| `InWhistleRank` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bInSecondWhistle` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-requestgenericchara"></a>
### RequestGenericChara


<!-- auto-summary:methods:RequestGenericChara -->

> **Summary.** Performs request generic chara using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void RequestGenericChara(const FMIACharacterAppearance InAppearance, const FMIAEquipCostume InCostume, const TArray<int32>& InParts, const bool bIsPlayer, const EWhistleRank InWhistleRank, const bool bInSecondWhistle, const bool bInRoomWear);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAppearance` | Input | `const FMIACharacterAppearance` | [FMIACharacterAppearance](MIACharacterAppearance.md) |
| `InCostume` | Input | `const FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |
| `InParts` | Input | `const TArray<int32>&` | — |
| `bIsPlayer` | Input | `const bool` | — |
| `InWhistleRank` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bInSecondWhistle` | Input | `const bool` | — |
| `bInRoomWear` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ondetachedholdingitem"></a>
### OnDetachedHoldingItem


<!-- auto-summary:methods:OnDetachedHoldingItem -->

> **Summary.** The Item.Accessory.HeadLight tag gates the current headlight actor in the scene capture.

```cpp
UFUNCTION(BlueprintCallable)
void OnDetachedHoldingItem(const FMIAHoldingItemInfo& detachedItemInfo);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `detachedItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oncompletedmodularcharacter"></a>
### OnCompletedModularCharacter


<!-- auto-summary:methods:OnCompletedModularCharacter -->

> **Summary.** Adds the currently held whistle actor to the scene capture allowlist.

```cpp
UFUNCTION(BlueprintCallable)
void OnCompletedModularCharacter();
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onattachedholdingitem"></a>
### OnAttachedHoldingItem


<!-- auto-summary:methods:OnAttachedHoldingItem -->

> **Summary.** The Item.Accessory.HeadLight tag gates the current headlight actor in the scene capture.

```cpp
UFUNCTION(BlueprintCallable)
void OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `currentItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |
| `prevItemInfo` | Input | `const FMIAHoldingItemInfo&` | [FMIAHoldingItemInfo](MIAHoldingItemInfo.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-loadcharacter"></a>
### LoadCharacter


<!-- auto-summary:methods:LoadCharacter -->

> **Summary.** Performs load character using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void LoadCharacter(const FMIACharacterAppearance InAppearance, const FMIAEquipCostume InCostume, const TArray<int32>& InParts, const bool bInNamed, const int32 InCharaId, const bool bInPlayer, const EWhistleRank InWhistleRank, const bool bInSecondWhistle, const bool bInRoomWear);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAppearance` | Input | `const FMIACharacterAppearance` | [FMIACharacterAppearance](MIACharacterAppearance.md) |
| `InCostume` | Input | `const FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |
| `InParts` | Input | `const TArray<int32>&` | — |
| `bInNamed` | Input | `const bool` | — |
| `InCharaId` | Input | `const int32` | — |
| `bInPlayer` | Input | `const bool` | — |
| `InWhistleRank` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bInSecondWhistle` | Input | `const bool` | — |
| `bInRoomWear` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-issamerequest"></a>
### IsSameRequest


<!-- auto-summary:methods:IsSameRequest -->

> **Summary.** Checks whether both requests refer to the same capture action.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsSameRequest() const;
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initnamedchara"></a>
### InitNamedChara


<!-- auto-summary:methods:InitNamedChara -->

> **Summary.** Initializes named chara data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void InitNamedChara(const int32 ID, const bool bIsLoad, const EWhistleRank InWhistleRank, const bool bInSecondWhistle);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ID` | Input | `const int32` | — |
| `bIsLoad` | Input | `const bool` | — |
| `InWhistleRank` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bInSecondWhistle` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-inithelloplayer"></a>
### InitHelloPlayer


<!-- auto-summary:methods:InitHelloPlayer -->

> **Summary.** Initializes hello player data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void InitHelloPlayer(const int32 RuckId, const bool bIsLoad, const EWhistleRank InWhistleRank, const bool bInSecondWhistle);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `RuckId` | Input | `const int32` | — |
| `bIsLoad` | Input | `const bool` | — |
| `InWhistleRank` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bInSecondWhistle` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initgenericchara"></a>
### InitGenericChara


<!-- auto-summary:methods:InitGenericChara -->

> **Summary.** Initializes generic chara data.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void InitGenericChara(const FMIACharacterAppearance InAppearance, const FMIAEquipCostume InCostume, const TArray<int32>& InParts, const bool bInPlayer, const bool bIsLoad, const EWhistleRank InWhistleRank, const bool bInSecondWhistle, const bool bInRoomWear);
```

**Target:** a live `AMIACaptureCharacter` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAppearance` | Input | `const FMIACharacterAppearance` | [FMIACharacterAppearance](MIACharacterAppearance.md) |
| `InCostume` | Input | `const FMIAEquipCostume` | [FMIAEquipCostume](MIAEquipCostume.md) |
| `InParts` | Input | `const TArray<int32>&` | — |
| `bInPlayer` | Input | `const bool` | — |
| `bIsLoad` | Input | `const bool` | — |
| `InWhistleRank` | Input | `const EWhistleRank` | [EWhistleRank](EWhistleRank.md) |
| `bInSecondWhistle` | Input | `const bool` | — |
| `bInRoomWear` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnLoadedCharacter


<!-- auto-summary:fields:OnLoadedCharacter -->

> **Summary.** Callback invoked when loaded character occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintCallable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACaptureCharacterDelegate OnLoadedCharacter;
```

Connected types: [FMIACaptureCharacterDelegate](MIACaptureCharacterDelegateDelegate.md).

### ModCharaComponent


<!-- auto-summary:fields:ModCharaComponent -->

> **Summary.** Reference to the mod chara component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAModularCharacterComponent* ModCharaComponent;
```

Connected types: [UMIAModularCharacterComponent](MIAModularCharacterComponent.md).

### HoldingItemManagerComponent


<!-- auto-summary:fields:HoldingItemManagerComponent -->

> **Summary.** Reference to the holding item manager component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAHoldingItemManagerComponent* HoldingItemManagerComponent;
```

Connected types: [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md).

### BloodyExpressionComponent


<!-- auto-summary:fields:BloodyExpressionComponent -->

> **Summary.** Reference to the bloody expression component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIABloodyExpressionComponent* BloodyExpressionComponent;
```

Connected types: [UMIABloodyExpressionComponent](MIABloodyExpressionComponent.md).

### bIsLoading


<!-- auto-summary:fields:bIsLoading -->

> **Summary.** Indicates whether the object is marked loading.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsLoading;
```

### bFixed


<!-- auto-summary:fields:bFixed -->

> **Summary.** Boolean flag for fixed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bFixed;
```

### bBleeding


<!-- auto-summary:fields:bBleeding -->

> **Summary.** Boolean flag for bleeding.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bBleeding;
```

### GeneratedCharaId


<!-- auto-summary:fields:GeneratedCharaId -->

> **Summary.** Identifier for generated chara.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 GeneratedCharaId;
```

### GeneratedAppearance


<!-- auto-summary:fields:GeneratedAppearance -->

> **Summary.** Stored generated appearance value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterAppearance GeneratedAppearance;
```

Connected types: [FMIACharacterAppearance](MIACharacterAppearance.md).

### GeneratedCostume


<!-- auto-summary:fields:GeneratedCostume -->

> **Summary.** Stored generated costume value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEquipCostume GeneratedCostume;
```

Connected types: [FMIAEquipCostume](MIAEquipCostume.md).

### GeneratedAdditionalParts


<!-- auto-summary:fields:GeneratedAdditionalParts -->

> **Summary.** Collection of generated additional parts values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> GeneratedAdditionalParts;
```

### bGeneratedNamed


<!-- auto-summary:fields:bGeneratedNamed -->

> **Summary.** Boolean flag for generated named.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bGeneratedNamed;
```

### bGeneratedPlayer


<!-- auto-summary:fields:bGeneratedPlayer -->

> **Summary.** Boolean flag for generated player.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bGeneratedPlayer;
```

### GeneratedWhistleRank


<!-- auto-summary:fields:GeneratedWhistleRank -->

> **Summary.** Category or mode used for generated whistle rank.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWhistleRank GeneratedWhistleRank;
```

Connected types: [EWhistleRank](EWhistleRank.md).

### bGeneratedSecondWhistle


<!-- auto-summary:fields:bGeneratedSecondWhistle -->

> **Summary.** Boolean flag for generated second whistle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bGeneratedSecondWhistle;
```

### bGeneratedRoomWear


<!-- auto-summary:fields:bGeneratedRoomWear -->

> **Summary.** Boolean flag for generated room wear.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bGeneratedRoomWear;
```

### ReqCharaId


<!-- auto-summary:fields:ReqCharaId -->

> **Summary.** Identifier for req chara.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ReqCharaId;
```

### ReqAppearance


<!-- auto-summary:fields:ReqAppearance -->

> **Summary.** Stored req appearance value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterAppearance ReqAppearance;
```

Connected types: [FMIACharacterAppearance](MIACharacterAppearance.md).

### ReqCostume


<!-- auto-summary:fields:ReqCostume -->

> **Summary.** Stored req costume value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEquipCostume ReqCostume;
```

Connected types: [FMIAEquipCostume](MIAEquipCostume.md).

### ReqAdditionalParts


<!-- auto-summary:fields:ReqAdditionalParts -->

> **Summary.** Collection of req additional parts values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> ReqAdditionalParts;
```

### bReqNamed


<!-- auto-summary:fields:bReqNamed -->

> **Summary.** Boolean flag for req named.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bReqNamed;
```

### bReqPlayer


<!-- auto-summary:fields:bReqPlayer -->

> **Summary.** Boolean flag for req player.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bReqPlayer;
```

### ReqWhistleRank


<!-- auto-summary:fields:ReqWhistleRank -->

> **Summary.** Category or mode used for req whistle rank.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWhistleRank ReqWhistleRank;
```

Connected types: [EWhistleRank](EWhistleRank.md).

### bReqSecondWhistle


<!-- auto-summary:fields:bReqSecondWhistle -->

> **Summary.** Boolean flag for req second whistle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bReqSecondWhistle;
```

### bReqRoomWear


<!-- auto-summary:fields:bReqRoomWear -->

> **Summary.** Boolean flag for req room wear.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bReqRoomWear;
```

### SeekerIdleWalkRun


<!-- auto-summary:fields:SeekerIdleWalkRun -->

> **Summary.** Reference to the seeker idle walk run object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* SeekerIdleWalkRun;
```

### SeekerIdleWalkRun_Bkpk


<!-- auto-summary:fields:SeekerIdleWalkRun_Bkpk -->

> **Summary.** Reference to the seeker idle walk run bkpk object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* SeekerIdleWalkRun_Bkpk;
```

### IdleWalkRun


<!-- auto-summary:fields:IdleWalkRun -->

> **Summary.** Reference to the idle walk run object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftObjectPtr<UBlendSpaceBase> IdleWalkRun;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIACaptureCharaWidget](MIACaptureCharaWidget.md) | property | `CaptureCharacter` |
