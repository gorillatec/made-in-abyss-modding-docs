# UMIARopeComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds rope behavior to its owning actor; extends mesh component.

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


<!-- auto-summary:methods:SetTetherPosition -->

> **Summary.** Sets or updates tether position.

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


<!-- auto-summary:methods:SetAttachComponent -->

> **Summary.** Sets or updates attach component.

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


<!-- auto-summary:methods:SetAttachAnchorCharacter -->

> **Summary.** Sets or updates attach anchor character.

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


<!-- auto-summary:methods:SetAttachAnchorActor -->

> **Summary.** Sets or updates attach anchor actor.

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


<!-- auto-summary:methods:SetAttachActor -->

> **Summary.** Sets or updates attach actor.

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


<!-- auto-summary:methods:SetAnchorPosition -->

> **Summary.** Sets or updates anchor position.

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


<!-- auto-summary:methods:GetTetherLocation -->

> **Summary.** Returns tether location data or state.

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


<!-- auto-summary:methods:GetTetherIndex -->

> **Summary.** Returns tether index data or state.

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


<!-- auto-summary:methods:GetStartLocation -->

> **Summary.** Returns start location data or state.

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


<!-- auto-summary:methods:GetAttachedComponent -->

> **Summary.** Returns attached component data or state.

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


<!-- auto-summary:methods:GetAttachedAnchorActor -->

> **Summary.** Returns attached anchor actor data or state.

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


<!-- auto-summary:methods:GetAttachedActor -->

> **Summary.** Returns attached actor data or state.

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


<!-- auto-summary:methods:GetAttachComponentLocation -->

> **Summary.** Returns attach component location data or state.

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


<!-- auto-summary:methods:GetAnchorLocation -->

> **Summary.** Returns anchor location data or state.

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


<!-- auto-summary:fields:ropeLength -->

> **Summary.** Number or size of rope length.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ropeLength;
```

### RopeWidth


<!-- auto-summary:fields:RopeWidth -->

> **Summary.** Spatial limit or size for rope width.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RopeWidth;
```

### NumSegments


<!-- auto-summary:fields:NumSegments -->

> **Summary.** Numeric value for num segments.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 NumSegments;
```

### NumSubsteps


<!-- auto-summary:fields:NumSubsteps -->

> **Summary.** Numeric value for num substeps.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 NumSubsteps;
```

### TileMaterial


<!-- auto-summary:fields:TileMaterial -->

> **Summary.** Numeric value for tile material.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TileMaterial;
```

### SolverIterations


<!-- auto-summary:fields:SolverIterations -->

> **Summary.** Numeric value for solver iterations.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 SolverIterations;
```

### AnchorCapsule


<!-- auto-summary:fields:AnchorCapsule -->

> **Summary.** Reference to the anchor capsule object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UCapsuleComponent* AnchorCapsule;
```
