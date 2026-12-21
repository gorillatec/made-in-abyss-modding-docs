# UMIASpringArmComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds spring arm behavior to its owning actor; extends spring arm component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASpringArmComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIASpringArmComponent : public USpringArmComponent
```

## Inheritance and interfaces

- `USpringArmComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetupSplinePath](#fn-setupsplinepath) | callable |

<a id="fn-setupsplinepath"></a>
### SetupSplinePath


<!-- auto-summary:methods:SetupSplinePath -->

> **Summary.** Sets or updates up spline path.

```cpp
UFUNCTION(BlueprintCallable)
void SetupSplinePath(USplineComponent* Spline);
```

**Target:** a live `UMIASpringArmComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Spline` | Input | `USplineComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bUseSplinePath


<!-- auto-summary:fields:bUseSplinePath -->

> **Summary.** Controls whether spline path is used.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseSplinePath;
```

### bUseCameraDelay


<!-- auto-summary:fields:bUseCameraDelay -->

> **Summary.** Controls whether camera delay is used.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bUseCameraDelay;
```

### SplinePath


<!-- auto-summary:fields:SplinePath -->

> **Summary.** Reference to the spline path object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USplineComponent* SplinePath;
```

### SplinePathBlendWeight


<!-- auto-summary:fields:SplinePathBlendWeight -->

> **Summary.** Numeric value for spline path blend weight.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SplinePathBlendWeight;
```

### IgnoreActors


<!-- auto-summary:fields:IgnoreActors -->

> **Summary.** Collection of ignore actors values.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<AActor*> IgnoreActors;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIATPSCameraBase](MIATPSCameraBase.md) | property | `SpringArmComponent` |
