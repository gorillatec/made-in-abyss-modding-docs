# AMIAWallTerritory

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines wall territory gameplay or editor data and behavior; extends trigger box.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAWallTerritory">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAWallTerritory : public ATriggerBox
```

## Inheritance and interfaces

- `ATriggerBox` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnActorOverlapEnd](#fn-onactoroverlapend) | callable |
| [OnActorOverlapBegin](#fn-onactoroverlapbegin) | callable |
| [IsPlayerInside](#fn-isplayerinside) | pure |

<a id="fn-onactoroverlapend"></a>
### OnActorOverlapEnd


<!-- auto-summary:methods:OnActorOverlapEnd -->

> **Summary.** Handles the actor overlap end event.

```cpp
UFUNCTION(BlueprintCallable)
void OnActorOverlapEnd(AActor* OverlappedActor, AActor* OtherActor);
```

**Target:** a live `AMIAWallTerritory` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedActor` | Input | `AActor*` | — |
| `OtherActor` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onactoroverlapbegin"></a>
### OnActorOverlapBegin


<!-- auto-summary:methods:OnActorOverlapBegin -->

> **Summary.** Handles the actor overlap begin event.

```cpp
UFUNCTION(BlueprintCallable)
void OnActorOverlapBegin(AActor* OverlappedActor, AActor* OtherActor);
```

**Target:** a live `AMIAWallTerritory` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedActor` | Input | `AActor*` | — |
| `OtherActor` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isplayerinside"></a>
### IsPlayerInside


<!-- auto-summary:methods:IsPlayerInside -->

> **Summary.** Checks whether the player is within the wall territory.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsPlayerInside() const;
```

**Target:** a live `AMIAWallTerritory` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bIsPlayerInside


<!-- auto-summary:fields:bIsPlayerInside -->

> **Summary.** Indicates whether the object is marked player inside.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsPlayerInside;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAWallCrawlerComponent](MIAWallCrawlerComponent.md) | property | `WallTerritory` |
