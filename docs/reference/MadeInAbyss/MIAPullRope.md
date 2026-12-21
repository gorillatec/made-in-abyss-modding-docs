# AMIAPullRope

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 42 · C++ access: `public` · callable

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

Header line 45 · C++ access: `public` · callable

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

Header line 48 · C++ access: `public` · callable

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

Header line 51 · C++ access: `public` · callable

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

Header line 54 · C++ access: `public` · pure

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

Header line 57 · C++ access: `public` · callable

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

Header line 60 · C++ access: `public` · callable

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

Header line 63 · C++ access: `public` · callable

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

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USceneComponent* SceneComp;
```

### FormMesh

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USkeletalMeshComponent* FormMesh;
```

### SplinePath

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USplineComponent* SplinePath;
```

### Mesh

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UStaticMesh* Mesh;
```

### SplineMeshMaterial

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMaterialInterface* SplineMeshMaterial;
```

### SplineMeshSegmentNum

Header line 34 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SplineMeshSegmentNum;
```

### SplineMeshes

Header line 37 · C++ `public` · read/write in Blueprint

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
