# UMIARangedAttackInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines ranged attack interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIARangedAttackInterface">Open this type in the interactive class reference</a>

```cpp
class UMIARangedAttackInterface : public UInterface
class IMIARangedAttackInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnFire](#fn-onfire) | overridable native event; callable |
| [IsOverrideGetLaunchLocation](#fn-isoverridegetlaunchlocation) | overridable native event; pure (UE4 const/output rule) |
| [GetLaunchLocation](#fn-getlaunchlocation) | overridable native event; callable |

<a id="fn-onfire"></a>
### OnFire


<!-- auto-summary:methods:OnFire -->

> **Summary.** Handles the fire event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnFire(TSubclassOf<AActor> LaunchActorClass, const FTransform& Transform);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `LaunchActorClass` | Input | `TSubclassOf<AActor>` | — |
| `Transform` | Input | `const FTransform&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-isoverridegetlaunchlocation"></a>
### IsOverrideGetLaunchLocation


<!-- auto-summary:methods:IsOverrideGetLaunchLocation -->

> **Summary.** Reports whether override get launch location is true.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool IsOverrideGetLaunchLocation() const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-getlaunchlocation"></a>
### GetLaunchLocation


<!-- auto-summary:methods:GetLaunchLocation -->

> **Summary.** Returns launch location data or state.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FTransform GetLaunchLocation(FName LaunchSocketName);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `LaunchSocketName` | Input | `FName` | — |
| Return value | Output | `FTransform` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIAAICharacterBase](MIAAICharacterBase.md) | inherits | parent / interface |
| [AMIAHoldingItem_RangedWeaponBase](MIAHoldingItem_RangedWeaponBase.md) | inherits | parent / interface |
| [AMIAPlayerBase](MIAPlayerBase.md) | inherits | parent / interface |
| [UMIAGA_Player_AimBase](MIAGA_Player_AimBase.md) | inherits | parent / interface |
| [UMIAGA_Player_ThrowingItemBase](MIAGA_Player_ThrowingItemBase.md) | inherits | parent / interface |
