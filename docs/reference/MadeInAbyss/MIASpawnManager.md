# UMIASpawnManager

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASpawnManager">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASpawnManager : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [Wakeup](#fn-wakeup) | callable |
| [SetRaidEnable](#fn-setraidenable) | callable |
| [RemoveLureItem](#fn-removelureitem) | callable |
| [Initialize](#fn-initialize) | callable |
| [HideEnemies](#fn-hideenemies) | callable |
| [FindNearbyEnemy](#fn-findnearbyenemy) | callable |
| [EnemyWasInvited](#fn-enemywasinvited) | callable |

<a id="fn-wakeup"></a>
### Wakeup

Header line 37 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void Wakeup(const bool bIsLoad);
```

**Target:** a live `UMIASpawnManager` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bIsLoad` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setraidenable"></a>
### SetRaidEnable

Header line 40 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
bool SetRaidEnable(const bool bEnable);
```

**Target:** a live `UMIASpawnManager` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bEnable` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-removelureitem"></a>
### RemoveLureItem

Header line 43 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void RemoveLureItem(AMIAGimmickBase* Item);
```

**Target:** a live `UMIASpawnManager` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `AMIAGimmickBase*` | [AMIAGimmickBase](MIAGimmickBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initialize"></a>
### Initialize

Header line 46 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void Initialize();
```

**Target:** a live `UMIASpawnManager` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-hideenemies"></a>
### HideEnemies

Header line 49 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void HideEnemies(const bool bHide);
```

**Target:** a live `UMIASpawnManager` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bHide` | Input | `const bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-findnearbyenemy"></a>
### FindNearbyEnemy

Header line 52 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
AActor* FindNearbyEnemy(const AActor* Actor);
```

**Target:** a live `UMIASpawnManager` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `const AActor*` | — |
| Return value | Output | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enemywasinvited"></a>
### EnemyWasInvited

Header line 55 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void EnemyWasInvited(const AActor* Item, const AMIAEnemyBase* Enemy);
```

**Target:** a live `UMIASpawnManager` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Item` | Input | `const AActor*` | — |
| `Enemy` | Input | `const AMIAEnemyBase*` | [AMIAEnemyBase](MIAEnemyBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SpawnerList

Header line 17 · C++ `public` · no Blueprint read/write flag

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<uint32, TWeakObjectPtr<AMIASpawnBase>> SpawnerList;
```

Connected types: [AMIASpawnBase](MIASpawnBase.md).

### RaidSpawnerList

Header line 20 · C++ `public` · no Blueprint read/write flag

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<TWeakObjectPtr<AMIASpawnRaidEnemy>> RaidSpawnerList;
```

Connected types: [AMIASpawnRaidEnemy](MIASpawnRaidEnemy.md).

### MapStayTime

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MapStayTime;
```

### LureInfos

Header line 26 · C++ `public` · no Blueprint read/write flag

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<uint32, FLureInfo> LureInfos;
```

Connected types: [FLureInfo](LureInfo.md).

### SmokeCandles

Header line 29 · C++ `public` · no Blueprint read/write flag

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<TWeakObjectPtr<AMIAGimmickBase>> SmokeCandles;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### HidedEnemies

Header line 32 · C++ `public` · no Blueprint read/write flag

```cpp
UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<TWeakObjectPtr<AMIAEnemyBase>> HidedEnemies;
```

Connected types: [AMIAEnemyBase](MIAEnemyBase.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGameInstance](MIAGameInstance.md) | property | `SpawnManager` |
