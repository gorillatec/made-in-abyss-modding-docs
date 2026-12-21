# AMIAHoldingItem_GasBallBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItem_GasBallBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAHoldingItem_GasBallBase : public AMIAHoldingItem_WithReuseTimeBase
```

## Inheritance and interfaces

- [AMIAHoldingItem_WithReuseTimeBase](MIAHoldingItem_WithReuseTimeBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [ReattachParticle](#fn-reattachparticle) | callable |
| [OnParticleFinished](#fn-onparticlefinished) | callable |
| [OnChangedVisibilityParts](#fn-onchangedvisibilityparts) | callable |
| [BP_OnUsed](#fn-bp_onused) | Blueprint implementation event; callable |
| [BP_OnExpired](#fn-bp_onexpired) | Blueprint implementation event; callable |

<a id="fn-reattachparticle"></a>
### ReattachParticle

Header line 29 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void ReattachParticle();
```

**Target:** a live `AMIAHoldingItem_GasBallBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onparticlefinished"></a>
### OnParticleFinished

Header line 32 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnParticleFinished(UParticleSystemComponent* particle);
```

**Target:** a live `AMIAHoldingItem_GasBallBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `particle` | Input | `UParticleSystemComponent*` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onchangedvisibilityparts"></a>
### OnChangedVisibilityParts

Header line 35 · C++ access: `private` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnChangedVisibilityParts(EMIAPartsMeshVisibilityPartsType Type, bool onoff);
```

**Target:** a live `AMIAHoldingItem_GasBallBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `Type` | Input | `EMIAPartsMeshVisibilityPartsType` | [EMIAPartsMeshVisibilityPartsType](EMIAPartsMeshVisibilityPartsType.md) |
| `onoff` | Input | `bool` | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onused"></a>
### BP_OnUsed

Header line 39 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnUsed();
```

**Target:** a live `AMIAHoldingItem_GasBallBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onexpired"></a>
### BP_OnExpired

Header line 42 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnExpired();
```

**Target:** a live `AMIAHoldingItem_GasBallBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### ParticleTemplate

Header line 15 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UParticleSystem* ParticleTemplate;
```

### RefAudioComp

Header line 18 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
UAudioComponent* RefAudioComp;
```

### SpawnedParticle

Header line 22 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UParticleSystemComponent* SpawnedParticle;
```
