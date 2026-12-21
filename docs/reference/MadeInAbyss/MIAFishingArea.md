# AMIAFishingArea

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines fishing area gameplay or editor data and behavior; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAFishingArea">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAFishingArea : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnComponentEndOverlap_Inner](#fn-oncomponentendoverlap_inner) | callable |
| [OnComponentBeginOverlap_Inner](#fn-oncomponentbeginoverlap_inner) | callable |
| [GenerateOtherSpline](#fn-generateotherspline) | callable |

<a id="fn-oncomponentendoverlap_inner"></a>
### OnComponentEndOverlap_Inner


<!-- auto-summary:methods:OnComponentEndOverlap_Inner -->

> **Summary.** Handles the component end overlap inner event.

```cpp
UFUNCTION(BlueprintCallable)
void OnComponentEndOverlap_Inner(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex);
```

**Target:** a live `AMIAFishingArea` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedComponent` | Input | `UPrimitiveComponent*` | — |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| `OtherBodyIndex` | Input | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-oncomponentbeginoverlap_inner"></a>
### OnComponentBeginOverlap_Inner


<!-- auto-summary:methods:OnComponentBeginOverlap_Inner -->

> **Summary.** Handles the component begin overlap inner event.

```cpp
UFUNCTION(BlueprintCallable)
void OnComponentBeginOverlap_Inner(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult);
```

**Target:** a live `AMIAFishingArea` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `OverlappedComponent` | Input | `UPrimitiveComponent*` | — |
| `OtherActor` | Input | `AActor*` | — |
| `OtherComp` | Input | `UPrimitiveComponent*` | — |
| `OtherBodyIndex` | Input | `int32` | — |
| `bFromSweep` | Input | `bool` | — |
| `SweepResult` | Input | `const FHitResult&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-generateotherspline"></a>
### GenerateOtherSpline


<!-- auto-summary:methods:GenerateOtherSpline -->

> **Summary.** Performs generate other spline using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void GenerateOtherSpline();
```

**Target:** a live `AMIAFishingArea` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SceneComp


<!-- auto-summary:fields:SceneComp -->

> **Summary.** Reference to the scene comp object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USceneComponent* SceneComp;
```

### AreaSpline


<!-- auto-summary:fields:AreaSpline -->

> **Summary.** Reference to the area spline object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USplineComponent* AreaSpline;
```

### CastPointHandle


<!-- auto-summary:fields:CastPointHandle -->

> **Summary.** Reference to the cast point handle object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USceneComponent* CastPointHandle;
```

### FishSpawners


<!-- auto-summary:fields:FishSpawners -->

> **Summary.** Collection of fish spawners values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIAFishSpawn*> FishSpawners;
```

Connected types: [AMIAFishSpawn](MIAFishSpawn.md).

### CastPointDistance


<!-- auto-summary:fields:CastPointDistance -->

> **Summary.** Spatial limit or size for cast point distance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CastPointDistance;
```

### FilletPointDistance


<!-- auto-summary:fields:FilletPointDistance -->

> **Summary.** Spatial limit or size for fillet point distance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FilletPointDistance;
```

### bSwapCastFillet


<!-- auto-summary:fields:bSwapCastFillet -->

> **Summary.** Boolean flag for swap cast fillet.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSwapCastFillet;
```

### CastPointSubDivideNum


<!-- auto-summary:fields:CastPointSubDivideNum -->

> **Summary.** Number or size of cast point sub divide num.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CastPointSubDivideNum;
```

### FilletPointSubDivideNum


<!-- auto-summary:fields:FilletPointSubDivideNum -->

> **Summary.** Number or size of fillet point sub divide num.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 FilletPointSubDivideNum;
```

### CollisionSubDivideNum


<!-- auto-summary:fields:CollisionSubDivideNum -->

> **Summary.** Number or size of collision sub divide num.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CollisionSubDivideNum;
```

### FishingAreaIcon


<!-- auto-summary:fields:FishingAreaIcon -->

> **Summary.** Reference to the fishing area icon object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UBillboardComponent* FishingAreaIcon;
```

### CastPointIcon


<!-- auto-summary:fields:CastPointIcon -->

> **Summary.** Reference to the cast point icon object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UBillboardComponent* CastPointIcon;
```

### FilletPointIcon


<!-- auto-summary:fields:FilletPointIcon -->

> **Summary.** Reference to the fillet point icon object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UBillboardComponent* FilletPointIcon;
```

### InnerMesh


<!-- auto-summary:fields:InnerMesh -->

> **Summary.** Reference to the inner mesh object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UStaticMesh* InnerMesh;
```

### OuterMesh


<!-- auto-summary:fields:OuterMesh -->

> **Summary.** Reference to the outer mesh object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UStaticMesh* OuterMesh;
```

### CastPointSpline


<!-- auto-summary:fields:CastPointSpline -->

> **Summary.** Reference to the cast point spline object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USplineComponent* CastPointSpline;
```

### FilletPointSpline


<!-- auto-summary:fields:FilletPointSpline -->

> **Summary.** Reference to the fillet point spline object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USplineComponent* FilletPointSpline;
```

### InnerCollisions


<!-- auto-summary:fields:InnerCollisions -->

> **Summary.** Collection of inner collisions values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
TArray<USplineMeshComponent*> InnerCollisions;
```

### OuterCollisions


<!-- auto-summary:fields:OuterCollisions -->

> **Summary.** Collection of outer collisions values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
TArray<USplineMeshComponent*> OuterCollisions;
```

### bDirty


<!-- auto-summary:fields:bDirty -->

> **Summary.** Boolean flag for dirty.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDirty;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `RefFishingAreaActor` |
| [UMIAGA_Player_FishingBase](MIAGA_Player_FishingBase.md) | property | `RefFishingArea` |
