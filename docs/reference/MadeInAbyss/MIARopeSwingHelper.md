# AMIARopeSwingHelper

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines rope swing helper gameplay or editor data and behavior; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIARopeSwingHelper">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIARopeSwingHelper : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetCapsuleWorldLocation](#fn-setcapsuleworldlocation) | callable |
| [AddCapsuleWorldOffset](#fn-addcapsuleworldoffset) | callable |

<a id="fn-setcapsuleworldlocation"></a>
### SetCapsuleWorldLocation


<!-- auto-summary:methods:SetCapsuleWorldLocation -->

> **Summary.** Sets or updates capsule world location.

```cpp
UFUNCTION(BlueprintCallable)
void SetCapsuleWorldLocation(FVector NewLocation);
```

**Target:** a live `AMIARopeSwingHelper` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `NewLocation` | Input | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-addcapsuleworldoffset"></a>
### AddCapsuleWorldOffset


<!-- auto-summary:methods:AddCapsuleWorldOffset -->

> **Summary.** Adds capsule world offset to the relevant state or collection.

```cpp
UFUNCTION(BlueprintCallable)
void AddCapsuleWorldOffset(FVector Offset);
```

**Target:** a live `AMIARopeSwingHelper` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Offset` | Input | `FVector` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SceneComponent


<!-- auto-summary:fields:SceneComponent -->

> **Summary.** Reference to the scene component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USceneComponent* SceneComponent;
```

### SphereComponent


<!-- auto-summary:fields:SphereComponent -->

> **Summary.** Reference to the sphere component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USphereComponent* SphereComponent;
```

### CapsuleComponent


<!-- auto-summary:fields:CapsuleComponent -->

> **Summary.** Reference to the capsule component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UCapsuleComponent* CapsuleComponent;
```

### ConstraintComponent


<!-- auto-summary:fields:ConstraintComponent -->

> **Summary.** Reference to the constraint component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UPhysicsConstraintComponent* ConstraintComponent;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAPlayerBase](MIAPlayerBase.md) | property | `RopeSwingHelper` |
