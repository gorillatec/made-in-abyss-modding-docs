# UMIAPlayParticleEffectInterface

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · MadeInAbyss** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
class UMIAPlayParticleEffectInterface : public UInterface
class IMIAPlayParticleEffectInterface : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnPreSpawnParticle](#fn-onprespawnparticle) | overridable native event; callable |

<a id="fn-onprespawnparticle"></a>
### OnPreSpawnParticle

Header line 20 · C++ access: `public` · overridable native event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
bool OnPreSpawnParticle(USkeletalMeshComponent* MeshComp, UAnimSequenceBase* Animation, UParticleSystem* PSTemplate, const FVector& LocationOffset, const FRotator& RotationOffset, const FVector& Scale, const FName& SocketName, const FName& IDTag);
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `MeshComp` | Input | `USkeletalMeshComponent*` | — |
| `Animation` | Input | `UAnimSequenceBase*` | — |
| `PSTemplate` | Input | `UParticleSystem*` | — |
| `LocationOffset` | Input | `const FVector&` | — |
| `RotationOffset` | Input | `const FRotator&` | — |
| `Scale` | Input | `const FVector&` | — |
| `SocketName` | Input | `const FName&` | — |
| `IDTag` | Input | `const FName&` | — |
| Return value | Output | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAHoldingItemManagerComponent](MIAHoldingItemManagerComponent.md) | inherits | parent / interface |
