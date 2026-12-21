# AMIASpawnSimple

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines spawn simple gameplay or editor data and behavior; extends spawn base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASpawnSimple">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIASpawnSimple : public AMIASpawnBase
```

## Inheritance and interfaces

- [AMIASpawnBase](MIASpawnBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [PartyLocationReset](#fn-partylocationreset) | callable |
| [OnRejected](#fn-onrejected) | Blueprint implementation event; callable |
| [ConvertReinforceToSimple](#fn-convertreinforcetosimple) | callable |

<a id="fn-partylocationreset"></a>
### PartyLocationReset


<!-- auto-summary:methods:PartyLocationReset -->

> **Summary.** Party slot zero belongs to the player.

```cpp
UFUNCTION(BlueprintCallable)
void PartyLocationReset();
```

**Target:** a live `AMIASpawnSimple` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onrejected"></a>
### OnRejected


<!-- auto-summary:methods:OnRejected -->

> **Summary.** Handles the rejected event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void OnRejected();
```

**Target:** a live `AMIASpawnSimple` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-convertreinforcetosimple"></a>
### ConvertReinforceToSimple


<!-- auto-summary:methods:ConvertReinforceToSimple -->

> **Summary.** Converts reinforce to simple to the requested type.

```cpp
UFUNCTION(BlueprintCallable)
bool ConvertReinforceToSimple(const AActor* Actor);
```

**Target:** a live `AMIASpawnSimple` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `const AActor*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### StartInhabitNum


<!-- auto-summary:fields:StartInhabitNum -->

> **Summary.** Number or size of start inhabit num.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 StartInhabitNum;
```

### RandomGroup


<!-- auto-summary:fields:RandomGroup -->

> **Summary.** Numeric value for random group.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 RandomGroup;
```

### RandomIndex


<!-- auto-summary:fields:RandomIndex -->

> **Summary.** Position of random in its collection.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 RandomIndex;
```

### bCheckStopRandomSpawn


<!-- auto-summary:fields:bCheckStopRandomSpawn -->

> **Summary.** Boolean flag for check stop random spawn.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bCheckStopRandomSpawn;
```

### bInfiniteSpawn


<!-- auto-summary:fields:bInfiniteSpawn -->

> **Summary.** Boolean flag for infinite spawn.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bInfiniteSpawn;
```

### ExclusiveSpawners


<!-- auto-summary:fields:ExclusiveSpawners -->

> **Summary.** Collection of exclusive spawners values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIASpawnBase*> ExclusiveSpawners;
```

Connected types: [AMIASpawnBase](MIASpawnBase.md).

### QTE_PlayLocation


<!-- auto-summary:fields:QTE_PlayLocation -->

> **Summary.** Spatial value for Quick Time Event play location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ATargetPoint* QTE_PlayLocation;
```

### QTE_PlayerLocation


<!-- auto-summary:fields:QTE_PlayerLocation -->

> **Summary.** Spatial value for Quick Time Event player location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ATargetPoint* QTE_PlayerLocation;
```

### QTE_SupporterLocations


<!-- auto-summary:fields:QTE_SupporterLocations -->

> **Summary.** Collection of Quick Time Event supporter locations values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<ATargetPoint*> QTE_SupporterLocations;
```

### QTE_EnemyLocation


<!-- auto-summary:fields:QTE_EnemyLocation -->

> **Summary.** Spatial value for Quick Time Event enemy location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
ATargetPoint* QTE_EnemyLocation;
```

### QTE_DeathMotion


<!-- auto-summary:fields:QTE_DeathMotion -->

> **Summary.** Boolean value for Quick Time Event death motion.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool QTE_DeathMotion;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAEnemyBase](MIAEnemyBase.md) | Output reference | [IsPlayQTE / Spawner](MIAEnemyBase.md#fn-isplayqte) |
| [AMIASpawnKassho](MIASpawnKassho.md) | inherits | parent / interface |
