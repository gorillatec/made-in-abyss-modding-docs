# UMIACharaCollisionComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds chara collision behavior to its owning actor; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIACharaCollisionComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIACharaCollisionComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnComponentEndOverlap](#fn-oncomponentendoverlap) | callable |
| [OnComponentBeginOverlap](#fn-oncomponentbeginoverlap) | callable |

<a id="fn-oncomponentendoverlap"></a>
### OnComponentEndOverlap


<!-- auto-summary:methods:OnComponentEndOverlap -->

> **Summary.** Handles the component end overlap event.

```cpp
UFUNCTION(BlueprintCallable)
void OnComponentEndOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex);
```

**Target:** a live `UMIACharaCollisionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedComponent` | Input | `UPrimitiveComponent*` | — |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| `OtherBodyIndex` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oncomponentbeginoverlap"></a>
### OnComponentBeginOverlap


<!-- auto-summary:methods:OnComponentBeginOverlap -->

> **Summary.** Handles the component begin overlap event.

```cpp
UFUNCTION(BlueprintCallable)
void OnComponentBeginOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult);
```

**Target:** a live `UMIACharaCollisionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedComponent` | Input | `UPrimitiveComponent*` | — |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| `OtherBodyIndex` | Input | `int32` | — |
| `bFromSweep` | Input | `bool` | — |
| `SweepResult` | Input | `const FHitResult&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bEnableSystem


<!-- auto-summary:fields:bEnableSystem -->

> **Summary.** Controls whether system is enabled.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEnableSystem;
```

### bIgnoredCollision


<!-- auto-summary:fields:bIgnoredCollision -->

> **Summary.** Boolean flag for ignored collision.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIgnoredCollision;
```

### UpVector


<!-- auto-summary:fields:UpVector -->

> **Summary.** Vector value for up vector.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector UpVector;
```

### OverlappingComponents


<!-- auto-summary:fields:OverlappingComponents -->

> **Summary.** Collection of overlapping components values.

```cpp
UPROPERTY(EditAnywhere, Export, meta=(AllowPrivateAccess=true))
TArray<TWeakObjectPtr<UPrimitiveComponent>> OverlappingComponents;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `CharaCollisionComponent` |
