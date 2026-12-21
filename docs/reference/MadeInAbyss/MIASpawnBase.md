# AMIASpawnBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 89 · C++ access: `public` · callable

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

Header line 92 · C++ access: `public` · pure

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

Header line 96 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 100 · C++ access: `public` · pure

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

Header line 103 · C++ access: `public` · callable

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

Header line 107 · C++ access: `protected` · Blueprint implementation event; callable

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

Header line 111 · C++ access: `public` · callable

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

Header line 114 · C++ access: `public` · callable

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

Header line 118 · C++ access: `protected` · callable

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

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<TSubclassOf<AMIAEnemyBase>> SpawnEnemies;
```

Connected types: [AMIAEnemyBase](MIAEnemyBase.md).

### StatusID

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 StatusID;
```

### bRandomSpawnLocation

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bRandomSpawnLocation;
```

### SpawnTargets

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<ATargetPoint*> SpawnTargets;
```

### SafeSpawnTargets

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FSafeSpawnTarget> SafeSpawnTargets;
```

Connected types: [FSafeSpawnTarget](SafeSpawnTarget.md).

### CheckPoints

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<ATargetPoint*> CheckPoints;
```

### EnemySizeInfos

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FEnemySizeInfo> EnemySizeInfos;
```

Connected types: [FEnemySizeInfo](EnemySizeInfo.md).

### TerritoryRadius

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TerritoryRadius;
```

### TerritoryHeight

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TerritoryHeight;
```

### bPlayerIsInside

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPlayerIsInside;
```

### bSleeping

Header line 49 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSleeping;
```

### bCheckNavMesh

Header line 52 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCheckNavMesh;
```

### bCheckCharacter

Header line 55 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCheckCharacter;
```

### bInvokeEvent

Header line 58 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInvokeEvent;
```

### bEventBattle

Header line 61 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEventBattle;
```

### bUseGroundingDirection

Header line 64 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseGroundingDirection;
```

### AppearDelayMin

Header line 67 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AppearDelayMin;
```

### AppearDelayMax

Header line 70 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float AppearDelayMax;
```

### bUseBoxTerritory

Header line 73 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseBoxTerritory;
```

### bInsideBoxTerritory

Header line 76 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInsideBoxTerritory;
```

### SpawnedList

Header line 80 · C++ `protected` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIAEnemyBase*> SpawnedList;
```

Connected types: [AMIAEnemyBase](MIAEnemyBase.md).

### SpawnStack

Header line 83 · C++ `protected` · read/write in Blueprint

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
