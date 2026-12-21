# AMIAPullRope

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines pull rope gameplay or editor data and behavior; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPullRope">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAPullRope : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateSplineMeshes](#fn-updatesplinemeshes) | callable |
| [StoreRope](#fn-storerope) | callable |
| [Stop](#fn-stop) | callable |
| [Start](#fn-start) | callable |
| [IsBusy](#fn-isbusy) | pure |
| [Initialize](#fn-initialize) | callable |
| [Enabled](#fn-enabled) | callable |
| [Disabled](#fn-disabled) | callable |

<a id="fn-updatesplinemeshes"></a>
### UpdateSplineMeshes


<!-- auto-summary:methods:UpdateSplineMeshes -->

> **Summary.** Updates spline meshes from current game state.

```cpp
UFUNCTION(BlueprintCallable)
float UpdateSplineMeshes(const FVector& tailPos);
```

**Target:** a live `AMIAPullRope` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `tailPos` | Input | `const FVector&` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-storerope"></a>
### StoreRope


<!-- auto-summary:methods:StoreRope -->

> **Summary.** Performs store rope using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void StoreRope(const FVector& tailPos);
```

**Target:** a live `AMIAPullRope` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `tailPos` | Input | `const FVector&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stop"></a>
### Stop


<!-- auto-summary:methods:Stop -->

> **Summary.** Stops playback or behavior.

```cpp
UFUNCTION(BlueprintCallable)
void Stop();
```

**Target:** a live `AMIAPullRope` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-start"></a>
### Start


<!-- auto-summary:methods:Start -->

> **Summary.** Starts behavior.

```cpp
UFUNCTION(BlueprintCallable)
void Start(const FVector& tailPos);
```

**Target:** a live `AMIAPullRope` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `tailPos` | Input | `const FVector&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isbusy"></a>
### IsBusy


<!-- auto-summary:methods:IsBusy -->

> **Summary.** Reports whether busy is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsBusy() const;
```

**Target:** a live `AMIAPullRope` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-initialize"></a>
### Initialize


<!-- auto-summary:methods:Initialize -->

> **Summary.** Initializes data.

```cpp
UFUNCTION(BlueprintCallable)
void Initialize(ACharacter* ownerChara);
```

**Target:** a live `AMIAPullRope` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ownerChara` | Input | `ACharacter*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enabled"></a>
### Enabled


<!-- auto-summary:methods:Enabled -->

> **Summary.** Enables d behavior.

```cpp
UFUNCTION(BlueprintCallable)
void Enabled(bool bEnable);
```

**Target:** a live `AMIAPullRope` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bEnable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-disabled"></a>
### Disabled


<!-- auto-summary:methods:Disabled -->

> **Summary.** Disables d behavior.

```cpp
UFUNCTION(BlueprintCallable)
void Disabled(bool bDisable);
```

**Target:** a live `AMIAPullRope` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bDisable` | Input | `bool` | — |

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

### FormMesh


<!-- auto-summary:fields:FormMesh -->

> **Summary.** Reference to the form mesh object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USkeletalMeshComponent* FormMesh;
```

### SplinePath


<!-- auto-summary:fields:SplinePath -->

> **Summary.** Reference to the spline path object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USplineComponent* SplinePath;
```

### Mesh


<!-- auto-summary:fields:Mesh -->

> **Summary.** Reference to the mesh object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UStaticMesh* Mesh;
```

### SplineMeshMaterial


<!-- auto-summary:fields:SplineMeshMaterial -->

> **Summary.** Reference to the spline mesh material object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMaterialInterface* SplineMeshMaterial;
```

### SplineMeshSegmentNum


<!-- auto-summary:fields:SplineMeshSegmentNum -->

> **Summary.** Number or size of spline mesh segment num.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SplineMeshSegmentNum;
```

### SplineMeshes


<!-- auto-summary:fields:SplineMeshes -->

> **Summary.** Collection of spline meshes values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
TArray<USplineMeshComponent*> SplineMeshes;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIARopeBase](MIARopeBase.md) | property | `PullRope` |
| [AMIARopeBase](MIARopeBase.md) | property | `PullRopeClass` |
