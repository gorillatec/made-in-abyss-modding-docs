# AMIATargetCameraActor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines target camera actor gameplay or editor data and behavior; extends camera actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIATargetCameraActor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIATargetCameraActor : public ACameraActor
```

## Inheritance and interfaces

- `ACameraActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [GetCineCameraComponent](#fn-getcinecameracomponent) | pure |

<a id="fn-getcinecameracomponent"></a>
### GetCineCameraComponent


<!-- auto-summary:methods:GetCineCameraComponent -->

> **Summary.** Returns cine camera component data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintPure)
UCineCameraComponent* GetCineCameraComponent() const;
```

**Target:** a live `AMIATargetCameraActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `UCineCameraComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### TargetIcon


<!-- auto-summary:fields:TargetIcon -->

> **Summary.** Reference to the target icon object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UBillboardComponent* TargetIcon;
```

### ArmLength


<!-- auto-summary:fields:ArmLength -->

> **Summary.** Number or size of arm length.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ArmLength;
```

### InterpDestinationCamera


<!-- auto-summary:fields:InterpDestinationCamera -->

> **Summary.** Reference to the interp destination camera object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TSoftObjectPtr<AMIATargetCameraActor> InterpDestinationCamera;
```

Connected types: [AMIATargetCameraActor](MIATargetCameraActor.md).

### LocInterpSpeed


<!-- auto-summary:fields:LocInterpSpeed -->

> **Summary.** Rate or multiplier for loc interp speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LocInterpSpeed;
```

### RotInterpSpeed


<!-- auto-summary:fields:RotInterpSpeed -->

> **Summary.** Rate or multiplier for rot interp speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RotInterpSpeed;
```

### FOVInterpSpeed


<!-- auto-summary:fields:FOVInterpSpeed -->

> **Summary.** Rate or multiplier for field of view interp speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float FOVInterpSpeed;
```

### ArmLengthInterpSpeed


<!-- auto-summary:fields:ArmLengthInterpSpeed -->

> **Summary.** Rate or multiplier for arm length interp speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ArmLengthInterpSpeed;
```

### bDrawDebugArmLine


<!-- auto-summary:fields:bDrawDebugArmLine -->

> **Summary.** Boolean flag for draw debug arm line.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDrawDebugArmLine;
```

### bDrawDebugLinkLine


<!-- auto-summary:fields:bDrawDebugLinkLine -->

> **Summary.** Boolean flag for draw debug link line.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bDrawDebugLinkLine;
```
