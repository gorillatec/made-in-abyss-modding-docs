# AMIAHoldingItem_HeadLightBase

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAHoldingItem_HeadLightBase">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API AMIAHoldingItem_HeadLightBase : public AMIAHoldingItem_DeviceBase
```

## Inheritance and interfaces

- [AMIAHoldingItem_DeviceBase](MIAHoldingItem_DeviceBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [OnStateClimbing_Start](#fn-onstateclimbing_start) | callable |
| [OnStateClimbing_End](#fn-onstateclimbing_end) | callable |
| [BP_OnStateClimbing_Start](#fn-bp_onstateclimbing_start) | Blueprint implementation event; callable |
| [BP_OnStateClimbing_End](#fn-bp_onstateclimbing_end) | Blueprint implementation event; callable |

<a id="fn-onstateclimbing_start"></a>
### OnStateClimbing_Start

Header line 36 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnStateClimbing_Start();
```

**Target:** a live `AMIAHoldingItem_HeadLightBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-onstateclimbing_end"></a>
### OnStateClimbing_End

Header line 39 · C++ access: `public` · callable

```cpp
UFUNCTION(BlueprintCallable)
void OnStateClimbing_End();
```

**Target:** a live `AMIAHoldingItem_HeadLightBase` instance or a derived instance. Drag from that typed object reference to find the node.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onstateclimbing_start"></a>
### BP_OnStateClimbing_Start

Header line 42 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnStateClimbing_Start();
```

**Target:** a live `AMIAHoldingItem_HeadLightBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

<a id="fn-bp_onstateclimbing_end"></a>
### BP_OnStateClimbing_End

Header line 45 · C++ access: `public` · Blueprint implementation event; callable

```cpp
UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
void BP_OnStateClimbing_End();
```

**Target:** a live `AMIAHoldingItem_HeadLightBase` instance or a derived instance. Drag from that typed object reference to find the node.

**Implementation:** supplied by a Blueprint override. The native declaration alone does not supply its behavior or widget layout.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| — | No value parameters | `void` return | — |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### SpotLightLimitAngleMin

Header line 14 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SpotLightLimitAngleMin;
```

### SpotLightLimitAngleMax

Header line 17 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SpotLightLimitAngleMax;
```

### RefSpotLightNormal

Header line 21 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
USpotLightComponent* RefSpotLightNormal;
```

### RefSpotLightClimbing

Header line 24 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
USpotLightComponent* RefSpotLightClimbing;
```

### RefPointLight

Header line 27 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
UPointLightComponent* RefPointLight;
```

### RefUCelEnvLightActor

Header line 30 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AUCelEnvLightActor* RefUCelEnvLightActor;
```

Connected types: [AUCelEnvLightActor](UCelEnvLightActor.md).
