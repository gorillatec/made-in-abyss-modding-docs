# AMIAFishingFloatBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Provides shared fishing float behavior and data; extends actor.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAFishingFloatBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAFishingFloatBase : public AActor
```

## Inheritance and interfaces

- `AActor` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [StopFloatHook](#fn-stopfloathook) | callable |
| [Enabled](#fn-enabled) | callable |
| [Disabled](#fn-disabled) | callable |
| [CastFloatHook](#fn-castfloathook) | callable |
| [BP_PlayFailed](#fn-bp_playfailed) | Blueprint implementation event; callable |
| [BP_OnEntryWaterSurface](#fn-bp_onentrywatersurface) | Blueprint implementation event; callable |

<a id="fn-stopfloathook"></a>
### StopFloatHook


<!-- auto-summary:methods:StopFloatHook -->

> **Summary.** Stops float hook playback or behavior.

```cpp
UFUNCTION(BlueprintCallable)
void StopFloatHook();
```

**Target:** a live `AMIAFishingFloatBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-enabled"></a>
### Enabled


<!-- auto-summary:methods:Enabled -->

> **Summary.** Enables d behavior.

```cpp
UFUNCTION(BlueprintCallable)
void Enabled(bool bEnable);
```

**Target:** a live `AMIAFishingFloatBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bEnable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-disabled"></a>
### Disabled


<!-- auto-summary:methods:Disabled -->

> **Summary.** Disables d behavior.

```cpp
UFUNCTION(BlueprintCallable)
void Disabled(bool bDisable);
```

**Target:** a live `AMIAFishingFloatBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `bDisable` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-castfloathook"></a>
### CastFloatHook


<!-- auto-summary:methods:CastFloatHook -->

> **Summary.** Performs cast float hook using supplied game state.

```cpp
UFUNCTION(BlueprintCallable)
void CastFloatHook(const FVector& launchVec, float launchVel, float targetHeight);
```

**Target:** a live `AMIAFishingFloatBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `launchVec` | Input | `const FVector&` | — |
| `launchVel` | Input | `float` | — |
| `targetHeight` | Input | `float` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_playfailed"></a>
### BP_PlayFailed


<!-- auto-summary:methods:BP_PlayFailed -->

> **Summary.** Performs Blueprint play failed using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_PlayFailed();
```

**Target:** a live `AMIAFishingFloatBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onentrywatersurface"></a>
### BP_OnEntryWaterSurface


<!-- auto-summary:methods:BP_OnEntryWaterSurface -->

> **Summary.** Performs Blueprint on entry water surface using supplied game state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnEntryWaterSurface(const FVector& EntryPoint, const FRotator& entryRotation);
```

**Target:** a live `AMIAFishingFloatBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `EntryPoint` | Input | `const FVector&` | — |
| `entryRotation` | Input | `const FRotator&` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Root


<!-- auto-summary:fields:Root -->

> **Summary.** Reference to the root object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USceneComponent* Root;
```

### FloatMesh


<!-- auto-summary:fields:FloatMesh -->

> **Summary.** Reference to the float mesh object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USkeletalMeshComponent* FloatMesh;
```

### ProjectileMovement


<!-- auto-summary:fields:ProjectileMovement -->

> **Summary.** Reference to the projectile movement object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UProjectileMovementComponent* ProjectileMovement;
```

### CollisionComp


<!-- auto-summary:fields:CollisionComp -->

> **Summary.** Reference to the collision comp object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
USphereComponent* CollisionComp;
```

### OnEntryWaterSurfaceDelegate


<!-- auto-summary:fields:OnEntryWaterSurfaceDelegate -->

> **Summary.** Callback invoked when entry water surface delegate occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAFishingFloatEntlyWaterSurfaceDelegate OnEntryWaterSurfaceDelegate;
```

Connected types: [FMIAFishingFloatEntlyWaterSurfaceDelegate](MIAFishingFloatEntlyWaterSurfaceDelegateDelegate.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAHoldingItem_FishingRodBase](MIAHoldingItem_FishingRodBase.md) | property | `FloatActor` |
