# FMIADebugFlag

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured debug flag data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIADebugFlag">Open this type in the interactive class reference</a>

```cpp
struct FMIADebugFlag
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bShowGameplayTag


<!-- auto-summary:fields:bShowGameplayTag -->

> **Summary.** Boolean flag for show gameplay tag.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowGameplayTag;
```

### bShowMapEnvironment


<!-- auto-summary:fields:bShowMapEnvironment -->

> **Summary.** Boolean flag for show map environment.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowMapEnvironment;
```

### bHideWidget


<!-- auto-summary:fields:bHideWidget -->

> **Summary.** Boolean flag for hide widget.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bHideWidget;
```

### bRecvDamage1


<!-- auto-summary:fields:bRecvDamage1 -->

> **Summary.** Boolean flag for recv damage1.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bRecvDamage1;
```

### bSendDamage1


<!-- auto-summary:fields:bSendDamage1 -->

> **Summary.** Boolean flag for send damage1.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSendDamage1;
```

### bSendDamageFull


<!-- auto-summary:fields:bSendDamageFull -->

> **Summary.** Boolean flag for send damage full.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSendDamageFull;
```

### bSkipCalculate


<!-- auto-summary:fields:bSkipCalculate -->

> **Summary.** Boolean flag for skip calculate.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSkipCalculate;
```

### SendAbnormal


<!-- auto-summary:fields:SendAbnormal -->

> **Summary.** Numeric value for send abnormal.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
uint8 SendAbnormal;
```

### bShowEnemyName


<!-- auto-summary:fields:bShowEnemyName -->

> **Summary.** Boolean flag for show enemy name.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowEnemyName;
```

### bPauseEnemyAI


<!-- auto-summary:fields:bPauseEnemyAI -->

> **Summary.** Boolean flag for pause enemy artificial intelligence.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bPauseEnemyAI;
```

### bStopRandomSpawn


<!-- auto-summary:fields:bStopRandomSpawn -->

> **Summary.** Boolean flag for stop random spawn.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bStopRandomSpawn;
```

### bShowRisingLoad


<!-- auto-summary:fields:bShowRisingLoad -->

> **Summary.** Boolean flag for show rising load.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowRisingLoad;
```

### bShowPlayerPosition


<!-- auto-summary:fields:bShowPlayerPosition -->

> **Summary.** Boolean flag for show player position.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowPlayerPosition;
```

### bShowFloorMaterial


<!-- auto-summary:fields:bShowFloorMaterial -->

> **Summary.** Boolean flag for show floor material.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowFloorMaterial;
```

### bShowCollision


<!-- auto-summary:fields:bShowCollision -->

> **Summary.** Boolean flag for show collision.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowCollision;
```

### bShowHitCollision


<!-- auto-summary:fields:bShowHitCollision -->

> **Summary.** Boolean flag for show hit collision.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowHitCollision;
```

### bShowNavMesh


<!-- auto-summary:fields:bShowNavMesh -->

> **Summary.** Boolean flag for show nav mesh.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowNavMesh;
```

### bShowMovePath


<!-- auto-summary:fields:bShowMovePath -->

> **Summary.** Boolean flag for show move path.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowMovePath;
```

### bShowMoveAimming


<!-- auto-summary:fields:bShowMoveAimming -->

> **Summary.** Boolean flag for show move aimming.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowMoveAimming;
```

### bShowMoveTarget


<!-- auto-summary:fields:bShowMoveTarget -->

> **Summary.** Boolean flag for show move target.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowMoveTarget;
```

### bShowSneakingInfo


<!-- auto-summary:fields:bShowSneakingInfo -->

> **Summary.** Boolean flag for show sneaking information.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowSneakingInfo;
```

### bShowTerritory


<!-- auto-summary:fields:bShowTerritory -->

> **Summary.** Boolean flag for show territory.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowTerritory;
```

### bShowSpawnInfo


<!-- auto-summary:fields:bShowSpawnInfo -->

> **Summary.** Boolean flag for show spawn information.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowSpawnInfo;
```

### bDontSpawn


<!-- auto-summary:fields:bDontSpawn -->

> **Summary.** Boolean flag for dont spawn.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDontSpawn;
```

### Supporter1


<!-- auto-summary:fields:Supporter1 -->

> **Summary.** Numeric value for supporter1.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Supporter1;
```

### Supporter2


<!-- auto-summary:fields:Supporter2 -->

> **Summary.** Numeric value for supporter2.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 Supporter2;
```

### EventNo


<!-- auto-summary:fields:EventNo -->

> **Summary.** Numeric value for event no.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EventNo;
```

### PlayCount


<!-- auto-summary:fields:PlayCount -->

> **Summary.** Number of play.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 PlayCount;
```

### BackpackWeight


<!-- auto-summary:fields:BackpackWeight -->

> **Summary.** Numeric value for backpack weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float BackpackWeight;
```

### FishingBaitItemId


<!-- auto-summary:fields:FishingBaitItemId -->

> **Summary.** Identifier for fishing bait item.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 FishingBaitItemId;
```

### BulletItemId


<!-- auto-summary:fields:BulletItemId -->

> **Summary.** Identifier for bullet item.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 BulletItemId;
```

### ArrowItemId


<!-- auto-summary:fields:ArrowItemId -->

> **Summary.** Identifier for arrow item.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 ArrowItemId;
```

### AbyssCurseLevel


<!-- auto-summary:fields:AbyssCurseLevel -->

> **Summary.** Numeric value for abyss curse level.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 AbyssCurseLevel;
```

### AbyssCurseWhistleRank


<!-- auto-summary:fields:AbyssCurseWhistleRank -->

> **Summary.** Numeric value for abyss curse whistle rank.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 AbyssCurseWhistleRank;
```

### bShowRopeLength


<!-- auto-summary:fields:bShowRopeLength -->

> **Summary.** Boolean flag for show rope length.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bShowRopeLength;
```

### bRegMode


<!-- auto-summary:fields:bRegMode -->

> **Summary.** Boolean flag for reg mode.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bRegMode;
```

### bMiningPointsUnlimited


<!-- auto-summary:fields:bMiningPointsUnlimited -->

> **Summary.** Boolean flag for mining points unlimited.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bMiningPointsUnlimited;
```

### bIgnoreGimmickItem


<!-- auto-summary:fields:bIgnoreGimmickItem -->

> **Summary.** Boolean flag for ignore gimmick item.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIgnoreGimmickItem;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASingletonObject](MIASingletonObject.md) | property | `DebugFlag` |
