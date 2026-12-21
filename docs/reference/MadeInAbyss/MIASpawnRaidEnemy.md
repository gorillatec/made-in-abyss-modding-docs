# AMIASpawnRaidEnemy

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Schedules raid arrivals, places raid enemies, and checks player activity and territory.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASpawnRaidEnemy">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIASpawnRaidEnemy : public AMIASpawnBase
```

## Inheritance and interfaces

- [AMIASpawnBase](MIASpawnBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [IsGround](#fn-isground) | pure |

<a id="fn-isground"></a>
### IsGround


<!-- auto-summary:methods:IsGround -->

> **Summary.** Checks the player-zero traversal tags used by the raid condition.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsGround();
```

**Target:** a live `AMIASpawnRaidEnemy` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SpawnStartTimes


<!-- auto-summary:fields:SpawnStartTimes -->

> **Summary.** Collection of spawn start times values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<float> SpawnStartTimes;
```

### TerritoryOffset


<!-- auto-summary:fields:TerritoryOffset -->

> **Summary.** Spatial value for territory offset.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TerritoryOffset;
```

### FlyHeight


<!-- auto-summary:fields:FlyHeight -->

> **Summary.** Spatial limit or size for fly height.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FlyHeight;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIASpawnManager](MIASpawnManager.md) | property | `RaidSpawnerList` |
