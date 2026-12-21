# UMIASeekerAbilityInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Defines seeker ability interface gameplay or editor data and behavior; extends interface.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerAbilityInterface">Open this type in the interactive class reference</a>

```cpp
class UMIASeekerAbilityInterface : public UInterface
class IMIASeekerAbilityInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnPostTakeDamage](#fn-onposttakedamage) | overridable native event; callable |
| [OnDied](#fn-ondied) | overridable native event; callable |

<a id="fn-onposttakedamage"></a>
### OnPostTakeDamage


<!-- auto-summary:methods:OnPostTakeDamage -->

> **Summary.** Handles the post take damage event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnPostTakeDamage(float Damage, FVector HitLocation, UPrimitiveComponent* FHitComponent, const UMIADamageTypeBase* DamageType, AActor* DamageCauser, EMIADamageReactType reactType);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Damage` | Input | `float` | — |
| `HitLocation` | Input | `FVector` | — |
| `FHitComponent` | Input | `UPrimitiveComponent*` | — |
| `DamageType` | Input | `const UMIADamageTypeBase*` | [UMIADamageTypeBase](MIADamageTypeBase.md) |
| `DamageCauser` | Input | `AActor*` | — |
| `reactType` | Input | `EMIADamageReactType` | [EMIADamageReactType](EMIADamageReactType.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-ondied"></a>
### OnDied


<!-- auto-summary:methods:OnDied -->

> **Summary.** Handles the died event.

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
void OnDied();
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAGA_SeekerBase](MIAGA_SeekerBase.md) | inherits | parent / interface |
