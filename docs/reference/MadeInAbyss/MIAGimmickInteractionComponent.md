# UMIAGimmickInteractionComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds gimmick interaction behavior to its owning actor; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGimmickInteractionComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGimmickInteractionComponent : public UActorComponent, public IButtonPartsInterface
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)
- [IButtonPartsInterface](ButtonPartsInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StopInteraction](#fn-stopinteraction) | callable |
| [SetInteractionCollision](#fn-setinteractioncollision) | callable |
| [IsBusy](#fn-isbusy) | pure |
| [Interact](#fn-interact) | callable |
| [GetInteractionCollision](#fn-getinteractioncollision) | pure |
| [GetCurrentGimmick](#fn-getcurrentgimmick) | pure |
| [CancelHold](#fn-cancelhold) | callable |
| [AddGimmick](#fn-addgimmick) | callable |

<a id="fn-stopinteraction"></a>
### StopInteraction


<!-- auto-summary:methods:StopInteraction -->

> **Summary.** Runs the event only for a valid busy object.

```cpp
UFUNCTION(BlueprintCallable)
void StopInteraction(bool& bBusy);
```

**Target:** a live `UMIAGimmickInteractionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bBusy` | Output reference | `bool&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setinteractioncollision"></a>
### SetInteractionCollision


<!-- auto-summary:methods:SetInteractionCollision -->

> **Summary.** Sets interaction collision.

```cpp
UFUNCTION(BlueprintCallable)
void SetInteractionCollision(UActorComponent* InteractionCollision);
```

**Target:** a live `UMIAGimmickInteractionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InteractionCollision` | Input | `UActorComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isbusy"></a>
### IsBusy


<!-- auto-summary:methods:IsBusy -->

> **Summary.** A stale or missing current object never counts as busy.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
bool IsBusy() const;
```

**Target:** a live `UMIAGimmickInteractionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-interact"></a>
### Interact


<!-- auto-summary:methods:Interact -->

> **Summary.** Finds an eligible nearby gimmick, dispatches its interaction, and reports whether it is busy.

```cpp
UFUNCTION(BlueprintCallable)
void Interact(bool& bBusy, EGimmickInput gimmickInput);
```

**Target:** a live `UMIAGimmickInteractionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bBusy` | Output reference | `bool&` | — |
| `gimmickInput` | Input | `EGimmickInput` | [EGimmickInput](EGimmickInput.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getinteractioncollision"></a>
### GetInteractionCollision


<!-- auto-summary:methods:GetInteractionCollision -->

> **Summary.** Returns interaction collision component.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UActorComponent* GetInteractionCollision();
```

**Target:** a live `UMIAGimmickInteractionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UActorComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getcurrentgimmick"></a>
### GetCurrentGimmick


<!-- auto-summary:methods:GetCurrentGimmick -->

> **Summary.** Returns current gimmick data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
AMIAGimmickBase* GetCurrentGimmick();
```

**Target:** a live `UMIAGimmickInteractionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `AMIAGimmickBase*` | [AMIAGimmickBase](MIAGimmickBase.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-cancelhold"></a>
### CancelHold


<!-- auto-summary:methods:CancelHold -->

> **Summary.** Runs the event only for a valid busy object.

```cpp
UFUNCTION(BlueprintCallable)
void CancelHold(bool& bBusy, EGimmickInput gimmickInput);
```

**Target:** a live `UMIAGimmickInteractionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bBusy` | Output reference | `bool&` | — |
| `gimmickInput` | Input | `EGimmickInput` | [EGimmickInput](EGimmickInput.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addgimmick"></a>
### AddGimmick


<!-- auto-summary:methods:AddGimmick -->

> **Summary.** Adds gimmick to the relevant state or collection.

```cpp
UFUNCTION(BlueprintCallable)
void AddGimmick(AMIAGimmickBase* Gimmick, bool bImmediate);
```

**Target:** a live `UMIAGimmickInteractionComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Gimmick` | Input | `AMIAGimmickBase*` | [AMIAGimmickBase](MIAGimmickBase.md) |
| `bImmediate` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### InteractableGimmicks


<!-- auto-summary:fields:InteractableGimmicks -->

> **Summary.** Collection of interactable gimmicks values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIAGimmickBase*> InteractableGimmicks;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### AdditionalGimmicks


<!-- auto-summary:fields:AdditionalGimmicks -->

> **Summary.** Collection of additional gimmicks values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIAGimmickBase*> AdditionalGimmicks;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### CurrentGimmick


<!-- auto-summary:fields:CurrentGimmick -->

> **Summary.** Reference to the current gimmick object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAGimmickBase* CurrentGimmick;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### InteractionCollisionComponent


<!-- auto-summary:fields:InteractionCollisionComponent -->

> **Summary.** Reference to the interaction collision component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UActorComponent* InteractionCollisionComponent;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `GimmickInteraction` |
| [UMIAPlayerInterface](MIAPlayerInterface.md) | returns | [GetGimmickInteractionComponent](MIAPlayerInterface.md#fn-getgimmickinteractioncomponent) |
