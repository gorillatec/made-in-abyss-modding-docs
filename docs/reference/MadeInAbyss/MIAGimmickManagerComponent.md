# UMIAGimmickManagerComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 27 · C++ access: `public` · callable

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

Header line 30 · C++ access: `public` · callable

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

Header line 33 · C++ access: `public` · callable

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

Header line 36 · C++ access: `public` · callable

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

Header line 39 · C++ access: `public` · callable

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

Header line 42 · C++ access: `public` · callable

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

Header line 45 · C++ access: `public` · pure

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

Header line 15 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIAGimmickBase*> Gimmicks;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### SignificanceBucketSize

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
TArray<int32> SignificanceBucketSize;
```

### SignificanceDistance

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SignificanceDistance;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAGameModeBase](MIAGameModeBase.md) | property | `GimmickManager` |
