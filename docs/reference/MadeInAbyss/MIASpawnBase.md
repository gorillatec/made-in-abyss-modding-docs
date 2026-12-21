# AMIASpawnBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared spawn behavior and data; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASpawnBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIASpawnBase : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [KillEnemy](#fn-killenemy) | callable |
| [IsTerritoryInside](#fn-isterritoryinside) | pure |
| [IsConditionMatch](#fn-isconditionmatch) | Blueprint implementation event; callable |
| [GetSpawnedNum](#fn-getspawnednum) | pure |
| [FoundPlayer](#fn-foundplayer) | callable |
| [EventSpawnEnemyActor](#fn-eventspawnenemyactor) | Blueprint implementation event; callable |
| [DrawOutlineTransform](#fn-drawoutlinetransform) | callable |
| [DrawOutline](#fn-drawoutline) | callable |
| [CheckIsOnNavMesh](#fn-checkisonnavmesh) | callable |

<a id="fn-killenemy"></a>
### KillEnemy


<!-- auto-summary:methods:KillEnemy -->

> **Summary.** Performs kill enemy using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void KillEnemy(AMIAEnemyBase* Actor);
```

**Target:** a live `AMIASpawnBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AMIAEnemyBase*` | [AMIAEnemyBase](MIAEnemyBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isterritoryinside"></a>
### IsTerritoryInside


<!-- auto-summary:methods:IsTerritoryInside -->

> **Summary.** Checks whether it is territory inside.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsTerritoryInside(const FVector& TargetLocation, float Offset) const;
```

**Target:** a live `AMIASpawnBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TargetLocation` | Input | `const FVector&` | — |
| `Offset` | Input | `float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isconditionmatch"></a>
### IsConditionMatch


<!-- auto-summary:methods:IsConditionMatch -->

> **Summary.** Reports whether condition match is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
bool IsConditionMatch();
```

**Target:** a live `AMIASpawnBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getspawnednum"></a>
### GetSpawnedNum


<!-- auto-summary:methods:GetSpawnedNum -->

> **Summary.** Returns spawned num data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetSpawnedNum() const;
```

**Target:** a live `AMIASpawnBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-foundplayer"></a>
### FoundPlayer


<!-- auto-summary:methods:FoundPlayer -->

> **Summary.** Handles found player.

```cpp
UFUNCTION(BlueprintCallable)
void FoundPlayer(const float DurationTime);
```

**Target:** a live `AMIASpawnBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `DurationTime` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-eventspawnenemyactor"></a>
### EventSpawnEnemyActor


<!-- auto-summary:methods:EventSpawnEnemyActor -->

> **Summary.** Handles the spawn enemy actor event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void EventSpawnEnemyActor(AMIAEnemyBase* SpawnedActor);
```

**Target:** a live `AMIASpawnBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `SpawnedActor` | Input | `AMIAEnemyBase*` | [AMIAEnemyBase](MIAEnemyBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-drawoutlinetransform"></a>
### DrawOutlineTransform


<!-- auto-summary:methods:DrawOutlineTransform -->

> **Summary.** Draws outline transform in the current view.

```cpp
UFUNCTION(BlueprintCallable)
void DrawOutlineTransform(const FTransform& Transform, float Duration);
```

**Target:** a live `AMIASpawnBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Transform` | Input | `const FTransform&` | — |
| `Duration` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-drawoutline"></a>
### DrawOutline


<!-- auto-summary:methods:DrawOutline -->

> **Summary.** Has no local gameplay work; the reviewed native body only releases its value arguments.

```cpp
UFUNCTION(BlueprintCallable)
void DrawOutline(float Duration);
```

**Target:** a live `AMIASpawnBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Duration` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkisonnavmesh"></a>
### CheckIsOnNavMesh


<!-- auto-summary:methods:CheckIsOnNavMesh -->

> **Summary.** Projects a spawn point onto navmesh using the first enemy type agent size.

```cpp
UFUNCTION(BlueprintCallable)
bool CheckIsOnNavMesh(FVector Location, FVector& NavLocation);
```

**Target:** a live `AMIASpawnBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Location` | Input | `FVector` | — |
| `NavLocation` | Output reference | `FVector&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SpawnEnemies


<!-- auto-summary:fields:SpawnEnemies -->

> **Summary.** Collection of spawn enemies values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<TSubclassOf<AMIAEnemyBase>> SpawnEnemies;
```

Connected types: [AMIAEnemyBase](MIAEnemyBase.md).

### StatusID


<!-- auto-summary:fields:StatusID -->

> **Summary.** Identifier for status.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 StatusID;
```

### bRandomSpawnLocation


<!-- auto-summary:fields:bRandomSpawnLocation -->

> **Summary.** Boolean flag for random spawn location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bRandomSpawnLocation;
```

### SpawnTargets


<!-- auto-summary:fields:SpawnTargets -->

> **Summary.** Collection of spawn targets values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<ATargetPoint*> SpawnTargets;
```

### SafeSpawnTargets


<!-- auto-summary:fields:SafeSpawnTargets -->

> **Summary.** Collection of safe spawn targets values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FSafeSpawnTarget> SafeSpawnTargets;
```

Connected types: [FSafeSpawnTarget](SafeSpawnTarget.md).

### CheckPoints


<!-- auto-summary:fields:CheckPoints -->

> **Summary.** Collection of check points values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<ATargetPoint*> CheckPoints;
```

### EnemySizeInfos


<!-- auto-summary:fields:EnemySizeInfos -->

> **Summary.** Collection of enemy size infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FEnemySizeInfo> EnemySizeInfos;
```

Connected types: [FEnemySizeInfo](EnemySizeInfo.md).

### TerritoryRadius


<!-- auto-summary:fields:TerritoryRadius -->

> **Summary.** Spatial limit or size for territory radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TerritoryRadius;
```

### TerritoryHeight


<!-- auto-summary:fields:TerritoryHeight -->

> **Summary.** Spatial limit or size for territory height.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TerritoryHeight;
```

### bPlayerIsInside


<!-- auto-summary:fields:bPlayerIsInside -->

> **Summary.** Boolean flag for player is inside.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPlayerIsInside;
```

### bSleeping


<!-- auto-summary:fields:bSleeping -->

> **Summary.** Boolean flag for sleeping.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSleeping;
```

### bCheckNavMesh


<!-- auto-summary:fields:bCheckNavMesh -->

> **Summary.** Boolean flag for check nav mesh.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCheckNavMesh;
```

### bCheckCharacter


<!-- auto-summary:fields:bCheckCharacter -->

> **Summary.** Boolean flag for check character.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCheckCharacter;
```

### bInvokeEvent


<!-- auto-summary:fields:bInvokeEvent -->

> **Summary.** Boolean flag for invoke event.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInvokeEvent;
```

### bEventBattle


<!-- auto-summary:fields:bEventBattle -->

> **Summary.** Boolean flag for event battle.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEventBattle;
```

### bUseGroundingDirection


<!-- auto-summary:fields:bUseGroundingDirection -->

> **Summary.** Controls whether grounding direction is used.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseGroundingDirection;
```

### AppearDelayMin


<!-- auto-summary:fields:AppearDelayMin -->

> **Summary.** Numeric value for appear delay min.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AppearDelayMin;
```

### AppearDelayMax


<!-- auto-summary:fields:AppearDelayMax -->

> **Summary.** Numeric value for appear delay max.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AppearDelayMax;
```

### bUseBoxTerritory


<!-- auto-summary:fields:bUseBoxTerritory -->

> **Summary.** Controls whether box territory is used.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseBoxTerritory;
```

### bInsideBoxTerritory


<!-- auto-summary:fields:bInsideBoxTerritory -->

> **Summary.** Boolean flag for inside box territory.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInsideBoxTerritory;
```

### SpawnedList


<!-- auto-summary:fields:SpawnedList -->

> **Summary.** Collection of spawned list values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIAEnemyBase*> SpawnedList;
```

Connected types: [AMIAEnemyBase](MIAEnemyBase.md).

### SpawnStack


<!-- auto-summary:fields:SpawnStack -->

> **Summary.** Collection of spawn stack values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FSpawnEnemyInfo> SpawnStack;
```

Connected types: [FSpawnEnemyInfo](SpawnEnemyInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAEnemyBase](MIAEnemyBase.md) | property | `OwnerSpawner` |
| [AMIASpawnFromTable](MIASpawnFromTable.md) | inherits | parent / interface |
| [AMIASpawnRaidEnemy](MIASpawnRaidEnemy.md) | inherits | parent / interface |
| [AMIASpawnReinforce](MIASpawnReinforce.md) | inherits | parent / interface |
| [AMIASpawnSimple](MIASpawnSimple.md) | inherits | parent / interface |
| [AMIASpawnSimple](MIASpawnSimple.md) | property | `ExclusiveSpawners` |
| [UMIASpawnManager](MIASpawnManager.md) | property | `SpawnerList` |
