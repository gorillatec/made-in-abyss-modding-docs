# UMIAGA_Player_ClimbWall_Dyno

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines named options for ga player climb wall dyno.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_ClimbWall_Dyno">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_ClimbWall_Dyno : public UMIAGA_PlayerBase
```

## Inheritance and interfaces

- [UMIAGA_PlayerBase](MIAGA_PlayerBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnTick](#fn-ontick) | callable |
| [OnPlayMontageCompleted](#fn-onplaymontagecompleted) | callable |

<a id="fn-ontick"></a>
### OnTick


<!-- auto-summary:methods:OnTick -->

> **Summary.** Handles the tick event.

```cpp
UFUNCTION(BlueprintCallable)
void OnTick(float deltaTime);
```

**Target:** a live `UMIAGA_Player_ClimbWall_Dyno` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `deltaTime` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onplaymontagecompleted"></a>
### OnPlayMontageCompleted


<!-- auto-summary:methods:OnPlayMontageCompleted -->

> **Summary.** Handles the play montage completed event.

```cpp
UFUNCTION(BlueprintCallable)
void OnPlayMontageCompleted();
```

**Target:** a live `UMIAGA_Player_ClimbWall_Dyno` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### DynoUpMontage


<!-- auto-summary:fields:DynoUpMontage -->

> **Summary.** Reference to the dyno up montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* DynoUpMontage;
```

### DynoDownMontage


<!-- auto-summary:fields:DynoDownMontage -->

> **Summary.** Reference to the dyno down montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* DynoDownMontage;
```

### DynoLeftMontage


<!-- auto-summary:fields:DynoLeftMontage -->

> **Summary.** Reference to the dyno left montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* DynoLeftMontage;
```

### DynoRightMontage


<!-- auto-summary:fields:DynoRightMontage -->

> **Summary.** Reference to the dyno right montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* DynoRightMontage;
```

### RootMotionVelocityScale_Up


<!-- auto-summary:fields:RootMotionVelocityScale_Up -->

> **Summary.** Numeric value for root motion velocity scale up.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RootMotionVelocityScale_Up;
```

### RootMotionVelocityScale_Down


<!-- auto-summary:fields:RootMotionVelocityScale_Down -->

> **Summary.** Numeric value for root motion velocity scale down.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RootMotionVelocityScale_Down;
```

### RootMotionVelocityScale_LR


<!-- auto-summary:fields:RootMotionVelocityScale_LR -->

> **Summary.** Numeric value for root motion velocity scale lr.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float RootMotionVelocityScale_LR;
```

### RefClimbWallComponent


<!-- auto-summary:fields:RefClimbWallComponent -->

> **Summary.** Reference to the ref climb wall component object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UMIAClimbWallComponent* RefClimbWallComponent;
```

Connected types: [UMIAClimbWallComponent](MIAClimbWallComponent.md).

### PlayMontage


<!-- auto-summary:fields:PlayMontage -->

> **Summary.** Reference to the play montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* PlayMontage;
```

### InputDirType


<!-- auto-summary:fields:InputDirType -->

> **Summary.** Category or mode used for input dir type.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
EMIAInputDirectionType InputDirType;
```

Connected types: [EMIAInputDirectionType](EMIAInputDirectionType.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_Player_ClimbWall_SuperDyno](MIAGA_Player_ClimbWall_SuperDyno.md) | inherits | parent / interface |
