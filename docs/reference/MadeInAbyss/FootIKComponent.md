# UFootIKComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds foot item kind behavior to its owning actor; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.FootIKComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UFootIKComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateHipOffset](#fn-updatehipoffset) | callable |
| [UpdateFootRotation](#fn-updatefootrotation) | callable |
| [UpdateFootOffset](#fn-updatefootoffset) | callable |
| [UpdateCapsuleHalfHeight](#fn-updatecapsulehalfheight) | callable |
| [ResetVariables](#fn-resetvariables) | callable |
| [ResetEnableUpdateIKCount](#fn-resetenableupdateikcount) | callable |
| [GetPlacementNum](#fn-getplacementnum) | pure |
| [GetPlacement](#fn-getplacement) | pure |
| [EnableUpdateIK](#fn-enableupdateik) | callable |
| [DisableUpdateIK](#fn-disableupdateik) | callable |

<a id="fn-updatehipoffset"></a>
### UpdateHipOffset


<!-- auto-summary:methods:UpdateHipOffset -->

> **Summary.** Updates hip offset from current game state.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateHipOffset(const float TargetPos, const float deltaTime);
```

**Target:** a live `UFootIKComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `TargetPos` | Input | `const float` | — |
| `deltaTime` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updatefootrotation"></a>
### UpdateFootRotation


<!-- auto-summary:methods:UpdateFootRotation -->

> **Summary.** Updates foot rotation from current game state.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateFootRotation(const EFootIKPartsType PartsType, const FRotator& TargetRotation, const float deltaTime);
```

**Target:** a live `UFootIKComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PartsType` | Input | `const EFootIKPartsType` | [EFootIKPartsType](EFootIKPartsType.md) |
| `TargetRotation` | Input | `const FRotator&` | — |
| `deltaTime` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updatefootoffset"></a>
### UpdateFootOffset


<!-- auto-summary:methods:UpdateFootOffset -->

> **Summary.** Updates foot offset from current game state.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateFootOffset(const EFootIKPartsType PartsType, const float TargetPos, const float deltaTime);
```

**Target:** a live `UFootIKComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PartsType` | Input | `const EFootIKPartsType` | [EFootIKPartsType](EFootIKPartsType.md) |
| `TargetPos` | Input | `const float` | — |
| `deltaTime` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-updatecapsulehalfheight"></a>
### UpdateCapsuleHalfHeight


<!-- auto-summary:methods:UpdateCapsuleHalfHeight -->

> **Summary.** Updates capsule half height from current game state.

```cpp
UFUNCTION(BlueprintCallable)
void UpdateCapsuleHalfHeight(const float InHipOffset, const bool bReset, const float deltaTime);
```

**Target:** a live `UFootIKComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InHipOffset` | Input | `const float` | — |
| `bReset` | Input | `const bool` | — |
| `deltaTime` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-resetvariables"></a>
### ResetVariables


<!-- auto-summary:methods:ResetVariables -->

> **Summary.** Resets variables to its default state.

```cpp
UFUNCTION(BlueprintCallable)
void ResetVariables(const float deltaTime);
```

**Target:** a live `UFootIKComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-resetenableupdateikcount"></a>
### ResetEnableUpdateIKCount


<!-- auto-summary:methods:ResetEnableUpdateIKCount -->

> **Summary.** Resets enable update item kind count to its default state.

```cpp
UFUNCTION(BlueprintCallable)
void ResetEnableUpdateIKCount();
```

**Target:** a live `UFootIKComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplacementnum"></a>
### GetPlacementNum


<!-- auto-summary:methods:GetPlacementNum -->

> **Summary.** Returns placement num data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
int32 GetPlacementNum() const;
```

**Target:** a live `UFootIKComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `int32` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getplacement"></a>
### GetPlacement


<!-- auto-summary:methods:GetPlacement -->

> **Summary.** Returns placement data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
FFootIKPlacement GetPlacement(const EFootIKPartsType PartsType) const;
```

**Target:** a live `UFootIKComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `PartsType` | Input | `const EFootIKPartsType` | [EFootIKPartsType](EFootIKPartsType.md) |
| Return value | Output | `FFootIKPlacement` | [FFootIKPlacement](FootIKPlacement.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enableupdateik"></a>
### EnableUpdateIK


<!-- auto-summary:methods:EnableUpdateIK -->

> **Summary.** Enables update item kind behavior.

```cpp
UFUNCTION(BlueprintCallable)
void EnableUpdateIK(bool bEnable);
```

**Target:** a live `UFootIKComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bEnable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-disableupdateik"></a>
### DisableUpdateIK


<!-- auto-summary:methods:DisableUpdateIK -->

> **Summary.** Disables update item kind behavior.

```cpp
UFUNCTION(BlueprintCallable)
void DisableUpdateIK(bool bDisable);
```

**Target:** a live `UFootIKComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bDisable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Placements


<!-- auto-summary:fields:Placements -->

> **Summary.** Collection of placements values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FFootIKPlacement> Placements;
```

Connected types: [FFootIKPlacement](FootIKPlacement.md).

### HipOffset


<!-- auto-summary:fields:HipOffset -->

> **Summary.** Spatial value for hip offset.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float HipOffset;
```

### CapsuleHalfHeight


<!-- auto-summary:fields:CapsuleHalfHeight -->

> **Summary.** Spatial limit or size for capsule half height.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CapsuleHalfHeight;
```

### Desc


<!-- auto-summary:fields:Desc -->

> **Summary.** Stored desc value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FFootIKDesc Desc;
```

Connected types: [FFootIKDesc](FootIKDesc.md).

### bEnableSystem


<!-- auto-summary:fields:bEnableSystem -->

> **Summary.** Controls whether system is enabled.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEnableSystem;
```

### EnableUpdateIKCount


<!-- auto-summary:fields:EnableUpdateIKCount -->

> **Summary.** Number of enable update item kind.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 EnableUpdateIKCount;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACharacterBase](MIACharacterBase.md) | property | `FootIKComponent` |
