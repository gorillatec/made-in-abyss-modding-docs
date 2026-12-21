# UUCelCharaComponent

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Adds u cel chara behavior to its owning actor; extends actor component.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.UCelCharaComponent">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UUCelCharaComponent : public UActorComponent
```

## Inheritance and interfaces

- `UActorComponent` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [FadeReset](#fn-fadereset) | callable |

<a id="fn-fadereset"></a>
### FadeReset


<!-- auto-summary:methods:FadeReset -->

> **Summary.** Performs fade reset using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void FadeReset();
```

**Target:** a live `UUCelCharaComponent` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Color


<!-- auto-summary:fields:Color -->

> **Summary.** Stored color value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
FLinearColor Color;
```

### Alpha


<!-- auto-summary:fields:Alpha -->

> **Summary.** Numeric value for alpha.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
float Alpha;
```

### UseCharaLight


<!-- auto-summary:fields:UseCharaLight -->

> **Summary.** Boolean value for use chara light.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool UseCharaLight;
```

### UseCharaLightDir


<!-- auto-summary:fields:UseCharaLightDir -->

> **Summary.** Boolean value for use chara light dir.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool UseCharaLightDir;
```

### UseCharaLightColor


<!-- auto-summary:fields:UseCharaLightColor -->

> **Summary.** Boolean value for use chara light color.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool UseCharaLightColor;
```

### CharaLightDir


<!-- auto-summary:fields:CharaLightDir -->

> **Summary.** Vector value for chara light dir.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
FVector CharaLightDir;
```

### CharaLightColor


<!-- auto-summary:fields:CharaLightColor -->

> **Summary.** Stored chara light color value.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
FLinearColor CharaLightColor;
```

### UseCameraFade


<!-- auto-summary:fields:UseCameraFade -->

> **Summary.** Boolean value for use camera fade.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool UseCameraFade;
```

### CameraFadeLength


<!-- auto-summary:fields:CameraFadeLength -->

> **Summary.** Number or size of camera fade length.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
float CameraFadeLength;
```

### UseLineTraceShadow


<!-- auto-summary:fields:UseLineTraceShadow -->

> **Summary.** Boolean value for use line trace shadow.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool UseLineTraceShadow;
```

### UseEnvLight


<!-- auto-summary:fields:UseEnvLight -->

> **Summary.** Boolean value for use env light.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool UseEnvLight;
```

### UseShadowFade


<!-- auto-summary:fields:UseShadowFade -->

> **Summary.** Boolean value for use shadow fade.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool UseShadowFade;
```

### UseParentParam


<!-- auto-summary:fields:UseParentParam -->

> **Summary.** Boolean value for use parent param.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool UseParentParam;
```

### DisableLightHeightScale


<!-- auto-summary:fields:DisableLightHeightScale -->

> **Summary.** Rate or multiplier for disable light height scale.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool DisableLightHeightScale;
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

### UseSendTreeAlpha


<!-- auto-summary:fields:UseSendTreeAlpha -->

> **Summary.** Boolean value for use send tree alpha.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool UseSendTreeAlpha;
```

### UseMultiShadow


<!-- auto-summary:fields:UseMultiShadow -->

> **Summary.** Boolean value for use multi shadow.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
bool UseMultiShadow;
```

### MultiShadowNum


<!-- auto-summary:fields:MultiShadowNum -->

> **Summary.** Number or size of multi shadow num.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
int32 MultiShadowNum;
```

### MultiShadowPow


<!-- auto-summary:fields:MultiShadowPow -->

> **Summary.** Numeric value for multi shadow pow.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
float MultiShadowPow;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAHoldingItemBase](MIAHoldingItemBase.md) | property | `UCelCharaComponent` |
| [AMIAPhantomActor](MIAPhantomActor.md) | property | `UCelCharaComponent` |
| [UMIAAbilityTask_UCelFade](MIAAbilityTask_UCelFade.md) | property | `RefUCel` |
