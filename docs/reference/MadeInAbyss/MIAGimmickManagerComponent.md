# UMIAGimmickManagerComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Coordinates gimmick objects and lifecycle; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGimmickManagerComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGimmickManagerComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateSignificance](#fn-updatesignificance) | callable |
| [UnregisterGimmick](#fn-unregistergimmick) | callable |
| [RegisterGimmick](#fn-registergimmick) | callable |
| [OnLevelSetup](#fn-onlevelsetup) | callable |
| [InitializeMiningPoints](#fn-initializeminingpoints) | callable |
| [InitializeCollectingPoints](#fn-initializecollectingpoints) | callable |
| [GetNorthVector](#fn-getnorthvector) | pure |

<a id="fn-updatesignificance"></a>
### UpdateSignificance


<!-- auto-summary:methods:UpdateSignificance -->

> **Summary.** Updates significance.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateSignificance(const TArray<FTransform>& Viewpoints);
```

**Target:** a live `UMIAGimmickManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Viewpoints` | Input | `const TArray<FTransform>&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-unregistergimmick"></a>
### UnregisterGimmick


<!-- auto-summary:methods:UnregisterGimmick -->

> **Summary.** Removes all matching pointers by swapping in the tail entry, including duplicates.

```cpp
UFUNCTION(BlueprintCallable)
void UnregisterGimmick(AMIAGimmickBase* Gimmick);
```

**Target:** a live `UMIAGimmickManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Gimmick` | Input | `AMIAGimmickBase*` | [AMIAGimmickBase](MIAGimmickBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-registergimmick"></a>
### RegisterGimmick


<!-- auto-summary:methods:RegisterGimmick -->

> **Summary.** Performs register gimmick using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void RegisterGimmick(AMIAGimmickBase* Gimmick);
```

**Target:** a live `UMIAGimmickManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Gimmick` | Input | `AMIAGimmickBase*` | [AMIAGimmickBase](MIAGimmickBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onlevelsetup"></a>
### OnLevelSetup


<!-- auto-summary:methods:OnLevelSetup -->

> **Summary.** The argument is unused.

```cpp
UFUNCTION(BlueprintCallable)
void OnLevelSetup(const int32 MapId);
```

**Target:** a live `UMIAGimmickManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MapId` | Input | `const int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initializeminingpoints"></a>
### InitializeMiningPoints


<!-- auto-summary:methods:InitializeMiningPoints -->

> **Summary.** ID 5 uses parameters 0 through 4.

```cpp
UFUNCTION(BlueprintCallable)
void InitializeMiningPoints();
```

**Target:** a live `UMIAGimmickManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initializecollectingpoints"></a>
### InitializeCollectingPoints


<!-- auto-summary:methods:InitializeCollectingPoints -->

> **Summary.** Saved -1 removes a point and -2 rolls it.

```cpp
UFUNCTION(BlueprintCallable)
void InitializeCollectingPoints();
```

**Target:** a live `UMIAGimmickManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getnorthvector"></a>
### GetNorthVector


<!-- auto-summary:methods:GetNorthVector -->

> **Summary.** Adds each magnetic field direction with inverse-square attenuation beyond unit denominator.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector GetNorthVector(const FVector& TargetLocation, const FVector& DefaultNorthVector) const;
```

**Target:** a live `UMIAGimmickManagerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TargetLocation` | Input | `const FVector&` | — |
| `DefaultNorthVector` | Input | `const FVector&` | — |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Gimmicks


<!-- auto-summary:fields:Gimmicks -->

> **Summary.** Collection of gimmicks values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIAGimmickBase*> Gimmicks;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### SignificanceBucketSize


<!-- auto-summary:fields:SignificanceBucketSize -->

> **Summary.** Number or size of significance bucket size.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<int32> SignificanceBucketSize;
```

### SignificanceDistance


<!-- auto-summary:fields:SignificanceDistance -->

> **Summary.** Spatial limit or size for significance distance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SignificanceDistance;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAGameModeBase](MIAGameModeBase.md) | property | `GimmickManager` |
