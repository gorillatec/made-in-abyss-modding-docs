# AMIAAIControllerBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 19 · C++ access: `public` · callable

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

Header line 22 · C++ access: `public` · callable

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

Header line 25 · C++ access: `public` · callable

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

Header line 28 · C++ access: `public` · pure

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

Header line 31 · C++ access: `public` · callable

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

Header line 34 · C++ access: `public` · callable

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

Header line 37 · C++ access: `public` · callable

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

Header line 40 · C++ access: `public` · callable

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

Header line 43 · C++ access: `public` · callable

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

Header line 46 · C++ access: `public` · callable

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

Header line 49 · C++ access: `public` · callable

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

Header line 52 · C++ access: `public` · callable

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

Header line 55 · C++ access: `public` · callable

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

Header line 14 · C++ `public` · read/write in Blueprint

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
