# UMIASetupItemManager

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Coordinates setup item objects and lifecycle.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASetupItemManager">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASetupItemManager : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [RemoveGimmickItem](#fn-removegimmickitem) | callable |
| [RegisterUsedImpressionBox](#fn-registerusedimpressionbox) | callable |
| [IsUsedImpressionBox](#fn-isusedimpressionbox) | pure |
| [GetSetupItemManager](#fn-getsetupitemmanager) | pure; static |
| [AddGimmickItem](#fn-addgimmickitem) | callable |

<a id="fn-removegimmickitem"></a>
### RemoveGimmickItem


<!-- auto-summary:methods:RemoveGimmickItem -->

> **Summary.** Removes gimmick item.

```cpp
UFUNCTION(BlueprintCallable)
void RemoveGimmickItem(AMIAGimmickBase* Gimmick);
```

**Target:** a live `UMIASetupItemManager` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Gimmick` | Input | `AMIAGimmickBase*` | [AMIAGimmickBase](MIAGimmickBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-registerusedimpressionbox"></a>
### RegisterUsedImpressionBox


<!-- auto-summary:methods:RegisterUsedImpressionBox -->

> **Summary.** Handles register used impression box.

```cpp
UFUNCTION(BlueprintCallable)
void RegisterUsedImpressionBox(AActor* Actor);
```

**Target:** a live `UMIASetupItemManager` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isusedimpressionbox"></a>
### IsUsedImpressionBox


<!-- auto-summary:methods:IsUsedImpressionBox -->

> **Summary.** Checks whether the impression box has already been used.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsUsedImpressionBox(AActor* Actor) const;
```

**Target:** a live `UMIASetupItemManager` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getsetupitemmanager"></a>
### GetSetupItemManager


<!-- auto-summary:methods:GetSetupItemManager -->

> **Summary.** Returns setup item manager.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
static UMIASetupItemManager* GetSetupItemManager();
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UMIASetupItemManager*` | [UMIASetupItemManager](MIASetupItemManager.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addgimmickitem"></a>
### AddGimmickItem


<!-- auto-summary:methods:AddGimmickItem -->

> **Summary.** Adds gimmick item.

```cpp
UFUNCTION(BlueprintCallable)
void AddGimmickItem(AMIAGimmickBase* Gimmick);
```

**Target:** a live `UMIASetupItemManager` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Gimmick` | Input | `AMIAGimmickBase*` | [AMIAGimmickBase](MIAGimmickBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RopeInfos


<!-- auto-summary:fields:RopeInfos -->

> **Summary.** Collection of rope infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIASetupItemInfo> RopeInfos;
```

Connected types: [FMIASetupItemInfo](MIASetupItemInfo.md).

### HakenInfos


<!-- auto-summary:fields:HakenInfos -->

> **Summary.** Collection of haken infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIASetupItemInfo> HakenInfos;
```

Connected types: [FMIASetupItemInfo](MIASetupItemInfo.md).

### GimmickItemInfos


<!-- auto-summary:fields:GimmickItemInfos -->

> **Summary.** Lookup table for gimmick item infos.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<AMIAGimmickBase*, FMIASetupItemInfo> GimmickItemInfos;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md), [FMIASetupItemInfo](MIASetupItemInfo.md).

### GimmickItemInfoDB


<!-- auto-summary:fields:GimmickItemInfoDB -->

> **Summary.** Reference to the gimmick item information db object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UDataTable* GimmickItemInfoDB;
```

### ItemWithReuseTimeUsedTimes


<!-- auto-summary:fields:ItemWithReuseTimeUsedTimes -->

> **Summary.** Lookup table for item with reuse time used times.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TMap<int32, float> ItemWithReuseTimeUsedTimes;
```

### UsedImpressionBoxInfos


<!-- auto-summary:fields:UsedImpressionBoxInfos -->

> **Summary.** Collection of used impression box infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAUsedImpressionBoxInfo> UsedImpressionBoxInfos;
```

Connected types: [FMIAUsedImpressionBoxInfo](MIAUsedImpressionBoxInfo.md).

### TempGimmickItemSpawnInfos


<!-- auto-summary:fields:TempGimmickItemSpawnInfos -->

> **Summary.** Collection of temp gimmick item spawn infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAGimmickItemSpawnInfo> TempGimmickItemSpawnInfos;
```

Connected types: [FMIAGimmickItemSpawnInfo](MIAGimmickItemSpawnInfo.md).

### UnusedGimmickItemSpawnInfos


<!-- auto-summary:fields:UnusedGimmickItemSpawnInfos -->

> **Summary.** Collection of unused gimmick item spawn infos values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FMIAGimmickItemSpawnInfo> UnusedGimmickItemSpawnInfos;
```

Connected types: [FMIAGimmickItemSpawnInfo](MIAGimmickItemSpawnInfo.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGameInstance](MIAGameInstance.md) | property | `SetupItemManager` |
