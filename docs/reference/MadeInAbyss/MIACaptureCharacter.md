# AMIACaptureCharacter

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 106 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 109 · C++ access: `public` · callable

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

Header line 112 · C++ access: `public` · callable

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

Header line 115 · C++ access: `public` · callable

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

Header line 118 · C++ access: `public` · callable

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

Header line 121 · C++ access: `public` · callable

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

Header line 124 · C++ access: `public` · callable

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

Header line 127 · C++ access: `public` · callable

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

Header line 130 · C++ access: `public` · callable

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

Header line 133 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 136 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 139 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 143 · C++ access: `protected` · callable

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

Header line 146 · C++ access: `protected` · callable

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

Header line 149 · C++ access: `protected` · callable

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

Header line 153 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 156 · C++ access: `public` · pure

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

Header line 159 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 162 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 165 · C++ access: `public` · Blueprint implementation event; callable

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

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintAssignable, BlueprintCallable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACaptureCharacterDelegate OnLoadedCharacter;
```

Connected types: [FMIACaptureCharacterDelegate](MIACaptureCharacterDelegateDelegate.md).

### ModCharaComponent

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAModularCharacterComponent* ModCharaComponent;
```

Connected types: [UMIAModularCharacterComponent](MIAModularCharacterComponent.md).

### HoldingItemManagerComponent

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAHoldingItemManagerComponent* HoldingItemManagerComponent;
```

Connected types: [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md).

### BloodyExpressionComponent

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIABloodyExpressionComponent* BloodyExpressionComponent;
```

Connected types: [UMIABloodyExpressionComponent](MIABloodyExpressionComponent.md).

### bIsLoading

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsLoading;
```

### bFixed

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bFixed;
```

### bBleeding

Header line 38 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bBleeding;
```

### GeneratedCharaId

Header line 41 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 GeneratedCharaId;
```

### GeneratedAppearance

Header line 44 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterAppearance GeneratedAppearance;
```

Connected types: [FMIACharacterAppearance](MIACharacterAppearance.md).

### GeneratedCostume

Header line 47 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEquipCostume GeneratedCostume;
```

Connected types: [FMIAEquipCostume](MIAEquipCostume.md).

### GeneratedAdditionalParts

Header line 50 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> GeneratedAdditionalParts;
```

### bGeneratedNamed

Header line 53 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bGeneratedNamed;
```

### bGeneratedPlayer

Header line 56 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bGeneratedPlayer;
```

### GeneratedWhistleRank

Header line 59 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWhistleRank GeneratedWhistleRank;
```

Connected types: [EWhistleRank](EWhistleRank.md).

### bGeneratedSecondWhistle

Header line 62 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bGeneratedSecondWhistle;
```

### bGeneratedRoomWear

Header line 65 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bGeneratedRoomWear;
```

### ReqCharaId

Header line 68 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ReqCharaId;
```

### ReqAppearance

Header line 71 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIACharacterAppearance ReqAppearance;
```

Connected types: [FMIACharacterAppearance](MIACharacterAppearance.md).

### ReqCostume

Header line 74 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEquipCostume ReqCostume;
```

Connected types: [FMIAEquipCostume](MIAEquipCostume.md).

### ReqAdditionalParts

Header line 77 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<int32> ReqAdditionalParts;
```

### bReqNamed

Header line 80 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bReqNamed;
```

### bReqPlayer

Header line 83 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bReqPlayer;
```

### ReqWhistleRank

Header line 86 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EWhistleRank ReqWhistleRank;
```

Connected types: [EWhistleRank](EWhistleRank.md).

### bReqSecondWhistle

Header line 89 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bReqSecondWhistle;
```

### bReqRoomWear

Header line 92 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bReqRoomWear;
```

### SeekerIdleWalkRun

Header line 95 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* SeekerIdleWalkRun;
```

### SeekerIdleWalkRun_Bkpk

Header line 98 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UBlendSpaceBase* SeekerIdleWalkRun_Bkpk;
```

### IdleWalkRun

Header line 101 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftObjectPtr<UBlendSpaceBase> IdleWalkRun;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIACaptureCharaWidget](MIACaptureCharaWidget.md) | property | `CaptureCharacter` |
