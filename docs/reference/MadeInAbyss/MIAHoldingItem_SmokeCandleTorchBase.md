# AMIAHoldingItem_SmokeCandleTorchBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItem_SmokeCandleTorchBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAHoldingItem_SmokeCandleTorchBase : public AMIAHoldingItem_GrenadeWeaponBase, public IMIASequenceInterface
```

## Inheritance and interfaces

- [AMIAHoldingItem_GrenadeWeaponBase](MIAHoldingItem_GrenadeWeaponBase.md)
- [IMIASequenceInterface](MIASequenceInterface.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnPreSelectRingPoint](#fn-onpreselectringpoint) | callable |
| [OnExpired](#fn-onexpired) | callable |
| [BP_StartEffectParticle](#fn-bp_starteffectparticle) | Blueprint implementation event; callable |

<a id="fn-onpreselectringpoint"></a>
### OnPreSelectRingPoint

Header line 30 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnPreSelectRingPoint();
```

**Target:** a live `AMIAHoldingItem_SmokeCandleTorchBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onexpired"></a>
### OnExpired

Header line 33 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnExpired();
```

**Target:** a live `AMIAHoldingItem_SmokeCandleTorchBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_starteffectparticle"></a>
### BP_StartEffectParticle

Header line 36 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_StartEffectParticle(UMIATimedDeviceComponent* timedDevice);
```

**Target:** a live `AMIAHoldingItem_SmokeCandleTorchBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `timedDevice` | Input | `UMIATimedDeviceComponent*` | [UMIATimedDeviceComponent](MIATimedDeviceComponent.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### EffectParticle

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UParticleSystemComponent* EffectParticle;
```

### EffectParticlePoint

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UArrowComponent* EffectParticlePoint;
```

### EffectCollision

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USphereComponent* EffectCollision;
```

### EffectParticleEmitterName

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FName EffectParticleEmitterName;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAHoldingItem_LightBallBase](MIAHoldingItem_LightBallBase.md) | inherits | parent / interface |
| [AMIAHoldingItem_LureItemBase](MIAHoldingItem_LureItemBase.md) | inherits | parent / interface |
| [AMIAHoldingItem_SmokeCandleBase](MIAHoldingItem_SmokeCandleBase.md) | inherits | parent / interface |
| [AMIAHoldingItem_TorchBase](MIAHoldingItem_TorchBase.md) | inherits | parent / interface |
