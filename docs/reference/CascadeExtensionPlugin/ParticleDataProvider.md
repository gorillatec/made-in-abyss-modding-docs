# UParticleDataProvider

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · CascadeExtensionPlugin** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
class CASCADEEXTENSIONPLUGIN_API UParticleDataProvider : public UInterface
class CASCADEEXTENSIONPLUGIN_API IParticleDataProvider : public IInterface
```

## Inheritance and interfaces

- `UInterface` (engine/external)
- `IInterface` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [UpdateParticle](#fn-updateparticle) | overridable native event; pure (UE4 const/output rule) |
| [SpawnParticle](#fn-spawnparticle) | overridable native event; pure (UE4 const/output rule) |

<a id="fn-updateparticle"></a>
### UpdateParticle

Header line 15 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FParticleProperties UpdateParticle(FParticleProperties currentParticleProperties) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `currentParticleProperties` | Input | `FParticleProperties` | [FParticleProperties](ParticleProperties.md) |
| Return value | Output | `FParticleProperties` | [FParticleProperties](ParticleProperties.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-spawnparticle"></a>
### SpawnParticle

Header line 18 · C++ access: `public` · overridable native event; pure (UE4 const/output rule)

```cpp
UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
FParticleProperties SpawnParticle(FParticleProperties currentParticleProperties) const;
```

**Target:** a live instance implementing this interface.

**Implementation:** Blueprint override or native fallback. The fallback compiled in this SDK is a stub, not the shipped game implementation.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `currentParticleProperties` | Input | `FParticleProperties` | [FParticleProperties](ParticleProperties.md) |
| Return value | Output | `FParticleProperties` | [FParticleProperties](ParticleProperties.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.
