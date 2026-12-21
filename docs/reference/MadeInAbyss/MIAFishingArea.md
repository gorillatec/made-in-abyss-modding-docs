# AMIAFishingArea

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 84 · C++ access: `private` · callable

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

Header line 87 · C++ access: `private` · callable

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

Header line 91 · C++ access: `public` · callable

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

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USceneComponent* SceneComp;
```

### AreaSpline

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USplineComponent* AreaSpline;
```

### CastPointHandle

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USceneComponent* CastPointHandle;
```

### FishSpawners

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIAFishSpawn*> FishSpawners;
```

Connected types: [AMIAFishSpawn](MIAFishSpawn.md).

### CastPointDistance

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CastPointDistance;
```

### FilletPointDistance

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FilletPointDistance;
```

### bSwapCastFillet

Header line 37 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bSwapCastFillet;
```

### CastPointSubDivideNum

Header line 40 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CastPointSubDivideNum;
```

### FilletPointSubDivideNum

Header line 43 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 FilletPointSubDivideNum;
```

### CollisionSubDivideNum

Header line 46 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 CollisionSubDivideNum;
```

### FishingAreaIcon

Header line 49 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UBillboardComponent* FishingAreaIcon;
```

### CastPointIcon

Header line 52 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UBillboardComponent* CastPointIcon;
```

### FilletPointIcon

Header line 55 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UBillboardComponent* FilletPointIcon;
```

### InnerMesh

Header line 58 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UStaticMesh* InnerMesh;
```

### OuterMesh

Header line 61 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UStaticMesh* OuterMesh;
```

### CastPointSpline

Header line 65 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USplineComponent* CastPointSpline;
```

### FilletPointSpline

Header line 68 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USplineComponent* FilletPointSpline;
```

### InnerCollisions

Header line 71 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
TArray<USplineMeshComponent*> InnerCollisions;
```

### OuterCollisions

Header line 74 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
TArray<USplineMeshComponent*> OuterCollisions;
```

### bDirty

Header line 77 · C++ `private` · read/write in Blueprint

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
