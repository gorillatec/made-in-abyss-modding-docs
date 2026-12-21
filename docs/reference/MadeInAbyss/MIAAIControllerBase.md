# AMIAAIControllerBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared artificial intelligence controller behavior and data; extends artificial intelligence blackboard.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAIControllerBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAAIControllerBase : public AMIAAIBlackboard
```

## Inheritance and interfaces

- [AMIAAIBlackboard](MIAAIBlackboard.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetTickInterval](#fn-settickinterval) | callable |
| [NavSmoothMove](#fn-navsmoothmove) | callable |
| [NavSetup](#fn-navsetup) | callable |
| [NavIsGoal](#fn-navisgoal) | pure |
| [NavFindPath](#fn-navfindpath) | callable |
| [FlyMoveTo](#fn-flymoveto) | callable |
| [FindEvacuationLocation](#fn-findevacuationlocation) | callable |
| [FindConeLocation](#fn-findconelocation) | callable |
| [FindCircledLocation](#fn-findcircledlocation) | callable |
| [CircleMoveSetup](#fn-circlemovesetup) | callable |
| [CircleMove](#fn-circlemove) | callable |
| [CheckIsOnNavMesh](#fn-checkisonnavmesh) | callable |
| [CheckAvoidWall](#fn-checkavoidwall) | callable |

<a id="fn-settickinterval"></a>
### SetTickInterval


<!-- auto-summary:methods:SetTickInterval -->

> **Summary.** Sets or updates tick interval.

```cpp
UFUNCTION(BlueprintCallable)
void SetTickInterval(float Interval);
```

**Target:** a live `AMIAAIControllerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Interval` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-navsmoothmove"></a>
### NavSmoothMove


<!-- auto-summary:methods:NavSmoothMove -->

> **Summary.** Handles nav smooth move.

```cpp
UFUNCTION(BlueprintCallable)
bool NavSmoothMove();
```

**Target:** a live `AMIAAIControllerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-navsetup"></a>
### NavSetup


<!-- auto-summary:methods:NavSetup -->

> **Summary.** Handles nav setup.

```cpp
UFUNCTION(BlueprintCallable)
void NavSetup(const FBlackboardKeySelector& TargetKey, float AcceptableRadius, float RerootInterval, float SpeedScale, float RotateInterpSpeed, float OrbitRadius);
```

**Target:** a live `AMIAAIControllerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TargetKey` | Input | `const FBlackboardKeySelector&` | — |
| `AcceptableRadius` | Input | `float` | — |
| `RerootInterval` | Input | `float` | — |
| `SpeedScale` | Input | `float` | — |
| `RotateInterpSpeed` | Input | `float` | — |
| `OrbitRadius` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-navisgoal"></a>
### NavIsGoal


<!-- auto-summary:methods:NavIsGoal -->

> **Summary.** Checks whether the AI route has reached its goal.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool NavIsGoal();
```

**Target:** a live `AMIAAIControllerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-navfindpath"></a>
### NavFindPath


<!-- auto-summary:methods:NavFindPath -->

> **Summary.** Handles nav find path.

```cpp
UFUNCTION(BlueprintCallable)
bool NavFindPath();
```

