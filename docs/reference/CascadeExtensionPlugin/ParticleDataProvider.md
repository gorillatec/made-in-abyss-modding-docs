# UParticleDataProvider

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Interface · CascadeExtensionPlugin** · Source header

<!-- auto-summary:class -->

> **Summary.** Interface for constructing and updating particle property values.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FCascadeExtensionPlugin.ParticleDataProvider">Open this type in the interactive class reference</a>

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


<!-- auto-summary:methods:UpdateParticle -->

> **Summary.** Adjusts property values for an existing particle.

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


<!-- auto-summary:methods:SpawnParticle -->

> **Summary.** Supplies initial values for a new particle.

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
