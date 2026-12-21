# UMIAGimmickState

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGimmickState">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGimmickState : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetSeesawRockState](#fn-setseesawrockstate) | callable |
| [SetSecretDoorRockState](#fn-setsecretdoorrockstate) | callable |
| [SetPlacedItemState](#fn-setplaceditemstate) | callable |
| [SetMovableRockState](#fn-setmovablerockstate) | callable |
| [SetMiningPointStateCurrentMap](#fn-setminingpointstatecurrentmap) | callable |
| [SetMiningPointState](#fn-setminingpointstate) | callable |
| [SetLaserAndMirrorState](#fn-setlaserandmirrorstate) | callable |
| [SetInformShipStateCurrentMap](#fn-setinformshipstatecurrentmap) | callable |
| [SetInformShipState](#fn-setinformshipstate) | callable |
| [SetGlassRockState](#fn-setglassrockstate) | callable |
| [SetDroppedItemState](#fn-setdroppeditemstate) | callable |
| [SetDominoStonesState](#fn-setdominostonesstate) | callable |
| [SetCollectingState](#fn-setcollectingstate) | callable |
| [SetBurnMarkForFecalState](#fn-setburnmarkforfecalstate) | callable |
| [SetBackpackOfExplorerStateCurrentMap](#fn-setbackpackofexplorerstatecurrentmap) | callable |
| [SetBackpackOfExplorerState](#fn-setbackpackofexplorerstate) | callable |
| [SetAppleTreeState](#fn-setappletreestate) | callable |
| [SetAmakagameState](#fn-setamakagamestate) | callable |
| [RemoveDroppedItemState](#fn-removedroppeditemstate) | callable |
| [OnLevelSetup](#fn-onlevelsetup) | callable |
| [IsInformShipExists](#fn-isinformshipexists) | pure |
| [IsBackpackOfExplorerExists](#fn-isbackpackofexplorerexists) | pure |
| [InitInformShipExists](#fn-initinformshipexists) | callable |
| [InitBackpackOfExplorerExists](#fn-initbackpackofexplorerexists) | callable |
| [InitAbyssStates](#fn-initabyssstates) | callable |
| [GetSeesawRockState](#fn-getseesawrockstate) | callable |
| [GetSecretDoorRockState](#fn-getsecretdoorrockstate) | callable |
| [GetPlacedItemState](#fn-getplaceditemstate) | callable |
| [GetMovableRockState](#fn-getmovablerockstate) | callable |
| [GetMiningPointStateCurrentMap](#fn-getminingpointstatecurrentmap) | callable |
| [GetMiningPointState](#fn-getminingpointstate) | callable |
| [GetLaserAndMirrorState](#fn-getlaserandmirrorstate) | callable |
| [GetInformShipStateCurrentMap](#fn-getinformshipstatecurrentmap) | callable |
| [GetInformShipState](#fn-getinformshipstate) | callable |
| [GetGlassRockState](#fn-getglassrockstate) | callable |
| [GetDroppedItemStates](#fn-getdroppeditemstates) | callable |
| [GetDroppedItemState](#fn-getdroppeditemstate) | callable |
| [GetDroppedItemIndex](#fn-getdroppeditemindex) | callable |
| [GetDominoStonesState](#fn-getdominostonesstate) | callable |
| [GetCollectingState](#fn-getcollectingstate) | callable |
| [GetBurnMarkForFecalState](#fn-getburnmarkforfecalstate) | callable |
| [GetBackpackOfExplorerStateCurrentMap](#fn-getbackpackofexplorerstatecurrentmap) | callable |
| [GetBackpackOfExplorerState](#fn-getbackpackofexplorerstate) | callable |
| [GetAppleTreeState](#fn-getappletreestate) | callable |
| [GetAmakagameState](#fn-getamakagamestate) | callable |
| [ClearPlacedItemState](#fn-clearplaceditemstate) | callable |
| [ClearMiningPointState](#fn-clearminingpointstate) | callable |
| [ClearMapStates](#fn-clearmapstates) | callable |
| [ClearInformShipState](#fn-clearinformshipstate) | callable |
| [ClearCollectingState](#fn-clearcollectingstate) | callable |
| [ClearBurnMarkForFecalState](#fn-clearburnmarkforfecalstate) | callable |
| [ClearBackpackOfExplorerState](#fn-clearbackpackofexplorerstate) | callable |
| [ClearAppleTreeState](#fn-clearappletreestate) | callable |
| [ClearAbyssStates](#fn-clearabyssstates) | callable |

<a id="fn-setseesawrockstate"></a>
### SetSeesawRockState

Header line 80 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetSeesawRockState(int32 Index, const FVector& MeshLocation, const FRotator& MeshRotation);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `MeshLocation` | Input | `const FVector&` | — |
| `MeshRotation` | Input | `const FRotator&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setsecretdoorrockstate"></a>
### SetSecretDoorRockState

Header line 83 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetSecretDoorRockState(int32 Index, int32 PickelCount);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `PickelCount` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setplaceditemstate"></a>
### SetPlacedItemState

Header line 86 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetPlacedItemState(const int32 MapNo, const int32 Index, const bool bPicked);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |
| `Index` | Input | `const int32` | — |
| `bPicked` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setmovablerockstate"></a>
### SetMovableRockState

Header line 89 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetMovableRockState(int32 Index, int32 RockState, const FVector& Location, const FVector& MeshLocation, const FRotator& MeshRotation);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `RockState` | Input | `int32` | — |
| `Location` | Input | `const FVector&` | — |
| `MeshLocation` | Input | `const FVector&` | — |
| `MeshRotation` | Input | `const FRotator&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setminingpointstatecurrentmap"></a>
### SetMiningPointStateCurrentMap

Header line 92 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetMiningPointStateCurrentMap(int32 Index, int32 PickelCount, int32 ItemId);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `PickelCount` | Input | `int32` | — |
| `ItemId` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setminingpointstate"></a>
### SetMiningPointState

Header line 95 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetMiningPointState(int32 MapNo, int32 Index, int32 PickelCount, int32 ItemId);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `int32` | — |
| `Index` | Input | `int32` | — |
| `PickelCount` | Input | `int32` | — |
| `ItemId` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setlaserandmirrorstate"></a>
### SetLaserAndMirrorState

Header line 98 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetLaserAndMirrorState(int32 Index, const FVector& Location);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `Location` | Input | `const FVector&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setinformshipstatecurrentmap"></a>
### SetInformShipStateCurrentMap

Header line 101 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetInformShipStateCurrentMap(const int32 Index, const int32 ShipState);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `ShipState` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setinformshipstate"></a>
### SetInformShipState

Header line 104 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetInformShipState(const int32 MapNo, const int32 Index, const int32 ShipState);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |
| `Index` | Input | `const int32` | — |
| `ShipState` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setglassrockstate"></a>
### SetGlassRockState

Header line 107 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetGlassRockState(int32 Index, bool bDestroyed);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `bDestroyed` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setdroppeditemstate"></a>
### SetDroppedItemState

Header line 110 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetDroppedItemState(const int32 Index, const int32 ItemId, const float ElapsedTime, const FVector& Location, const FRotator& Rotation);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `ItemId` | Input | `const int32` | — |
| `ElapsedTime` | Input | `const float` | — |
| `Location` | Input | `const FVector&` | — |
| `Rotation` | Input | `const FRotator&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setdominostonesstate"></a>
### SetDominoStonesState

Header line 113 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetDominoStonesState(int32 Index, int32 Direction);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `Direction` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setcollectingstate"></a>
### SetCollectingState

Header line 116 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetCollectingState(const int32 MapNo, const int32 Index, const int32 CollectingState);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |
| `Index` | Input | `const int32` | — |
| `CollectingState` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setburnmarkforfecalstate"></a>
### SetBurnMarkForFecalState

Header line 119 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetBurnMarkForFecalState(const int32 MapNo, const int32 Index, const int32 FecalState);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |
| `Index` | Input | `const int32` | — |
| `FecalState` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setbackpackofexplorerstatecurrentmap"></a>
### SetBackpackOfExplorerStateCurrentMap

Header line 122 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetBackpackOfExplorerStateCurrentMap(int32 Index, int32 BackpackState);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `BackpackState` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setbackpackofexplorerstate"></a>
### SetBackpackOfExplorerState

Header line 125 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetBackpackOfExplorerState(int32 MapNo, int32 Index, int32 BackpackState);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `int32` | — |
| `Index` | Input | `int32` | — |
| `BackpackState` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setappletreestate"></a>
### SetAppleTreeState

Header line 128 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetAppleTreeState(const int32 MapNo, const int32 Index, const TArray<bool>& AppleExists);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |
| `Index` | Input | `const int32` | — |
| `AppleExists` | Input | `const TArray<bool>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setamakagamestate"></a>
### SetAmakagameState

Header line 131 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetAmakagameState(int32 Index, bool bDefeated);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `bDefeated` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removedroppeditemstate"></a>
### RemoveDroppedItemState

Header line 134 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void RemoveDroppedItemState(const int32 Index);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onlevelsetup"></a>
### OnLevelSetup

Header line 137 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnLevelSetup();
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isinformshipexists"></a>
### IsInformShipExists

Header line 140 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsInformShipExists(const int32 MapNo) const;
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isbackpackofexplorerexists"></a>
### IsBackpackOfExplorerExists

Header line 143 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsBackpackOfExplorerExists(int32 MapNo) const;
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `int32` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initinformshipexists"></a>
### InitInformShipExists

Header line 146 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void InitInformShipExists();
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initbackpackofexplorerexists"></a>
### InitBackpackOfExplorerExists

Header line 149 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void InitBackpackOfExplorerExists();
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initabyssstates"></a>
### InitAbyssStates

Header line 152 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void InitAbyssStates();
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getseesawrockstate"></a>
### GetSeesawRockState

Header line 155 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetSeesawRockState(int32 Index, bool& bFound, FVector& MeshLocation, FRotator& MeshRotation);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `bFound` | Output reference | `bool&` | — |
| `MeshLocation` | Output reference | `FVector&` | — |
| `MeshRotation` | Output reference | `FRotator&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsecretdoorrockstate"></a>
### GetSecretDoorRockState

Header line 158 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetSecretDoorRockState(int32 Index, int32& PickelCount);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `PickelCount` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplaceditemstate"></a>
### GetPlacedItemState

Header line 161 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetPlacedItemState(const int32 MapNo, const int32 Index, bool& bPicked);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |
| `Index` | Input | `const int32` | — |
| `bPicked` | Output reference | `bool&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getmovablerockstate"></a>
### GetMovableRockState

Header line 164 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetMovableRockState(int32 Index, bool& bFound, int32& RockState, FVector& Location, FVector& MeshLocation, FRotator& MeshRotation);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `bFound` | Output reference | `bool&` | — |
| `RockState` | Output reference | `int32&` | — |
| `Location` | Output reference | `FVector&` | — |
| `MeshLocation` | Output reference | `FVector&` | — |
| `MeshRotation` | Output reference | `FRotator&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getminingpointstatecurrentmap"></a>
### GetMiningPointStateCurrentMap

Header line 167 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetMiningPointStateCurrentMap(int32 Index, int32& PickelCount, int32& ItemId);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `PickelCount` | Output reference | `int32&` | — |
| `ItemId` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getminingpointstate"></a>
### GetMiningPointState

Header line 170 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetMiningPointState(int32 MapNo, int32 Index, int32& PickelCount, int32& ItemId);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `int32` | — |
| `Index` | Input | `int32` | — |
| `PickelCount` | Output reference | `int32&` | — |
| `ItemId` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlaserandmirrorstate"></a>
### GetLaserAndMirrorState

Header line 173 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetLaserAndMirrorState(int32 Index, bool& bFound, FVector& Location);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `bFound` | Output reference | `bool&` | — |
| `Location` | Output reference | `FVector&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getinformshipstatecurrentmap"></a>
### GetInformShipStateCurrentMap

Header line 176 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetInformShipStateCurrentMap(const int32 Index, int32& ShipState);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `ShipState` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getinformshipstate"></a>
### GetInformShipState

Header line 179 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetInformShipState(const int32 MapNo, const int32 Index, int32& ShipState);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |
| `Index` | Input | `const int32` | — |
| `ShipState` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getglassrockstate"></a>
### GetGlassRockState

Header line 182 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetGlassRockState(int32 Index, bool& bDestroyed);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `bDestroyed` | Output reference | `bool&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdroppeditemstates"></a>
### GetDroppedItemStates

Header line 185 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetDroppedItemStates(TArray<FMIADroppedItemState>& States);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `States` | Output reference | `TArray<FMIADroppedItemState>&` | [FMIADroppedItemState](MIADroppedItemState.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdroppeditemstate"></a>
### GetDroppedItemState

Header line 188 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetDroppedItemState(const int32 Index, bool& bFound, int32& ItemId, float& ElapsedTime, FVector& Location, FRotator& Rotation);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `const int32` | — |
| `bFound` | Output reference | `bool&` | — |
| `ItemId` | Output reference | `int32&` | — |
| `ElapsedTime` | Output reference | `float&` | — |
| `Location` | Output reference | `FVector&` | — |
| `Rotation` | Output reference | `FRotator&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdroppeditemindex"></a>
### GetDroppedItemIndex

Header line 191 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetDroppedItemIndex(int32& Index);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getdominostonesstate"></a>
### GetDominoStonesState

Header line 194 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetDominoStonesState(int32 Index, int32& Direction);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `Direction` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcollectingstate"></a>
### GetCollectingState

Header line 197 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetCollectingState(const int32 MapNo, const int32 Index, int32& CollectingState);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |
| `Index` | Input | `const int32` | — |
| `CollectingState` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getburnmarkforfecalstate"></a>
### GetBurnMarkForFecalState

Header line 200 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetBurnMarkForFecalState(const int32 MapNo, const int32 Index, int32& FecalState);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |
| `Index` | Input | `const int32` | — |
| `FecalState` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbackpackofexplorerstatecurrentmap"></a>
### GetBackpackOfExplorerStateCurrentMap

Header line 203 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetBackpackOfExplorerStateCurrentMap(int32 Index, int32& BackpackState);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `BackpackState` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getbackpackofexplorerstate"></a>
### GetBackpackOfExplorerState

Header line 206 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetBackpackOfExplorerState(int32 MapNo, int32 Index, int32& BackpackState);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `int32` | — |
| `Index` | Input | `int32` | — |
| `BackpackState` | Output reference | `int32&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getappletreestate"></a>
### GetAppleTreeState

Header line 209 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetAppleTreeState(const int32 MapNo, const int32 Index, bool& bFound, TArray<bool>& AppleExists);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapNo` | Input | `const int32` | — |
| `Index` | Input | `const int32` | — |
| `bFound` | Output reference | `bool&` | — |
| `AppleExists` | Output reference | `TArray<bool>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getamakagamestate"></a>
### GetAmakagameState

Header line 212 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void GetAmakagameState(int32 Index, bool& bDefeated);
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Index` | Input | `int32` | — |
| `bDefeated` | Output reference | `bool&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-clearplaceditemstate"></a>
### ClearPlacedItemState

Header line 215 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ClearPlacedItemState();
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-clearminingpointstate"></a>
### ClearMiningPointState

Header line 218 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ClearMiningPointState();
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-clearmapstates"></a>
### ClearMapStates

Header line 221 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ClearMapStates();
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-clearinformshipstate"></a>
### ClearInformShipState

Header line 224 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ClearInformShipState();
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-clearcollectingstate"></a>
### ClearCollectingState

Header line 227 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ClearCollectingState();
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-clearburnmarkforfecalstate"></a>
### ClearBurnMarkForFecalState

Header line 230 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ClearBurnMarkForFecalState();
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-clearbackpackofexplorerstate"></a>
### ClearBackpackOfExplorerState

Header line 233 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ClearBackpackOfExplorerState();
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-clearappletreestate"></a>
### ClearAppleTreeState

Header line 236 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ClearAppleTreeState();
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-clearabyssstates"></a>
### ClearAbyssStates

Header line 239 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ClearAbyssStates();
```

**Target:** a live `UMIAGimmickState` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### MiningPointStates

Header line 27 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMiningPointState> MiningPointStates;
```

Connected types: [FMIAMiningPointState](MIAMiningPointState.md).

### SecretDoorRockStates

Header line 30 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIASecretDoorRockState> SecretDoorRockStates;
```

Connected types: [FMIASecretDoorRockState](MIASecretDoorRockState.md).

### DominoStonesStates

Header line 33 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIADominoStonesState> DominoStonesStates;
```

Connected types: [FMIADominoStonesState](MIADominoStonesState.md).

### MovableRockStates

Header line 36 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMovableRockState> MovableRockStates;
```

Connected types: [FMIAMovableRockState](MIAMovableRockState.md).

### SeesawRockStates

Header line 39 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIASeesawRockState> SeesawRockStates;
```

Connected types: [FMIASeesawRockState](MIASeesawRockState.md).

### LaserAndMirrorStates

Header line 42 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIALaserAndMirrorState> LaserAndMirrorStates;
```

Connected types: [FMIALaserAndMirrorState](MIALaserAndMirrorState.md).

### GlassRockStates

Header line 45 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAGlassRockState> GlassRockStates;
```

Connected types: [FMIAGlassRockState](MIAGlassRockState.md).

### BackpackOfExplorerStates

Header line 48 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIABackpackOfExplorerState> BackpackOfExplorerStates;
```

Connected types: [FMIABackpackOfExplorerState](MIABackpackOfExplorerState.md).

### BackpackOfExplorerExists

Header line 51 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<bool> BackpackOfExplorerExists;
```

### DroppedItemStates

Header line 54 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIADroppedItemState> DroppedItemStates;
```

Connected types: [FMIADroppedItemState](MIADroppedItemState.md).

### InformShipStates

Header line 57 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAInformShipState> InformShipStates;
```

Connected types: [FMIAInformShipState](MIAInformShipState.md).

### InformShipExists

Header line 60 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<bool> InformShipExists;
```

### BurnMarkForFecalStates

Header line 63 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIABurnMarkForFecalState> BurnMarkForFecalStates;
```

Connected types: [FMIABurnMarkForFecalState](MIABurnMarkForFecalState.md).

### PlacedItemStates

Header line 66 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPlacedItemState> PlacedItemStates;
```

Connected types: [FMIAPlacedItemState](MIAPlacedItemState.md).

### CollectingStates

Header line 69 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIACollectingState> CollectingStates;
```

Connected types: [FMIACollectingState](MIACollectingState.md).

### AppleTreeStates

Header line 72 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAAppleTreeState> AppleTreeStates;
```

Connected types: [FMIAAppleTreeState](MIAAppleTreeState.md).

### AmakagameStates

Header line 75 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAAmakagameState> AmakagameStates;
```

Connected types: [FMIAAmakagameState](MIAAmakagameState.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGameInstance](MIAGameInstance.md) | property | `GimmickState` |
