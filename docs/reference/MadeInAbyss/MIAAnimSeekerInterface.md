# UMIAAnimSeekerInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines anim seeker interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAAnimSeekerInterface">Open this type in the interactive class reference</a>

```cpp
class UMIAAnimSeekerInterface : public UInterface
class IMIAAnimSeekerInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StopNormalIdleWalkRunInterp](#fn-stopnormalidlewalkruninterp) | overridable native event; callable |
| [StopLayeredBlendMontage](#fn-stoplayeredblendmontage) | overridable native event; callable |
| [SetSlidingRoll](#fn-setslidingroll) | overridable native event; callable |
| [SetRopeAirRatio](#fn-setropeairratio) | overridable native event; callable |
| [SetAimVectorAndRotator](#fn-setaimvectorandrotator) | overridable native event; callable |
| [SetAimOffset](#fn-setaimoffset) | overridable native event; callable |
| [GetAimingOffsetYaw](#fn-getaimingoffsetyaw) | overridable native event; pure (UE4 const/output rule) |
| [EnableLayer](#fn-enablelayer) | overridable native event; callable |
| [DisableLayer](#fn-disablelayer) | overridable native event; callable |

<a id="fn-stopnormalidlewalkruninterp"></a>
### StopNormalIdleWalkRunInterp


<!-- auto-summary:methods:StopNormalIdleWalkRunInterp -->

> **Summary.** Stops normal idle walk run interp playback or behavior.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void StopNormalIdleWalkRunInterp();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-stoplayeredblendmontage"></a>
### StopLayeredBlendMontage


<!-- auto-summary:methods:StopLayeredBlendMontage -->

> **Summary.** Stops layered blend montage playback or behavior.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void StopLayeredBlendMontage(EMIASeekerLayeredBlendType BlendType);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BlendType` | Input | `EMIASeekerLayeredBlendType` | [EMIASeekerLayeredBlendType](EMIASeekerLayeredBlendType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setslidingroll"></a>
### SetSlidingRoll


<!-- auto-summary:methods:SetSlidingRoll -->

> **Summary.** Sets or updates sliding roll.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SetSlidingRoll(float Roll);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Roll` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setropeairratio"></a>
### SetRopeAirRatio


<!-- auto-summary:methods:SetRopeAirRatio -->

> **Summary.** Sets or updates rope air ratio.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SetRopeAirRatio(float Ratio);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Ratio` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setaimvectorandrotator"></a>
### SetAimVectorAndRotator


<!-- auto-summary:methods:SetAimVectorAndRotator -->

> **Summary.** Sets or updates aim vector and rotator.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SetAimVectorAndRotator(const FVector& aimVec, const FRotator& aimRot);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `aimVec` | Input | `const FVector&` | — |
| `aimRot` | Input | `const FRotator&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-setaimoffset"></a>
### SetAimOffset


<!-- auto-summary:methods:SetAimOffset -->

> **Summary.** Sets or updates aim offset.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void SetAimOffset(UBlendSpace* BlendSpace);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BlendSpace` | Input | `UBlendSpace*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getaimingoffsetyaw"></a>
### GetAimingOffsetYaw


<!-- auto-summary:methods:GetAimingOffsetYaw -->

> **Summary.** Returns aiming offset yaw data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
float GetAimingOffsetYaw(const FGameplayTag& ItemTag) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `ItemTag` | Input | `const FGameplayTag&` | — |
| Return value | Output | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enablelayer"></a>
### EnableLayer


<!-- auto-summary:methods:EnableLayer -->

> **Summary.** Enables layer behavior.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void EnableLayer(EMIASeekerLayeredBlendType BlendType, bool bEnable);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BlendType` | Input | `EMIASeekerLayeredBlendType` | [EMIASeekerLayeredBlendType](EMIASeekerLayeredBlendType.md) |
| `bEnable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-disablelayer"></a>
### DisableLayer


<!-- auto-summary:methods:DisableLayer -->

> **Summary.** Disables layer behavior.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void DisableLayer(EMIASeekerLayeredBlendType BlendType, bool bDisable);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `BlendType` | Input | `EMIASeekerLayeredBlendType` | [EMIASeekerLayeredBlendType](EMIASeekerLayeredBlendType.md) |
| `bDisable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAAnimSeekerBase](MIAAnimSeekerBase.md) | inherits | parent / interface |
