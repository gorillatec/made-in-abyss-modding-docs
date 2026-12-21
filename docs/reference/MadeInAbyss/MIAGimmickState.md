# UMIAGimmickState

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores and updates gimmick runtime state.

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


<!-- auto-summary:methods:SetSeesawRockState -->

> **Summary.** Stores the indexed seesaw mesh transform and discovery state.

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


<!-- auto-summary:methods:SetSecretDoorRockState -->

> **Summary.** Stores the indexed secret-door rock pickaxe count.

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


<!-- auto-summary:methods:SetPlacedItemState -->

> **Summary.** Stores pickup state for a placed item on a map.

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


<!-- auto-summary:methods:SetMovableRockState -->

> **Summary.** Stores discovery, movement state, and rock and mesh transforms.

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


<!-- auto-summary:methods:SetMiningPointStateCurrentMap -->

> **Summary.** Stores mining-point state using the current map number.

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


<!-- auto-summary:methods:SetMiningPointState -->

> **Summary.** Stores pickaxe count and item ID for a map mining point.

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


<!-- auto-summary:methods:SetLaserAndMirrorState -->

> **Summary.** Stores the indexed laser or mirror location and discovery state.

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


<!-- auto-summary:methods:SetInformShipStateCurrentMap -->

> **Summary.** Looks up PlayMapNo and applies the map-specific operation if a game instance exists.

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


<!-- auto-summary:methods:SetInformShipState -->

> **Summary.** Updates the first matching pair, otherwise appends.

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


<!-- auto-summary:methods:SetGlassRockState -->

> **Summary.** Sets glass rock state.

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


<!-- auto-summary:methods:SetDroppedItemState -->

> **Summary.** Sets dropped item state.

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


<!-- auto-summary:methods:SetDominoStonesState -->

> **Summary.** Stores direction for the indexed domino stone.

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


<!-- auto-summary:methods:SetCollectingState -->

> **Summary.** Stores a collection state for a map and index.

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


<!-- auto-summary:methods:SetBurnMarkForFecalState -->

> **Summary.** Sets burn mark for fecal state.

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


<!-- auto-summary:methods:SetBackpackOfExplorerStateCurrentMap -->

> **Summary.** Looks up PlayMapNo and applies the map-specific operation if a game instance exists.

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


<!-- auto-summary:methods:SetBackpackOfExplorerState -->

> **Summary.** Updates the first matching pair, otherwise appends.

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


<!-- auto-summary:methods:SetAppleTreeState -->

> **Summary.** Sets apple tree state.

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


<!-- auto-summary:methods:SetAmakagameState -->

> **Summary.** Sets amakagame state.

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


<!-- auto-summary:methods:RemoveDroppedItemState -->

> **Summary.** Removes the dropped-item state matching an index.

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


<!-- auto-summary:methods:OnLevelSetup -->

> **Summary.** Handles the level setup event.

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


<!-- auto-summary:methods:IsInformShipExists -->

> **Summary.** One-based stage numbers, with independent bounds on the stage and generated array.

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


<!-- auto-summary:methods:IsBackpackOfExplorerExists -->

> **Summary.** One-based stage numbers, with independent bounds on the stage and generated array.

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


<!-- auto-summary:methods:InitInformShipExists -->

> **Summary.** Excludes eight map IDs from entered stages.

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


<!-- auto-summary:methods:InitBackpackOfExplorerExists -->

> **Summary.** Fifty independent 20 percent rolls outside Hello mode.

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


<!-- auto-summary:methods:InitAbyssStates -->

> **Summary.** Direct native tail call to ClearAbyssStates.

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


<!-- auto-summary:methods:GetSeesawRockState -->

> **Summary.** Loads discovery state and saved seesaw mesh transform.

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


<!-- auto-summary:methods:GetSecretDoorRockState -->

> **Summary.** Loads the indexed secret-door rock pickaxe count.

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


