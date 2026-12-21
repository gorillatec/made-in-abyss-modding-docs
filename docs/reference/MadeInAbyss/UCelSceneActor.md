# AUCelSceneActor

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines u cel scene actor gameplay or editor data and behavior; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.UCelSceneActor">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AUCelSceneActor : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [ResetFade](#fn-resetfade) | callable |
| [ExecTick](#fn-exectick) | callable |

<a id="fn-resetfade"></a>
### ResetFade


<!-- auto-summary:methods:ResetFade -->

> **Summary.** Resets fade to its default state.

```cpp
UFUNCTION(BlueprintCallable)
void ResetFade();
```

**Target:** a live `AUCelSceneActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-exectick"></a>
### ExecTick


<!-- auto-summary:methods:ExecTick -->

> **Summary.** Performs exec tick using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void ExecTick();
```

**Target:** a live `AUCelSceneActor` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ShadowColor


<!-- auto-summary:fields:ShadowColor -->

> **Summary.** Stored shadow color value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
FLinearColor ShadowColor;
```

### GlobalLightScale


<!-- auto-summary:fields:GlobalLightScale -->

> **Summary.** Rate or multiplier for global light scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
float GlobalLightScale;
```

### SceneLightScale


<!-- auto-summary:fields:SceneLightScale -->

> **Summary.** Rate or multiplier for scene light scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
FLinearColor SceneLightScale;
```

### UseUserLight


<!-- auto-summary:fields:UseUserLight -->

> **Summary.** Boolean value for use user light.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool UseUserLight;
```

### UserLightDir


<!-- auto-summary:fields:UserLightDir -->

> **Summary.** Rotation value for user light dir.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
FRotator UserLightDir;
```

### UserLightColor


<!-- auto-summary:fields:UserLightColor -->

> **Summary.** Stored user light color value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
FLinearColor UserLightColor;
```

### ShadowFadeSpeed


<!-- auto-summary:fields:ShadowFadeSpeed -->

> **Summary.** Rate or multiplier for shadow fade speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
float ShadowFadeSpeed;
```

### UseCameraFade


<!-- auto-summary:fields:UseCameraFade -->

> **Summary.** Boolean value for use camera fade.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool UseCameraFade;
```

### CameraFadeSpeed


<!-- auto-summary:fields:CameraFadeSpeed -->

> **Summary.** Rate or multiplier for camera fade speed.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
float CameraFadeSpeed;
```

### CalcShadowRayLength


<!-- auto-summary:fields:CalcShadowRayLength -->

> **Summary.** Number or size of calc shadow ray length.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
float CalcShadowRayLength;
```

### DisableLightHeightScale


<!-- auto-summary:fields:DisableLightHeightScale -->

> **Summary.** Rate or multiplier for disable light height scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool DisableLightHeightScale;
```

### UCelVisibilityCnl


<!-- auto-summary:fields:UCelVisibilityCnl -->

> **Summary.** Numeric value for u cel visibility cnl.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 UCelVisibilityCnl;
```

### UCelSceneLightCnl


<!-- auto-summary:fields:UCelSceneLightCnl -->

> **Summary.** Numeric value for u cel scene light cnl.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
int32 UCelSceneLightCnl;
```

### UseAnimCurve


<!-- auto-summary:fields:UseAnimCurve -->

> **Summary.** Boolean value for use anim curve.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool UseAnimCurve;
```

### UseSphereNormal


<!-- auto-summary:fields:UseSphereNormal -->

> **Summary.** Boolean value for use sphere normal.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool UseSphereNormal;
```

### DrawDebugLineTrace


<!-- auto-summary:fields:DrawDebugLineTrace -->

> **Summary.** Boolean value for draw debug line trace.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool DrawDebugLineTrace;
```

### DrawEnvLight


<!-- auto-summary:fields:DrawEnvLight -->

> **Summary.** Boolean value for draw env light.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool DrawEnvLight;
```

### ShowDebugShadowRay


<!-- auto-summary:fields:ShowDebugShadowRay -->

> **Summary.** Boolean value for show debug shadow ray.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool ShowDebugShadowRay;
```

### DebugDrawAnimCurve


<!-- auto-summary:fields:DebugDrawAnimCurve -->

> **Summary.** Boolean value for debug draw anim curve.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool DebugDrawAnimCurve;
```

### DebugDrawSphNorm


<!-- auto-summary:fields:DebugDrawSphNorm -->

> **Summary.** Boolean value for debug draw sph norm.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool DebugDrawSphNorm;
```
