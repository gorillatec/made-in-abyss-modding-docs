# UMIARopeComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIARopeComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIARopeComponent : public UMeshComponent
```

## Inheritance and interfaces

- `UMeshComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetTetherPosition](#fn-settetherposition) | callable |
| [SetAttachComponent](#fn-setattachcomponent) | callable |
| [SetAttachAnchorCharacter](#fn-setattachanchorcharacter) | callable |
| [SetAttachAnchorActor](#fn-setattachanchoractor) | callable |
| [SetAttachActor](#fn-setattachactor) | callable |
| [SetAnchorPosition](#fn-setanchorposition) | callable |
| [GetTetherLocation](#fn-gettetherlocation) | pure |
| [GetTetherIndex](#fn-gettetherindex) | pure |
| [GetStartLocation](#fn-getstartlocation) | pure |
| [GetAttachedComponent](#fn-getattachedcomponent) | pure |
| [GetAttachedAnchorActor](#fn-getattachedanchoractor) | pure |
| [GetAttachedActor](#fn-getattachedactor) | pure |
| [GetAttachComponentLocation](#fn-getattachcomponentlocation) | pure |
| [GetAnchorLocation](#fn-getanchorlocation) | pure |

<a id="fn-settetherposition"></a>
### SetTetherPosition

Header line 40 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetTetherPosition(float belayTetherLength, float leftHandTetherLength);
```

**Target:** a live `UMIARopeComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `belayTetherLength` | Input | `float` | — |
| `leftHandTetherLength` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setattachcomponent"></a>
### SetAttachComponent

Header line 43 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetAttachComponent(USceneComponent* comp, FName belaySocketName, FName leftHandSocketName);
```

**Target:** a live `UMIARopeComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `comp` | Input | `USceneComponent*` | — |
| `belaySocketName` | Input | `FName` | — |
| `leftHandSocketName` | Input | `FName` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setattachanchorcharacter"></a>
### SetAttachAnchorCharacter

Header line 46 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetAttachAnchorCharacter(ACharacter* chara);
```

**Target:** a live `UMIARopeComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `chara` | Input | `ACharacter*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setattachanchoractor"></a>
### SetAttachAnchorActor

Header line 49 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetAttachAnchorActor(AActor* Actor);
```

**Target:** a live `UMIARopeComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setattachactor"></a>
### SetAttachActor

Header line 52 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetAttachActor(AActor* Actor, FName ComponentProperty, FName belaySocketName, FName leftHandSocketName);
```

**Target:** a live `UMIARopeComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Actor` | Input | `AActor*` | — |
| `ComponentProperty` | Input | `FName` | — |
| `belaySocketName` | Input | `FName` | — |
| `leftHandSocketName` | Input | `FName` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setanchorposition"></a>
### SetAnchorPosition

Header line 55 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void SetAnchorPosition(float toAnchorLength);
```

**Target:** a live `UMIARopeComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `toAnchorLength` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettetherlocation"></a>
### GetTetherLocation

Header line 58 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector GetTetherLocation(const EMIARopeAttachType Type) const;
```

**Target:** a live `UMIARopeComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Type` | Input | `const EMIARopeAttachType` | [EMIARopeAttachType](EMIARopeAttachType.md) |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-gettetherindex"></a>
### GetTetherIndex

Header line 61 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetTetherIndex(const EMIARopeAttachType Type) const;
```

**Target:** a live `UMIARopeComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Type` | Input | `const EMIARopeAttachType` | [EMIARopeAttachType](EMIARopeAttachType.md) |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getstartlocation"></a>
### GetStartLocation

Header line 64 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector GetStartLocation() const;
```

**Target:** a live `UMIARopeComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getattachedcomponent"></a>
### GetAttachedComponent

Header line 67 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
USceneComponent* GetAttachedComponent() const;
```

**Target:** a live `UMIARopeComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `USceneComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getattachedanchoractor"></a>
### GetAttachedAnchorActor

Header line 70 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
AActor* GetAttachedAnchorActor() const;
```

**Target:** a live `UMIARopeComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getattachedactor"></a>
### GetAttachedActor

Header line 73 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
AActor* GetAttachedActor() const;
```

**Target:** a live `UMIARopeComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `AActor*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getattachcomponentlocation"></a>
### GetAttachComponentLocation

Header line 76 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector GetAttachComponentLocation(const EMIARopeAttachType Type) const;
```

**Target:** a live `UMIARopeComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Type` | Input | `const EMIARopeAttachType` | [EMIARopeAttachType](EMIARopeAttachType.md) |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getanchorlocation"></a>
### GetAnchorLocation

Header line 79 · C++ access: `public` · pure

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FVector GetAnchorLocation() const;
```

**Target:** a live `UMIARopeComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ropeLength

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ropeLength;
```

### RopeWidth

Header line 20 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RopeWidth;
```

### NumSegments

Header line 23 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 NumSegments;
```

### NumSubsteps

Header line 26 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 NumSubsteps;
```

### TileMaterial

Header line 29 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TileMaterial;
```

### SolverIterations

Header line 32 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SolverIterations;
```

### AnchorCapsule

Header line 35 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UCapsuleComponent* AnchorCapsule;
```
