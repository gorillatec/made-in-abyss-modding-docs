# UMIAWallCrawlerComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds wall crawler behavior to its owning actor; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAWallCrawlerComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAWallCrawlerComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [WalkWallTo](#fn-walkwallto) | callable |
| [PushToWall](#fn-pushtowall) | callable |
| [OnOverlapEnd](#fn-onoverlapend) | callable |
| [OnOverlapBegin](#fn-onoverlapbegin) | callable |
| [IsInWallTerritory](#fn-isinwallterritory) | pure |

<a id="fn-walkwallto"></a>
### WalkWallTo


<!-- auto-summary:methods:WalkWallTo -->

> **Summary.** Projects movement onto the current surface.

```cpp
UFUNCTION(BlueprintCallable)
void WalkWallTo(float deltaTime, FVector Destination, FVector AimLocation, float MaxTurnSpeed);
```

**Target:** a live `UMIAWallCrawlerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |
| `Destination` | Input | `FVector` | — |
| `AimLocation` | Input | `FVector` | — |
| `MaxTurnSpeed` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-pushtowall"></a>
### PushToWall


<!-- auto-summary:methods:PushToWall -->

> **Summary.** Uses visibility traces to push a moving wall crawler toward the nearby surface.

```cpp
UFUNCTION(BlueprintCallable)
bool PushToWall(float deltaTime, bool bForceUpdate);
```

**Target:** a live `UMIAWallCrawlerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |
| `bForceUpdate` | Input | `bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onoverlapend"></a>
### OnOverlapEnd


<!-- auto-summary:methods:OnOverlapEnd -->

> **Summary.** The comparison uses the exact generated class FName.

```cpp
UFUNCTION(BlueprintCallable)
void OnOverlapEnd(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex);
```

**Target:** a live `UMIAWallCrawlerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedComponent` | Input | `UPrimitiveComponent*` | — |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| `OtherBodyIndex` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onoverlapbegin"></a>
### OnOverlapBegin


<!-- auto-summary:methods:OnOverlapBegin -->

> **Summary.** The comparison uses the exact generated class FName.

```cpp
UFUNCTION(BlueprintCallable)
void OnOverlapBegin(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult);
```

**Target:** a live `UMIAWallCrawlerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedComponent` | Input | `UPrimitiveComponent*` | — |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| `OtherBodyIndex` | Input | `int32` | — |
| `bFromSweep` | Input | `bool` | — |
| `SweepResult` | Input | `const FHitResult&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isinwallterritory"></a>
### IsInWallTerritory


<!-- auto-summary:methods:IsInWallTerritory -->

> **Summary.** Reports whether in wall territory is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsInWallTerritory() const;
```

**Target:** a live `UMIAWallCrawlerComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### CharacterOwner


<!-- auto-summary:fields:CharacterOwner -->

> **Summary.** Reference to the character owner object or class.

```cpp
UPROPERTY(BlueprintReadWrite, DuplicateTransient, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AMIAEnemyBase* CharacterOwner;
```

Connected types: [AMIAEnemyBase](MIAEnemyBase.md).

### OwnerMovementComponent


<!-- auto-summary:fields:OwnerMovementComponent -->

> **Summary.** Reference to the owner movement component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, DuplicateTransient, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UCharacterMovementComponent* OwnerMovementComponent;
```

### WallTerritory


<!-- auto-summary:fields:WallTerritory -->

> **Summary.** Reference to the wall territory object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAWallTerritory* WallTerritory;
```

Connected types: [AMIAWallTerritory](MIAWallTerritory.md).

### bLookDown


<!-- auto-summary:fields:bLookDown -->

> **Summary.** Boolean flag for look down.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bLookDown;
```
