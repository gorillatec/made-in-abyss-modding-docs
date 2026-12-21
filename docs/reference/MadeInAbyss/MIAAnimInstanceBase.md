# UMIAAnimInstanceBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared anim instance behavior and data; extends anim instance.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAnimInstanceBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAAnimInstanceBase : public UAnimInstance
```

## Inheritance and interfaces

- `UAnimInstance` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [SetCurrentLookAtAlphaForNeck](#fn-setcurrentlookatalphaforneck) | callable |

<a id="fn-setcurrentlookatalphaforneck"></a>
### SetCurrentLookAtAlphaForNeck


<!-- auto-summary:methods:SetCurrentLookAtAlphaForNeck -->

> **Summary.** Sets or updates current look at alpha for neck.

```cpp
UFUNCTION(BlueprintCallable)
void SetCurrentLookAtAlphaForNeck(const float InAlpha);
```

**Target:** a live `UMIAAnimInstanceBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `InAlpha` | Input | `const float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### bUseLookAt


<!-- auto-summary:fields:bUseLookAt -->

> **Summary.** Controls whether look at is used.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool bUseLookAt;
```

### LookAtTargetActor


<!-- auto-summary:fields:LookAtTargetActor -->

> **Summary.** Reference to the look at target actor object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
AActor* LookAtTargetActor;
```

### LookAtEyeMod


<!-- auto-summary:fields:LookAtEyeMod -->

> **Summary.** Numeric value for look at eye mod.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LookAtEyeMod;
```

### LookAtAlpha


<!-- auto-summary:fields:LookAtAlpha -->

> **Summary.** Numeric value for look at alpha.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
float LookAtAlpha;
```

### LookAtAlphaForNeck


<!-- auto-summary:fields:LookAtAlphaForNeck -->

> **Summary.** Numeric value for look at alpha for neck.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
float LookAtAlphaForNeck;
```

### LookAtLocation


<!-- auto-summary:fields:LookAtLocation -->

> **Summary.** Spatial value for look at location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector LookAtLocation;
```

### LookAtClampOutside


<!-- auto-summary:fields:LookAtClampOutside -->

> **Summary.** Numeric value for look at clamp outside.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LookAtClampOutside;
```

### LookAtClampInside


<!-- auto-summary:fields:LookAtClampInside -->

> **Summary.** Numeric value for look at clamp inside.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LookAtClampInside;
```

### CurrentLookAtAlpha


<!-- auto-summary:fields:CurrentLookAtAlpha -->

> **Summary.** Numeric value for current look at alpha.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
float CurrentLookAtAlpha;
```

### CurrentLookAtAlphaForNeck


<!-- auto-summary:fields:CurrentLookAtAlphaForNeck -->

> **Summary.** Numeric value for current look at alpha for neck.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
float CurrentLookAtAlphaForNeck;
```

### CurrentLookAtLocation


<!-- auto-summary:fields:CurrentLookAtLocation -->

> **Summary.** Spatial value for current look at location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector CurrentLookAtLocation;
```

### CurrentLookAtLocationForEyeL


<!-- auto-summary:fields:CurrentLookAtLocationForEyeL -->

> **Summary.** Vector value for current look at location for eye l.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector CurrentLookAtLocationForEyeL;
```

### CurrentLookAtLocationForEyeR


<!-- auto-summary:fields:CurrentLookAtLocationForEyeR -->

> **Summary.** Vector value for current look at location for eye r.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector CurrentLookAtLocationForEyeR;
```

### CurrentLookAtClampForEyeL


<!-- auto-summary:fields:CurrentLookAtClampForEyeL -->

> **Summary.** Numeric value for current look at clamp for eye l.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CurrentLookAtClampForEyeL;
```

### CurrentLookAtClampForEyeR


<!-- auto-summary:fields:CurrentLookAtClampForEyeR -->

> **Summary.** Numeric value for current look at clamp for eye r.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float CurrentLookAtClampForEyeR;
```

### LookAtDistance


<!-- auto-summary:fields:LookAtDistance -->

> **Summary.** Spatial limit or size for look at distance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LookAtDistance;
```

### LookAtSocketName


<!-- auto-summary:fields:LookAtSocketName -->

> **Summary.** Stored look at socket name value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName LookAtSocketName;
```

### bEnableLookAtTargetLocation


<!-- auto-summary:fields:bEnableLookAtTargetLocation -->

> **Summary.** Controls whether look at target location is enabled.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bEnableLookAtTargetLocation;
```

### LookAtTargetLocation


<!-- auto-summary:fields:LookAtTargetLocation -->

> **Summary.** Spatial value for look at target location.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector LookAtTargetLocation;
```

### LookAtInterpSpeed


<!-- auto-summary:fields:LookAtInterpSpeed -->

> **Summary.** Rate or multiplier for look at interp speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LookAtInterpSpeed;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIACharacterBase](MIACharacterBase.md) | property | `RefAnimInstance` |
| [UMIAAnimAIBase](MIAAnimAIBase.md) | inherits | parent / interface |
| [UMIAAnimBowBase](MIAAnimBowBase.md) | inherits | parent / interface |
| [UMIAAnimHumanBase](MIAAnimHumanBase.md) | inherits | parent / interface |
