# AMIAFishSpawn

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines fish spawn gameplay or editor data and behavior; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAFishSpawn">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAFishSpawn : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [FishOn](#fn-fishon) | callable |
| [FishhookThrown](#fn-fishhookthrown) | callable |
| [FishhookCollect](#fn-fishhookcollect) | callable |

<a id="fn-fishon"></a>
### FishOn


<!-- auto-summary:methods:FishOn -->

> **Summary.** Performs fish on using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
AActor* FishOn();
```

**Target:** a live `AMIAFishSpawn` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-fishhookthrown"></a>
### FishhookThrown


<!-- auto-summary:methods:FishhookThrown -->

> **Summary.** Performs fishhook thrown using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void FishhookThrown(const FVector Point, const int32 Bait);
```

**Target:** a live `AMIAFishSpawn` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Point` | Input | `const FVector` | — |
| `Bait` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-fishhookcollect"></a>
### FishhookCollect


<!-- auto-summary:methods:FishhookCollect -->

> **Summary.** Performs fishhook collect using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void FishhookCollect();
```

**Target:** a live `AMIAFishSpawn` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### FishSpawnInfos


<!-- auto-summary:fields:FishSpawnInfos -->

> **Summary.** Collection of fish spawn infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FFishSpawnInfo> FishSpawnInfos;
```

Connected types: [FFishSpawnInfo](FishSpawnInfo.md).

### SpawnedList


<!-- auto-summary:fields:SpawnedList -->

> **Summary.** Collection of spawned list values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIAFishBase*> SpawnedList;
```

Connected types: [AMIAFishBase](MIAFishBase.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAFishingArea](MIAFishingArea.md) | property | `FishSpawners` |
| [AMIAHoldingItem_FishingRodBase](MIAHoldingItem_FishingRodBase.md) | property | `RefSpawner` |
| [UMIAFishingPointInterface](MIAFishingPointInterface.md) | returns | [GetFishSpawner](MIAFishingPointInterface.md#fn-getfishspawner) |
| [UMIAGA_Player_FishingBase](MIAGA_Player_FishingBase.md) | property | `RefSpawner` |