**Target:** a live `AMIAAIControllerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-flymoveto"></a>
### FlyMoveTo


<!-- auto-summary:methods:FlyMoveTo -->

> **Summary.** Moves the controlled AI character toward a flying destination.

```cpp
UFUNCTION(BlueprintCallable)
bool FlyMoveTo(const FVector& TargetLoc, const float GoalRadius, const bool bMove2D);
```

**Target:** a live `AMIAAIControllerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TargetLoc` | Input | `const FVector&` | — |
| `GoalRadius` | Input | `const float` | — |
| `bMove2D` | Input | `const bool` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-findevacuationlocation"></a>
### FindEvacuationLocation


<!-- auto-summary:methods:FindEvacuationLocation -->

> **Summary.** Finds evacuation location.

```cpp
UFUNCTION(BlueprintCallable)
bool FindEvacuationLocation(const FBlackboardKeySelector& Observed, const FBlackboardKeySelector& CenterKey, const float Length);
```

**Target:** a live `AMIAAIControllerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Observed` | Input | `const FBlackboardKeySelector&` | — |
| `CenterKey` | Input | `const FBlackboardKeySelector&` | — |
| `Length` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-findconelocation"></a>
### FindConeLocation


<!-- auto-summary:methods:FindConeLocation -->

> **Summary.** Redirects out-of-territory enemy goals toward center.

```cpp
UFUNCTION(BlueprintCallable)
bool FindConeLocation(const FBlackboardKeySelector& Observed, const float RadiusMin, const float RadiusMax, const float StartAngle, const float EndAngle);
```

**Target:** a live `AMIAAIControllerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Observed` | Input | `const FBlackboardKeySelector&` | — |
| `RadiusMin` | Input | `const float` | — |
| `RadiusMax` | Input | `const float` | — |
| `StartAngle` | Input | `const float` | — |
| `EndAngle` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-findcircledlocation"></a>
### FindCircledLocation


<!-- auto-summary:methods:FindCircledLocation -->

> **Summary.** Path originates at CenterKey.

```cpp
UFUNCTION(BlueprintCallable)
bool FindCircledLocation(const FBlackboardKeySelector& Observed, const FBlackboardKeySelector& CenterKey, const float RadiusMin, const float RadiusMax);
```

**Target:** a live `AMIAAIControllerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Observed` | Input | `const FBlackboardKeySelector&` | — |
| `CenterKey` | Input | `const FBlackboardKeySelector&` | — |
| `RadiusMin` | Input | `const float` | — |
| `RadiusMax` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-circlemovesetup"></a>
### CircleMoveSetup


<!-- auto-summary:methods:CircleMoveSetup -->

> **Summary.** Handles circle move setup.

```cpp
UFUNCTION(BlueprintCallable)
void CircleMoveSetup(const float Radius, const float HeadAim, const float SpeedScale);
```

**Target:** a live `AMIAAIControllerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Radius` | Input | `const float` | — |
| `HeadAim` | Input | `const float` | — |
| `SpeedScale` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-circlemove"></a>
### CircleMove


<!-- auto-summary:methods:CircleMove -->

> **Summary.** Handles circle move.

```cpp
UFUNCTION(BlueprintCallable)
FVector CircleMove(const float deltaTime);
```

**Target:** a live `AMIAAIControllerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `const float` | — |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkisonnavmesh"></a>
### CheckIsOnNavMesh


<!-- auto-summary:methods:CheckIsOnNavMesh -->

> **Summary.** Uses the movement component navigation properties and an explicit zero projection extent.

```cpp
UFUNCTION(BlueprintCallable)
bool CheckIsOnNavMesh(FVector Location, FVector& NavLocation);
```

**Target:** a live `AMIAAIControllerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Location` | Input | `FVector` | — |
| `NavLocation` | Output reference | `FVector&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-checkavoidwall"></a>
### CheckAvoidWall


<!-- auto-summary:methods:CheckAvoidWall -->

> **Summary.** Probe order 0, +45, -45, +100, -100, 180.

```cpp
UFUNCTION(BlueprintCallable)
bool CheckAvoidWall(const FBlackboardKeySelector& Observed, const float Radius);
```

**Target:** a live `AMIAAIControllerBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Observed` | Input | `const FBlackboardKeySelector&` | — |
| `Radius` | Input | `const float` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OwnerPawn


<!-- auto-summary:fields:OwnerPawn -->

> **Summary.** Reference to the owner pawn object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAAICharacterBase* OwnerPawn;
```

Connected types: [AMIAAICharacterBase](MIAAICharacterBase.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | property | `AIController` |
| [AMIAEnemyAIController](MIAEnemyAIController.md) | inherits | parent / interface |