<!-- auto-summary:methods:GetPlacedItemState -->

> **Summary.** Loads whether an indexed placed item has been picked up on a map.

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


<!-- auto-summary:methods:GetMovableRockState -->

> **Summary.** Loads discovery, movement state and saved rock and mesh transforms.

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


<!-- auto-summary:methods:GetMiningPointStateCurrentMap -->

> **Summary.** Loads mining-point state for the current map.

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


<!-- auto-summary:methods:GetMiningPointState -->

> **Summary.** Loads the pickaxe count and item ID saved for a map mining point.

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


<!-- auto-summary:methods:GetLaserAndMirrorState -->

> **Summary.** Loads laser or mirror discovery state and its saved location.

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


<!-- auto-summary:methods:GetInformShipStateCurrentMap -->

> **Summary.** Looks up PlayMapNo and applies the map-specific operation if a game instance exists.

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


<!-- auto-summary:methods:GetInformShipState -->

> **Summary.** Returns the requested value.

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


<!-- auto-summary:methods:GetGlassRockState -->

> **Summary.** Loads whether the indexed glass rock has been destroyed.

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


<!-- auto-summary:methods:GetDroppedItemStates -->

> **Summary.** Returns dropped item states.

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


<!-- auto-summary:methods:GetDroppedItemState -->

> **Summary.** A miss leaves every output except bFound untouched.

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


<!-- auto-summary:methods:GetDroppedItemIndex -->

> **Summary.** Writes the index, index.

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


<!-- auto-summary:methods:GetDominoStonesState -->

> **Summary.** Loads stored domino direction for the indexed stone.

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


<!-- auto-summary:methods:GetCollectingState -->

> **Summary.** Loads the stored collection state for a map and index.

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


<!-- auto-summary:methods:GetBurnMarkForFecalState -->

> **Summary.** Writes the index.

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


<!-- auto-summary:methods:GetBackpackOfExplorerStateCurrentMap -->

> **Summary.** Looks up PlayMapNo and applies the map-specific operation if a game instance exists.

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


<!-- auto-summary:methods:GetBackpackOfExplorerState -->

> **Summary.** Returns the requested value.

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


<!-- auto-summary:methods:GetAppleTreeState -->

> **Summary.** Loads stored apple-tree fruit state for a map and tree index.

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


<!-- auto-summary:methods:GetAmakagameState -->

> **Summary.** Writes the index.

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


<!-- auto-summary:methods:ClearPlacedItemState -->

> **Summary.** Clears records and releases their backing allocation.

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


<!-- auto-summary:methods:ClearMiningPointState -->

> **Summary.** Clears records and releases their backing allocation.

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


<!-- auto-summary:methods:ClearMapStates -->

> **Summary.** Drops puzzle and loose-item state without clearing expedition resources.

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


<!-- auto-summary:methods:ClearInformShipState -->

> **Summary.** Releases both records and their availability flags.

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


<!-- auto-summary:methods:ClearCollectingState -->

> **Summary.** Clears records and releases their backing allocation.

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


<!-- auto-summary:methods:ClearBurnMarkForFecalState -->

> **Summary.** Clears records and releases their backing allocation.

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


<!-- auto-summary:methods:ClearBackpackOfExplorerState -->

> **Summary.** Releases both records and their availability flags.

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


<!-- auto-summary:methods:ClearAppleTreeState -->

> **Summary.** Clears records and releases their backing allocation.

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


<!-- auto-summary:methods:ClearAbyssStates -->

> **Summary.** Clears the expedition resources, both availability arrays, and map state.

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


<!-- auto-summary:fields:MiningPointStates -->

> **Summary.** Collection of mining point states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMiningPointState> MiningPointStates;
```

Connected types: [FMIAMiningPointState](MIAMiningPointState.md).

### SecretDoorRockStates


<!-- auto-summary:fields:SecretDoorRockStates -->

> **Summary.** Collection of secret door rock states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIASecretDoorRockState> SecretDoorRockStates;
```

