# UMIAGimmickInteractionComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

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

Header line 30 · C++ access: `public` · callable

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

Header line 33 · C++ access: `public` · callable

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

Header line 36 · C++ access: `public` · pure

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

Header line 39 · C++ access: `public` · callable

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

Header line 42 · C++ access: `public` · pure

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

Header line 45 · C++ access: `public` · pure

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

Header line 48 · C++ access: `public` · callable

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

Header line 51 · C++ access: `public` · callable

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

Header line 15 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIAGimmickBase*> InteractableGimmicks;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### AdditionalGimmicks

Header line 18 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AMIAGimmickBase*> AdditionalGimmicks;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### CurrentGimmick

Header line 21 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
AMIAGimmickBase* CurrentGimmick;
```

Connected types: [AMIAGimmickBase](MIAGimmickBase.md).

### InteractionCollisionComponent

Header line 24 · C++ `private` · read/write in Blueprint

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