Connected types: [FMIASecretDoorRockState](MIASecretDoorRockState.md).

### DominoStonesStates


<!-- auto-summary:fields:DominoStonesStates -->

> **Summary.** Collection of domino stones states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIADominoStonesState> DominoStonesStates;
```

Connected types: [FMIADominoStonesState](MIADominoStonesState.md).

### MovableRockStates


<!-- auto-summary:fields:MovableRockStates -->

> **Summary.** Collection of movable rock states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAMovableRockState> MovableRockStates;
```

Connected types: [FMIAMovableRockState](MIAMovableRockState.md).

### SeesawRockStates


<!-- auto-summary:fields:SeesawRockStates -->

> **Summary.** Collection of seesaw rock states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIASeesawRockState> SeesawRockStates;
```

Connected types: [FMIASeesawRockState](MIASeesawRockState.md).

### LaserAndMirrorStates


<!-- auto-summary:fields:LaserAndMirrorStates -->

> **Summary.** Collection of laser and mirror states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIALaserAndMirrorState> LaserAndMirrorStates;
```

Connected types: [FMIALaserAndMirrorState](MIALaserAndMirrorState.md).

### GlassRockStates


<!-- auto-summary:fields:GlassRockStates -->

> **Summary.** Collection of glass rock states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAGlassRockState> GlassRockStates;
```

Connected types: [FMIAGlassRockState](MIAGlassRockState.md).

### BackpackOfExplorerStates


<!-- auto-summary:fields:BackpackOfExplorerStates -->

> **Summary.** Collection of backpack of explorer states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIABackpackOfExplorerState> BackpackOfExplorerStates;
```

Connected types: [FMIABackpackOfExplorerState](MIABackpackOfExplorerState.md).

### BackpackOfExplorerExists


<!-- auto-summary:fields:BackpackOfExplorerExists -->

> **Summary.** Collection of backpack of explorer exists values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<bool> BackpackOfExplorerExists;
```

### DroppedItemStates


<!-- auto-summary:fields:DroppedItemStates -->

> **Summary.** Collection of dropped item states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIADroppedItemState> DroppedItemStates;
```

Connected types: [FMIADroppedItemState](MIADroppedItemState.md).

### InformShipStates


<!-- auto-summary:fields:InformShipStates -->

> **Summary.** Collection of inform ship states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAInformShipState> InformShipStates;
```

Connected types: [FMIAInformShipState](MIAInformShipState.md).

### InformShipExists


<!-- auto-summary:fields:InformShipExists -->

> **Summary.** Collection of inform ship exists values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<bool> InformShipExists;
```

### BurnMarkForFecalStates


<!-- auto-summary:fields:BurnMarkForFecalStates -->

> **Summary.** Collection of burn mark for fecal states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIABurnMarkForFecalState> BurnMarkForFecalStates;
```

Connected types: [FMIABurnMarkForFecalState](MIABurnMarkForFecalState.md).

### PlacedItemStates


<!-- auto-summary:fields:PlacedItemStates -->

> **Summary.** Collection of placed item states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAPlacedItemState> PlacedItemStates;
```

Connected types: [FMIAPlacedItemState](MIAPlacedItemState.md).

### CollectingStates


<!-- auto-summary:fields:CollectingStates -->

> **Summary.** Collection of collecting states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIACollectingState> CollectingStates;
```

Connected types: [FMIACollectingState](MIACollectingState.md).

### AppleTreeStates


<!-- auto-summary:fields:AppleTreeStates -->

> **Summary.** Collection of apple tree states values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAAppleTreeState> AppleTreeStates;
```

Connected types: [FMIAAppleTreeState](MIAAppleTreeState.md).

### AmakagameStates


<!-- auto-summary:fields:AmakagameStates -->

> **Summary.** Collection of amakagame states values.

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
